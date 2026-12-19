@echo off
rem Modified for Linclip (a fork of Clipline) in 2026 - see NOTICE for the changes.
rem Baut Linclip (Release) und erzeugt dist\Linclip-windows-x64.zip (portabel, mit Qt + ffmpeg).
setlocal
set QTDIR=C:\Qt\6.8.3\msvc2022_64
call "C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1
cd /d "%~dp0"
set VSCM=C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\Common7\IDE\CommonExtensions\Microsoft\CMake
set CMAKE="%VSCM%\CMake\bin\cmake.exe"
set PATH=%VSCM%\Ninja;%PATH%
%CMAKE% -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_PREFIX_PATH=%QTDIR% || exit /b 1
%CMAKE% --build build || exit /b 1
if not exist build\ffmpeg.exe (
  for /f "delims=" %%F in ('python -c "import imageio_ffmpeg as i;print(i.get_ffmpeg_exe())"') do copy /y "%%F" build\ffmpeg.exe >nul
)
"%QTDIR%\bin\windeployqt.exe" --no-translations --no-system-d3d-compiler --no-opengl-sw build\Linclip.exe >nul
if exist dist\Linclip rmdir /s /q dist\Linclip
mkdir dist\Linclip
"%QTDIR%\bin\windeployqt.exe" --no-translations --no-system-d3d-compiler --no-opengl-sw --dir dist\Linclip build\Linclip.exe >nul
copy /y build\Linclip.exe dist\Linclip\ >nul
copy /y build\ffmpeg.exe dist\Linclip\ >nul
copy /y LICENSE dist\Linclip\ >nul 2>nul
copy /y NOTICE dist\Linclip\ >nul 2>nul
mkdir dist\Linclip\licenses
copy /y licenses\* dist\Linclip\licenses\ >nul
build\ffmpeg.exe -hide_banner -version > dist\Linclip\licenses\FFMPEG-VERSION.txt
echo Qt 6.8.3> dist\Linclip\licenses\QT-VERSION.txt
copy /y README.md dist\Linclip\ >nul 2>nul
powershell -NoProfile -Command "Compress-Archive -Path dist\Linclip -DestinationPath dist\Linclip-windows-x64.zip -Force"
echo Fertig: build\Linclip.exe und dist\Linclip-windows-x64.zip
