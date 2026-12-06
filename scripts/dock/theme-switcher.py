#!/usr/bin/python3
"""GTK launcher for the transactional Kalintu light/dark switch."""

from __future__ import annotations

import os
import shlex
import shutil
import subprocess
import threading
from datetime import datetime, timezone
from pathlib import Path

import gi

gi.require_version("Gtk", "4.0")
from gi.repository import Gio, GLib, Gtk  # noqa: E402


APP_ID = "org.gnome.GTK4ThemeSwitcher"
PROJECT = Path(__file__).resolve().parents[2]


def write_switch_log(mode: str, command: Path, returncode: int, output: str) -> None:
    """Persist the complete switch result for support without hiding failures."""
    state_home = Path(os.environ.get("XDG_STATE_HOME", Path.home() / ".local/state"))
    log_dir = state_home / "kalintu-theme"
    log_dir.mkdir(mode=0o700, parents=True, exist_ok=True)
    log_path = log_dir / "dock-switcher.log"
    timestamp = datetime.now(timezone.utc).isoformat()
    log_path.write_text(
        f"time={timestamp}\nmode={mode}\ncommand={command}\n"
        f"returncode={returncode}\n--- output ---\n{output}",
        encoding="utf-8",
    )
    log_path.chmod(0o600)


def append_switch_log(message: str) -> None:
    """Record launcher and subprocess failures even when switching never starts."""
    state_home = Path(os.environ.get("XDG_STATE_HOME", Path.home() / ".local/state"))
    log_dir = state_home / "kalintu-theme"
    log_dir.mkdir(mode=0o700, parents=True, exist_ok=True)
    log_path = log_dir / "dock-switcher.log"
    with log_path.open("a", encoding="utf-8") as stream:
        stream.write(f"{datetime.now(timezone.utc).isoformat()} {message}\n")
    log_path.chmod(0o600)


def find_theme_command() -> Path:
    """Resolve the complete switch command supplied by the trusted launcher."""
    configured = os.environ.get("KALINTU_THEME_COMMAND")
    candidates = (
        Path(configured) if configured else None,
        Path(command) if (command := shutil.which("theme")) else None,
        PROJECT / "theme",
    )
    for candidate in candidates:
        if candidate is not None and candidate.is_file() and os.access(candidate, os.X_OK):
            return candidate.resolve()
    raise RuntimeError("Der vollständige Kalintu-Theme-Befehl wurde nicht gefunden.")


class ThemeSwitcher(Gtk.Application):
    def __init__(self) -> None:
        super().__init__(application_id=APP_ID)
        self.window: Gtk.ApplicationWindow | None = None
        self.status: Gtk.Label | None = None
        self.light_button: Gtk.Button | None = None
        self.dark_button: Gtk.Button | None = None
        self.device_button: Gtk.Button | None = None

    def do_activate(self) -> None:
        if self.window is not None:
            self.window.present()
            return

        window = Gtk.ApplicationWindow(application=self)
        window.set_title("Kalintu Theme")
        window.set_default_size(420, 230)

        content = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=18)
        content.set_margin_top(24)
        content.set_margin_bottom(24)
        content.set_margin_start(24)
        content.set_margin_end(24)

        title = Gtk.Label(label="Desktop-Modus")
        title.add_css_class("title-1")
        content.append(title)

        description = Gtk.Label(
            label="Schaltet GNOME, GTK, Symbole, Hintergrund und Ptyxis gemeinsam um."
        )
        description.set_wrap(True)
        description.set_justify(Gtk.Justification.CENTER)
        content.append(description)

        buttons = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=12)
        buttons.set_halign(Gtk.Align.CENTER)
        self.light_button = Gtk.Button(label="Hell")
        self.dark_button = Gtk.Button(label="Dunkel")
        self.light_button.connect("clicked", lambda _button: self.apply_mode("light"))
        self.dark_button.connect("clicked", lambda _button: self.apply_mode("dark"))
        buttons.append(self.light_button)
        buttons.append(self.dark_button)
        content.append(buttons)

        self.device_button = Gtk.Button(label="Gerätemodus übernehmen")
        self.device_button.connect("clicked", lambda _button: self.apply_mode("device"))
        self.device_button.set_halign(Gtk.Align.CENTER)
        content.append(self.device_button)

        self.status = Gtk.Label()
        self.status.add_css_class("dim-label")
        content.append(self.status)

        window.set_child(content)
        self.window = window
        self.refresh_status()
        window.present()

    def refresh_status(self) -> None:
        settings = Gio.Settings.new("org.gnome.desktop.interface")
        scheme = settings.get_string("color-scheme")
        mode = {"prefer-dark": "Dunkel", "prefer-light": "Hell", "default": "System"}.get(scheme, scheme)
        assert self.status is not None
        self.status.set_text(f"Aktiv: {mode}")

    def set_busy(self, busy: bool) -> None:
        assert self.light_button is not None and self.dark_button is not None and self.device_button is not None
        self.light_button.set_sensitive(not busy)
        self.dark_button.set_sensitive(not busy)
        self.device_button.set_sensitive(not busy)

    def apply_mode(self, mode: str) -> None:
        self.set_busy(True)
        assert self.status is not None
        self.status.set_text(f"{mode.capitalize()} wird angewendet …")
        threading.Thread(target=self._run_switch, args=(mode,), daemon=True).start()

    def _run_switch(self, mode: str) -> None:
        theme_command: Path | None = None
        try:
            theme_command = find_theme_command()
            terminal = shutil.which("ptyxis")
            if terminal is None:
                raise RuntimeError("Ptyxis wurde nicht gefunden.")
            shell_command = (
                f"cd {shlex.quote(str(theme_command.parent))} && "
                f"{shlex.quote(str(theme_command))} {shlex.quote(mode)}; "
                "status=$?; printf '\\nBefehl beendet (Status %s). Taste drücken zum Schließen.' \"$status\"; "
                "read -r _"
            )
            append_switch_log(f"started in Ptyxis mode={mode} command={theme_command} {mode}")
            subprocess.Popen(
                [terminal, "--", "bash", "-lc", shell_command],
                cwd=str(theme_command.parent),
                env=os.environ.copy(),
                start_new_session=True,
            )
            GLib.idle_add(self._finish_success, True)
        except (OSError, subprocess.SubprocessError) as error:
            append_switch_log(
                f"failed mode={mode} command={theme_command!s} error={type(error).__name__}: {error}"
            )
            GLib.idle_add(self._finish_error, str(error))

    def _finish_success(self, terminal_opened: bool = False) -> bool:
        if self.status is not None:
            self.status.set_text("Befehl läuft im Terminal." if terminal_opened else "Modus angewendet.")
        self.set_busy(False)
        return GLib.SOURCE_REMOVE

    def _finish_error(self, detail: str) -> bool:
        assert self.status is not None
        self.status.set_text(f"Fehler: {detail}")
        self.set_busy(False)
        return GLib.SOURCE_REMOVE


if __name__ == "__main__":
    raise SystemExit(ThemeSwitcher().run())

