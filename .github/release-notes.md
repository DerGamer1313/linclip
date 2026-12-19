<!-- Modified for Linclip (a fork of Clipline) in 2026 - see NOTICE for the changes. -->
**Linclip 1.11.0** – erste Version von Linclip, einem Fork von [Clipline](https://github.com/erqf1/clipline) 1.10.1.

- Aufnahme funktioniert wieder mit ffmpeg 9 und passt sich selbst an, wenn ein neueres ffmpeg eine Option oder einen Ton-Filter ablehnt
- 75, 90 und 100 fps sowie die Bildwiederholrate des Bildschirms wählbar
- KDE/Wayland: Clip-Taste lässt sich wieder in den Einstellungen setzen (vorher fing KDE sie ab)
- Kein eingebauter Updater mehr – Linclip ersetzt sich nie selbst
- Neues Logo, neuer Name; Einstellungen von Clipline werden beim ersten Start übernommen

**Downloads**

- **Linux (portabel):** `linclip-linux-x86_64.tar.gz` entpacken und `./linclip` starten. Braucht Qt 6.4+, ffmpeg und für Wayland GStreamer mit PipeWire-Plugin (Arch: `sudo pacman -S qt6-base qt6-wayland ffmpeg gst-plugin-pipewire gst-plugins-base`, Debian 12+ / Ubuntu 24.04+: `sudo apt install qt6-wayland ffmpeg gstreamer1.0-pipewire gstreamer1.0-tools`).
- **Windows (portabel, ohne Installation):** `Linclip-windows-x64.zip` entpacken und `Linclip.exe` starten. ffmpeg und Qt sind dabei. Das Programm ist nicht signiert: Windows SmartScreen fragt beim ersten Start („Weitere Informationen“ → „Trotzdem ausführen“).

Lizenz: Apache 2.0 (LICENSE, NOTICE). Das Windows-Paket enthält FFmpeg (GPL) und Qt (LGPLv3), Details in `licenses/THIRD-PARTY.md`.
