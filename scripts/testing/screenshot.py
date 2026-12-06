#!/usr/bin/python3
"""Eine interaktive GNOME-Aufnahme als privates Projekt-PNG ablegen."""

import argparse
import os
from pathlib import Path
import sys
import tempfile
import uuid

from gi.repository import Gio, GLib
from PIL import Image

PORTAL = "org.freedesktop.portal.Desktop"
ROOT = "/org/freedesktop/portal/desktop"
REQUEST = "org.freedesktop.portal.Request"
STEPS = (
    "00-baseline", "01-gtk", "02-shell", "03-dock", "04-fonts",
    "05-terminal", "06-iterations", "07-final", "08-post-reboot",
)


def capture():
    bus = Gio.bus_get_sync(Gio.BusType.SESSION, None)
    sender = bus.get_unique_name()[1:].replace(".", "_")
    token = "shot_" + uuid.uuid4().hex
    expected = f"{ROOT}/request/{sender}/{token}"
    loop = GLib.MainLoop()
    response = {}

    def on_response(_bus, _sender, path, _interface, _signal, parameters):
        response[path] = parameters.unpack()
        loop.quit()

    subscription = bus.signal_subscribe(
        PORTAL, REQUEST, "Response", expected, None,
        Gio.DBusSignalFlags.NONE, on_response,
    )
    timer = None
    try:
        (handle,) = bus.call_sync(
            PORTAL, ROOT, "org.freedesktop.portal.Screenshot", "Screenshot",
            GLib.Variant("(sa{sv})", ("", {
                "interactive": GLib.Variant("b", True),
                "handle_token": GLib.Variant("s", token),
            })),
            GLib.VariantType.new("(o)"), Gio.DBusCallFlags.NONE, 10000, None,
        )
        if handle != expected:
            raise RuntimeError("Das Portal lieferte einen unerwarteten Anfragepfad.")
        timer = GLib.timeout_add_seconds(120, loop.quit)
        if handle not in response:
            loop.run()
        if handle not in response:
            bus.call_sync(
                PORTAL, handle, REQUEST, "Close", None, None,
                Gio.DBusCallFlags.NONE, 3000, None,
            )
            raise RuntimeError("Zeitlimit für die Portalaufnahme erreicht.")
        code, results = response[handle]
        if code != 0:
            raise RuntimeError(f"Portalaufnahme abgebrochen oder fehlgeschlagen ({code}).")
        source = Gio.File.new_for_uri(results.get("uri", "")).get_path()
        if source is None:
            raise RuntimeError("Das Portal lieferte keine lokale Bilddatei.")
        return source
    finally:
        if timer is not None:
            source = GLib.MainContext.default().find_source_by_id(timer)
            if source is not None:
                source.destroy()
        bus.signal_unsubscribe(subscription)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("schritt", choices=STEPS)
    parser.add_argument("iteration", type=int)
    args = parser.parse_args()
    if args.iteration < 1:
        parser.error("Die Iteration muss mindestens 1 sein.")
    os.umask(0o077)
    directory = Path(__file__).resolve().parents[1] / "screenshots" / args.schritt
    directory.mkdir(parents=True, exist_ok=True)
    destination = directory / f"{args.schritt}-{args.iteration:02d}.png"
    if destination.exists():
        parser.error(f"Datei existiert bereits: {destination}")
    try:
        print("Im Portal ausschließlich den aufgeräumten Desktop oder das Testfenster auswählen.",
              flush=True)
        with Image.open(capture()) as screenshot:
            with tempfile.NamedTemporaryFile(dir=directory) as temporary:
                screenshot.save(temporary, "PNG")
                temporary.flush()
                os.link(temporary.name, destination)
            print(f"{destination} ({screenshot.width} × {screenshot.height})")
    except (GLib.Error, OSError, RuntimeError) as error:
        print(f"Screenshot fehlgeschlagen: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
