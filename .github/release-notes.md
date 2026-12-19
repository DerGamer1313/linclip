<!-- Modified for Linclip (a fork of Clipline) in 2026 - see NOTICE for the changes. -->
**Linclip 1.0 is the first public release of Linclip.** Linclip quietly records your screen in the background and saves the last minutes as a clip when you press a key. It is a fork of [Clipline](https://github.com/erqf1/clipline), based on Clipline 1.10.1. Linclip can do everything Clipline can. This is what changed:

### What's different from Clipline

**Fixed**
- **Recording with ffmpeg 9:** Clipline 1.10.1 records nothing with ffmpeg 9. ffmpeg quits right away because Clipline puts an option in a place ffmpeg 9 no longer allows. Linclip works with ffmpeg 9 on Linux and Windows.
- **Clip key on KDE (Wayland):** In Clipline you couldn't enter the key that KDE had already given to Clipline (for example F9) in the settings. KDE grabbed the key and Clipline ignored it. After you changed the key, the new key could also end up with no binding at all, because the old KDE entry still held it. Both are fixed.

**New**
- **Adapts to future ffmpeg versions:** If a newer ffmpeg rejects an optional setting or sound filter, Linclip leaves it out and keeps recording. No more crashes, no more silent switch to software encoding, and no more recording without sound.
- **75, 90 and 100 fps:** You can also always pick your monitor's own refresh rate. Clipline only offered 30, 60, 120, 144, 165 and 240 fps, so on a 100 Hz monitor you only got 30 and 60.
- **Self-test:** `tools/selftest.sh` checks invisibly after system updates that recording still works.
- **Settings carry over:** On first start, Linclip takes over your Clipline settings (keys, microphone, clips folder and so on) automatically.

**Removed**
- **The built-in updater:** Linclip never looks for updates and never replaces itself. The "Check for updates" menu entry and the update notification are gone.

**Other changes**
- New name and new logo: a penguin inside the rewind circle.
- Every package includes the required license texts. Clipline did not ship the RNNoise license notice.
- Only portable packages for Linux and Windows are built now. No installer, deb, Arch or macOS builds. The macOS code is still there.

### Downloads

- **Linux (portable):** Unpack `linclip-linux-x86_64.tar.gz` and run `./linclip`. You need Qt 6.4+, ffmpeg and, for Wayland, GStreamer with the PipeWire plugin.
  - Arch: `sudo pacman -S qt6-base qt6-wayland ffmpeg gst-plugin-pipewire gst-plugins-base`
  - Debian 12+ / Ubuntu 24.04+: `sudo apt install qt6-wayland ffmpeg gstreamer1.0-pipewire gstreamer1.0-tools`
- **Windows (portable, no installation):** Unpack `Linclip-windows-x64.zip` and run `Linclip.exe`. ffmpeg and Qt are included. The program is not signed, so Windows SmartScreen asks on first start ("More info" → "Run anyway").

**License:** Apache 2.0, like Clipline (`LICENSE`). The changes are listed in `NOTICE`. The Windows package contains FFmpeg (GPL) and Qt (LGPLv3), see `licenses/THIRD-PARTY.md` for details. Linclip is not an official Clipline project.
