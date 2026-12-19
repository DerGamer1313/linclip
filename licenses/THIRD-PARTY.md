# Third-party components in Linclip

Linclip itself is licensed under the Apache License 2.0 (`LICENSE`, `NOTICE`). The components below keep their
own licenses.

## RNNoise – in every package

Noise suppression for the microphone, compiled into the program from `third_party/rnnoise`.
BSD 3-Clause License, copyright Mozilla, Jean-Marc Valin, Xiph.Org Foundation, Mark Borgerding:
see `RNNoise-BSD-3-Clause.txt`.

## Preview photos – in every package

The quality preview uses three photos from Wikimedia Commons: *Baltimore Oriole chicks in NY* – Juliancolton,
public domain · *Eisvogel kingfisher* – Frank-2.0, CC0 · *Erinaceus roumanicus* – George Chernilevsky,
public domain.

## FFmpeg – only in the Windows and macOS packages

Linclip runs FFmpeg as a separate program (`ffmpeg.exe` / `ffmpeg` next to Linclip); it is not linked into
Linclip. The bundled build is an unmodified GPL build of FFmpeg, licensed under the GNU General Public License
version 3 (`GPL-3.0.txt`). The exact version and build configuration of the bundled file are listed in
`FFMPEG-VERSION.txt` in the package. The corresponding source code is available from
https://ffmpeg.org/releases/ (the release matching that version) and https://git.ffmpeg.org/ffmpeg.git.
On request, the maintainers of Linclip provide a copy of that source code.

The Linux packages do not contain FFmpeg; they use the one installed on the system.

## Qt – only in the Windows and macOS packages

Linclip uses Qt 6 (Widgets, Network) as shared libraries, licensed under the GNU Lesser General Public License
version 3 (`LGPL-3.0.txt`, which builds on `GPL-3.0.txt`). You may replace the bundled Qt libraries with your
own build of the same Qt version. The Qt version is listed in `QT-VERSION.txt` in the package; the source code
is available from https://download.qt.io/official_releases/qt/ and https://code.qt.io/.

The Linux packages do not contain Qt; they use the one installed on the system.
