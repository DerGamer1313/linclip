# Linclip

> Linclip is a fork of [Clipline](https://github.com/erqf1/clipline) (Apache 2.0). Changes in this fork: no built-in
> updater (it never replaces itself), recording adapts itself when a newer ffmpeg rejects an option or filter
> (ffmpeg 9 works), 75/90/100 fps and your monitor's own refresh rate selectable, KDE hotkey fixes, penguin logo.
> Settings from Clipline are taken over on first start. After system updates, `tools/selftest.sh` checks that
> recording still works.

Save the last moments of your screen with one key. Linclip records quietly in the background, keeps the last minutes in memory and writes a clip only when you press the hotkey – like a replay buffer, but small, fast and free.

- **Runs in the background.** Starts with your computer, sits in the tray and uses the graphics card to record (NVIDIA, AMD, Intel, Apple). About 5 % of one CPU core at 1080p60 on a typical PC.
- **Clips from memory.** The last 10 s to 10 min are kept in RAM, nothing touches your disk until you save. The setup shows you the estimated RAM use before you start.
- **One key.** `F9` (configurable, also works while you hold Shift, Ctrl or Alt) saves the clip as an MP4 in your folder, with system sound and optionally your microphone.
- **As many clip buttons as you like.** Add more under the first one ("+"): each has its own key, clip length, resolution, frame rate and quality – e.g. 30 s in full quality on one key and 5 min in 720p on another.
- **Clip gallery.** Open Linclip to see all clips with previews – one click plays a clip.
- **Looks like your system.** On Windows like a Windows 11 app (Qt style windows11, Segoe UI Variable, Windows 11 shapes), on Linux like a GNOME app (libadwaita colours, flat buttons, cards). Settings → Look → Style: Automatic, Windows 11, GNOME, **Classic (old design)**, Minimal or Acrylic – switches instantly.
- **12 languages**: Deutsch, English, Español, Français, Italiano, Português, Nederlands, Polski, Türkçe, Русский, 日本語, 中文.
- **Your way.** Clips folder anywhere, clip length slider with live RAM estimate, resolution from native down to 360p with a pixel preview, frame rate (30 to 240 fps, including 100 fps and your monitor's own rate), quality, your own hotkey, accent colour, dark or light – all set on first start and changeable later.

## Download

Get the latest build from the [Releases page](../../releases/latest):

| Platform | File |
| --- | --- |
| Windows installer | `Linclip-windows-x64-setup.exe` |
| Windows portable | `Linclip-windows-x64.zip` |
| Linux (Debian / Ubuntu) | `linclip_amd64.deb` – `sudo apt install ./linclip_amd64.deb` |
| Linux (Arch) | `linclip-x86_64.pkg.tar.zst` – `sudo pacman -U linclip-x86_64.pkg.tar.zst` |
| Linux (any, tar.gz) | `linclip-linux-x86_64.tar.gz` – needs Qt 6 and ffmpeg |
| macOS Apple Silicon | `Linclip-macos-apple-silicon.dmg` |
| macOS Intel | `Linclip-macos-intel.dmg` |

### Platform notes

- **Windows:** full support – screen via Desktop Duplication, system sound via WASAPI loopback.
- **Linux:** X11 and Wayland. System sound via PulseAudio/PipeWire. On Wayland the screen is captured through the desktop portal (asks once), and the clip keys work everywhere: on Hyprland and Sway Linclip registers them itself, on KDE Plasma and GNOME 48+ through the desktop's shortcut portal (asks once). On other compositors bind `linclip --save` (or `linclip --save 2` for clip button 2) to a key – or, in KDE/GNOME, the *Save clip* action of Linclip (System Settings → Shortcuts → Add Application → Linclip). The tar.gz version creates its own menu entry (`~/.local/share/applications/net.local.Linclip.desktop`) on first start, the desktop needs it to know Linclip. If something doesn't work, the log is in `~/.local/share/Linclip/Linclip/linclip.log`. Notifications and sounds use the desktop's notification service, so they also work without a tray.
- **macOS:** allow *Screen Recording* in System Settings → Privacy on first start. macOS does not allow recording system sound without a virtual audio device (e.g. BlackHole, selectable as microphone). Builds are not notarized: right-click → Open the first time.

## Command line

| Command | Effect |
| --- | --- |
| `linclip` | Start, or show the gallery if already running |
| `linclip --background` | Start in the tray only (used by autostart) |
| `linclip --save` | Save a clip in the running instance |
| `linclip --save 2` | Save a clip with clip button 2 (3, 4, …) |

## Build from source

Requires Qt 6.4+ (Widgets, Network), CMake 3.21+, a C++17 compiler and `ffmpeg` (next to the executable or on `PATH`). On Linux also libX11.

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

On Windows, `build.bat` builds and creates the portable zip. Release packages for all platforms are built by GitHub Actions when a `v*` tag is pushed.

## Photo credits

Quality preview photos (bundled in the app, from Wikimedia Commons): *Baltimore Oriole chicks in NY* – Juliancolton, public domain · *Eisvogel kingfisher* – Frank-2.0, CC0 · *Erinaceus roumanicus* – George Chernilevsky, public domain.

## License

Apache License 2.0 (`LICENSE`). Linclip is a fork of [Clipline](https://github.com/erqf1/clipline), also Apache 2.0 – `NOTICE` lists what was changed. RNNoise (BSD 3-Clause) is built in. The Windows and macOS packages bundle [FFmpeg](https://ffmpeg.org) (GPL build) and [Qt](https://www.qt.io) (LGPLv3), which keep their own licenses – see `licenses/THIRD-PARTY.md`; the license texts ship in every package.
