#!/usr/bin/python3
"""Manage desktop appearance and the Ptyxis launch profile."""

import argparse
import json
import os
import re
import shlex
import subprocess
from pathlib import Path
import sys
import tempfile

from gi.repository import Gio, GLib

PROJECT = Path(__file__).resolve().parents[2]
BACKUP_ROOT = Path(os.environ.get("KALINTU_BACKUP_DIR", PROJECT / "backups"))
BACKUP = BACKUP_ROOT / "desktop-optik.json"
EFFECTS = {"blur-my-shell@aunetx", "rounded-window-corners@fxgn"}

PANEL = {
    "apps-menu@gnome-shell-extensions.gcampax.github.com",
    "places-menu@gnome-shell-extensions.gcampax.github.com",
    "system-monitor@gnome-shell-extensions.gcampax.github.com",
}


def shell_extensions_without(shell, excluded):
    enabled = shell.get_strv("enabled-extensions")
    return (shell, "enabled-extensions",
            GLib.Variant("as", [uuid for uuid in enabled if uuid not in excluded]))


def values():
    interface = Gio.Settings.new("org.gnome.desktop.interface")
    shell = Gio.Settings.new("org.gnome.shell")
    dock = Gio.Settings.new("org.gnome.shell.extensions.dash-to-dock")
    return (
        (interface, "cursor-theme", GLib.Variant("s", "Yaru")),
        (dock, "background-opacity", GLib.Variant("d", 1.0)),
        (dock, "transparency-mode", GLib.Variant("s", "FIXED")),
        shell_extensions_without(shell, EFFECTS),
    )


def ptyxis_values():
    profile_id = Gio.Settings.new("org.gnome.Ptyxis").get_string("default-profile-uuid")
    if not re.fullmatch(r"[0-9a-fA-F]{32}", profile_id):
        raise RuntimeError("Ungültiges Ptyxis-Standardprofil.")
    profile = Gio.Settings.new_with_path(
        "org.gnome.Ptyxis.Profile", f"/org/gnome/Ptyxis/Profiles/{profile_id}/"
    )
    command = shlex.join(["/bin/bash", "--rcfile", str(PROJECT / "ptyxis-bashrc.sh"), "-i"])
    return (
        (profile, "custom-command", GLib.Variant("s", command)),
        (profile, "use-custom-command", GLib.Variant("b", True)),
    )


def session_check():
    bus = Gio.bus_get_sync(Gio.BusType.SESSION, None)
    bus.call_sync("org.gnome.Shell", "/org/gnome/Shell",
                  "org.freedesktop.DBus.Peer", "Ping", None, None,
                  Gio.DBusCallFlags.NO_AUTO_START, 3000, None)


def apply(entries, backup_path):
    session_check()
    changes = [(settings, key, target) for settings, key, target in entries
               if settings.get_value(key) != target]
    if not changes:
        return
    if backup_path.exists():
        raise RuntimeError("Eine Sicherung liegt bereits vor. Projektwerte zuerst prüfen.")
    for settings, key, _ in changes:
        if not settings.is_writable(key):
            raise RuntimeError(f"{key} ist schreibgeschützt.")
    backup = {}
    for settings, key, target in changes:
        original = settings.get_user_value(key)
        backup[key] = [original.print_(True) if original is not None else None,
                       target.print_(True)]
    with tempfile.NamedTemporaryFile(mode="w", dir=backup_path.parent) as stream:
        json.dump(backup, stream, indent=2)
        stream.flush()
        os.fsync(stream.fileno())
        os.link(stream.name, backup_path)
    for settings, key, target in changes:
        if not settings.set_value(key, target):
            raise RuntimeError(f"{key} konnte nicht gesetzt werden.")
        Gio.Settings.sync()
        if settings.get_value(key) != target:
            raise RuntimeError(f"{key} konnte nicht bestätigt werden.")


def rollback(entries, write, backup_path):
    if not backup_path.is_file():
        return
    if write:
        session_check()
    backup = json.loads(backup_path.read_text())
    for settings, key, _ in reversed(entries):
        if key not in backup:
            continue
        original, target = backup[key]
        current = settings.get_user_value(key)
        if current is None or current.print_(True) != target:
            continue
        print(f"Vorherigen Benutzerwert wiederherstellen ({key})")
        if write:
            if original is None:
                settings.reset(key)
            elif not settings.set_value(
                key, GLib.Variant.parse(current.get_type(), original, None, None)
            ):
                raise RuntimeError(f"{key} konnte nicht wiederhergestellt werden.")
            Gio.Settings.sync()


def main():
    BACKUP_ROOT.mkdir(mode=0o700, parents=True, exist_ok=True)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modus", choices=("check", "apply", "rollback", "rollback-preview"))
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--ptyxis-bash", action="store_true")
    group.add_argument("--obere-leiste", action="store_true")
    group.add_argument("--dock-groesse", action="store_true")
    group.add_argument("--typografie", action="store_true")
    group.add_argument("--akzentfarbe", action="store_true")
    args = parser.parse_args()
    if args.ptyxis_bash:
        entries = ptyxis_values()
        profile_id = entries[0][0].props.path.rstrip("/").rsplit("/", 1)[-1]
        backup_path = BACKUP.with_name(f"ptyxis-bash-{profile_id}.json")
    elif args.obere_leiste:
        entries = (shell_extensions_without(Gio.Settings.new("org.gnome.shell"), PANEL),)
        backup_path = BACKUP.with_name("obere-leiste.json")
    elif args.dock_groesse:
        dock = Gio.Settings.new("org.gnome.shell.extensions.dash-to-dock")
        entries = ((dock, "dash-max-icon-size", GLib.Variant("i", 40)),)
        backup_path = BACKUP.with_name("dock-groesse.json")
    elif args.typografie:
        interface = Gio.Settings.new("org.gnome.desktop.interface")
        entries = ((interface, "font-name", GLib.Variant("s", "Ubuntu Sans 11")),)
        backup_path = BACKUP.with_name("typografie.json")
    elif args.akzentfarbe:
        interface = Gio.Settings.new("org.gnome.desktop.interface")
        entries = ((interface, "accent-color", GLib.Variant("s", "orange")),)
        backup_path = BACKUP.with_name("akzentfarbe.json")
    else:
        entries = values()
        backup_path = BACKUP
    if args.modus.startswith("rollback"):
        rollback(entries, args.modus == "rollback", backup_path)
        return
    if args.modus == "apply":
        if args.ptyxis_bash:
            if not (PROJECT / "ptyxis-bashrc.sh").is_file():
                raise RuntimeError("Die Bash-Startdatei fehlt.")
        elif args.typografie:
            families = subprocess.check_output(
                ["fc-match", "-f", "%{family}", "Ubuntu Sans"], text=True
            ).split(",")
            if "Ubuntu Sans" not in families:
                raise RuntimeError("Fontconfig findet Ubuntu Sans nicht.")
        elif not (args.obere_leiste or args.dock_groesse or args.akzentfarbe) and not Path("/usr/share/icons/Yaru/cursors/left_ptr").is_file():
            raise RuntimeError("Der Yaru-Cursor fehlt.")
        apply(entries, backup_path)
    for settings, key, target in entries:
        print(f"{key} | Ist {settings.get_value(key)} | Soll {target}")


if __name__ == "__main__":
    try:
        main()
    except (GLib.Error, OSError, RuntimeError) as error:
        sys.exit(str(error))
