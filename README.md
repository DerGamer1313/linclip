<!-- Modified for Linclip (a fork of Clipline) in 2026 - see NOTICE for the changes. -->
<p align="center">
  <img src="assets/icon.png" width="128" alt="Linclip logo: a penguin inside a rewind circle">
</p>

<h1 align="center">Linclip</h1>

<p align="center">
  <b>Press a key, keep the last minutes of your screen.</b><br>
  A small replay recorder for Linux and Windows that runs quietly in the background.
</p>

<p align="center">
  <a href="../../releases/latest">Download</a> ·
  <a href="#whats-different-from-clipline">What's different from Clipline</a> ·
  <a href="#build-from-source">Build from source</a>
</p>

---

Linclip records your screen in the background and keeps the last few minutes in memory. Nothing is written to disk
until you press your clip key. Then Linclip saves exactly those last minutes as an MP4, with system sound and your
microphone if you like. It's useful for a great moment in a game, a bug you just saw happen, or anything you wish
you had recorded.

Linclip is a fork of [Clipline](https://github.com/erqf1/clipline) by its original author, based on Clipline 1.10.1.
It keeps everything Clipline does and focuses on running reliably on current Linux desktops.

## Features

- **Always ready, barely noticeable.** Records with your graphics card (NVIDIA, AMD, Intel), about 5 % of one CPU
  core at 1080p60 on a typical PC. Starts with your computer and sits in the tray.
- **Clips from memory.** Linclip keeps the last 10 s to 10 min in RAM, and the setup shows the estimated RAM use.
- **One key to save.** `F9` by default, or any key you choose. It also works while you hold Shift, Ctrl or Alt,
  for example while running in a game.
- **Several clip keys.** Each key can have its own clip length, resolution, frame rate and quality, for example
  30 s in full quality on one key and 5 min in 720p on another.
- **Up to 240 fps.** You can pick 30, 60, 75, 90, 100, 120, 144, 165 or 240 fps, plus your monitor's own refresh
  rate, and never more than your monitor can show.
- **Clip gallery.** Open Linclip to see all clips with previews. One click plays a clip.
- **Notifications.** A short "Clip saved" message after every clip, optionally with a sound.
- **Looks like your system.** On Linux it looks like a GNOME/libadwaita app, on Windows like a Windows 11 app. It
  also has Classic, Minimal and Acrylic styles, dark or light, and your own accent colour.
- **12 languages:** Deutsch, English, Español, Français, Italiano, Português, Nederlands, Polski, Türkçe, Русский,
  日本語, 中文.

## What's different from Clipline

| | Clipline 1.10.1 | Linclip |
| --- | --- | --- |
| **ffmpeg 9** | Records nothing: ffmpeg quits right away because of an option it no longer accepts | Works |
| **Future ffmpeg versions** | Any rejected option stops recording | Linclip leaves out the rejected option or sound filter and keeps recording, with sound and with your graphics card |
| **Frame rates** | 30, 60, 120, 144, 165, 240, so on a 100 Hz monitor only 30 and 60 | Adds 75, 90, 100 and your monitor's own refresh rate |
| **Clip key on KDE (Wayland)** | The key KDE had already given to Clipline (e.g. F9) can't be entered in the settings, and after changing the key the new one can end up with no binding | Both fixed: keys are released while the settings are open, and old entries are cleared first |
| **Updates** | Built-in updater that installs new versions silently | No updater. Linclip never replaces itself. |
| **Check after system updates** | – | `tools/selftest.sh` checks invisibly that recording still works |
| **Packages** | Windows installer and zip, deb, Arch, tar.gz, macOS | Portable Linux tar.gz and portable Windows zip |
| **Licenses in packages** | RNNoise notice missing | All license texts included (`licenses/`) |

When you switch from Clipline, Linclip takes over your Clipline settings on first start: keys, microphone, clips
folder and so on.

## Download

Get the latest version from the [Releases page](../../releases/latest).

| Platform | File | How to run |
| --- | --- | --- |
| Linux | `linclip-linux-x86_64.tar.gz` | Unpack and run `./linclip`. Needs Qt 6.4+, ffmpeg and, for Wayland, GStreamer with the PipeWire plugin. |
| Windows | `Linclip-windows-x64.zip` | Unpack and run `Linclip.exe`. ffmpeg and Qt are included, nothing to install. |

**Linux packages you need:**

```bash
# Arch
sudo pacman -S qt6-base qt6-wayland ffmpeg gst-plugin-pipewire gst-plugins-base
# Debian 12+ / Ubuntu 24.04+
sudo apt install qt6-wayland ffmpeg gstreamer1.0-pipewire gstreamer1.0-tools
```

**Windows:** The program is not signed, so Windows SmartScreen asks the first time ("More info" → "Run anyway").

## Platform notes

- **Linux:** Works on X11 and Wayland. System sound comes through PulseAudio/PipeWire. On Wayland the screen is
  captured through the desktop portal, which asks you once.
  - **Clip keys:** They work everywhere. On Hyprland and Sway Linclip registers them itself, and on KDE Plasma and
    GNOME 48+ it goes through the desktop's shortcut portal (asks once). On other compositors, bind
    `linclip --save` to a key.
  - **Menu entry:** On first start, Linclip creates its own menu entry
    (`~/.local/share/applications/net.local.Linclip.desktop`).
  - **Log:** If something doesn't work, look at `~/.local/share/Linclip/Linclip/linclip.log`.
- **Windows:** Full support. The screen is captured with Desktop Duplication, system sound with WASAPI loopback.
- **macOS:** The code still supports macOS, but there are no ready-made packages. Build it from source.

## Command line

| Command | Effect |
| --- | --- |
| `linclip` | Start, or show the gallery if Linclip is already running |
| `linclip --background` | Start in the tray only (used by autostart) |
| `linclip --save` | Save a clip in the running instance |
| `linclip --save 2` | Save a clip with clip key 2 (3, 4, …) |

## Build from source

You need Qt 6.4+ (Widgets, Network, and on Linux DBus), CMake 3.21+, a C++17 compiler and `ffmpeg`. On Linux you
also need libX11.

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
tools/selftest.sh   # optional: records two test clips invisibly (Xvfb) and checks them
```

On Windows, `build.bat` builds Linclip and creates the portable zip. Release packages are built by GitHub Actions
when a `linclip-v*` tag is pushed.

## Credits

- [Clipline](https://github.com/erqf1/clipline): the original project Linclip is based on.
- [RNNoise](https://github.com/xiph/rnnoise): microphone noise suppression.
- Quality preview photos from Wikimedia Commons: *Baltimore Oriole chicks in NY* by Juliancolton (public domain),
  *Eisvogel kingfisher* by Frank-2.0 (CC0), *Erinaceus roumanicus* by George Chernilevsky (public domain).

## License

Apache License 2.0 (`LICENSE`), the same as Clipline. `NOTICE` lists what was changed in this fork. RNNoise
(BSD 3-Clause) is built in. The Windows package includes [FFmpeg](https://ffmpeg.org) (GPL build) and
[Qt](https://www.qt.io) (LGPLv3), which keep their own licenses (see `licenses/THIRD-PARTY.md`). Linclip is not an
official Clipline project.
