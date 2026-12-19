<!-- Modified for Linclip (a fork of Clipline) in 2026 - see NOTICE for the changes. -->
**Linclip 1.0 ist die erste öffentliche Version von Linclip.** Linclip nimmt deinen Bildschirm leise im Hintergrund auf und speichert die letzten Minuten als Clip, sobald du eine Taste drückst. Es ist ein Fork von [Clipline](https://github.com/erqf1/clipline) und baut auf Clipline 1.10.1 auf. Alles, was Clipline kann, kann Linclip auch. Geändert hat sich Folgendes:

### Was gegenüber Clipline anders ist

**Repariert**
- **Aufnahme mit ffmpeg 9:** Clipline 1.10.1 nimmt mit ffmpeg 9 gar nichts auf. ffmpeg bricht sofort ab, weil Clipline eine Option an einer Stelle setzt, die ffmpeg 9 nicht mehr erlaubt. Linclip läuft mit ffmpeg 9 unter Linux und Windows.
- **Clip-Taste unter KDE (Wayland):** In Clipline ließ sich die Taste, die KDE schon für Clipline belegt hatte (z. B. F9), in den Einstellungen nicht eintragen. KDE fing sie ab, und Clipline ignorierte sie. Nach einem Tastenwechsel konnte die neue Taste außerdem ganz ohne Belegung bleiben, weil der alte KDE-Eintrag sie noch hielt. Beides ist behoben.

**Neu**
- **Passt sich an künftige ffmpeg-Versionen an:** Lehnt ein neueres ffmpeg eine Zusatzoption oder einen Ton-Filter ab, lässt Linclip sie weg und nimmt weiter auf. Es gibt keinen Absturz, keinen Wechsel auf Software-Encoding und keine Aufnahme ohne Ton mehr.
- **75, 90 und 100 fps:** Dazu ist immer die echte Bildwiederholrate deines Bildschirms wählbar. Clipline kannte nur 30, 60, 120, 144, 165 und 240 fps, bei einem 100-Hz-Bildschirm also nur 30 und 60.
- **Selbsttest:** `tools/selftest.sh` prüft nach System-Updates unsichtbar, ob die Aufnahme noch funktioniert.
- **Übernahme der Einstellungen:** Beim ersten Start holt Linclip deine Clipline-Einstellungen (Tasten, Mikrofon, Clip-Ordner usw.) automatisch.

**Entfernt**
- **Der eingebaute Updater:** Linclip sucht nicht nach Updates und ersetzt sich nie selbst. Der Menüpunkt „Nach Updates suchen“ und die Update-Benachrichtigung sind weg.

**Sonst**
- Neuer Name und neues Logo: ein Pinguin im Rückspul-Kreis.
- Alle Pakete enthalten die nötigen Lizenztexte. Clipline lieferte den Lizenzhinweis von RNNoise nicht mit.
- Es gibt nur noch portable Pakete für Linux und Windows. Installer, deb, Arch und macOS werden nicht mehr gebaut. Der Code für macOS ist aber noch drin.

### Downloads

- **Linux (portabel):** `linclip-linux-x86_64.tar.gz` entpacken und `./linclip` starten. Du brauchst Qt 6.4+, ffmpeg und für Wayland GStreamer mit dem PipeWire-Plugin.
  - Arch: `sudo pacman -S qt6-base qt6-wayland ffmpeg gst-plugin-pipewire gst-plugins-base`
  - Debian 12+ / Ubuntu 24.04+: `sudo apt install qt6-wayland ffmpeg gstreamer1.0-pipewire gstreamer1.0-tools`
- **Windows (portabel, ohne Installation):** `Linclip-windows-x64.zip` entpacken und `Linclip.exe` starten. ffmpeg und Qt sind dabei. Das Programm ist nicht signiert, deshalb fragt Windows SmartScreen beim ersten Start nach („Weitere Informationen“ → „Trotzdem ausführen“).

**Lizenz:** Apache 2.0 wie Clipline (`LICENSE`). Die Änderungen stehen in `NOTICE`. Das Windows-Paket enthält FFmpeg (GPL) und Qt (LGPLv3), Details stehen in `licenses/THIRD-PARTY.md`. Linclip ist kein offizielles Projekt von Clipline.
