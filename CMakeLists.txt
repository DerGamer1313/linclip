# Modified for Linclip (a fork of Clipline) in 2026 - see NOTICE for the changes.
cmake_minimum_required(VERSION 3.21)
project(Linclip VERSION 1.10.1 LANGUAGES C CXX)
if(WIN32)
    enable_language(RC)
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Widgets Network)

# RNNoise (BSD): entfernt Tastatur-/Mausklicks und Hintergrundgeräusche aus dem Mikrofon
add_library(rnnoise STATIC
    third_party/rnnoise/src/denoise.c third_party/rnnoise/src/rnn.c third_party/rnnoise/src/rnn_data.c
    third_party/rnnoise/src/pitch.c third_party/rnnoise/src/kiss_fft.c third_party/rnnoise/src/celt_lpc.c)
target_include_directories(rnnoise PUBLIC third_party/rnnoise/include PRIVATE third_party/rnnoise/src)
set_target_properties(rnnoise PROPERTIES POSITION_INDEPENDENT_CODE ON)
if(MSVC)
    target_compile_definitions(rnnoise PRIVATE _USE_MATH_DEFINES _CRT_SECURE_NO_WARNINGS)
    target_compile_options(rnnoise PRIVATE /w)
else()
    target_compile_options(rnnoise PRIVATE -w)
    target_link_libraries(rnnoise PRIVATE m)
endif()

set(LINCLIP_SOURCES
    src/main.cpp
    src/config.h src/config.cpp
    src/i18n.h src/i18n.cpp
    src/look.h src/look.cpp
    src/platform.h src/platform_common.cpp
    src/recorder.h src/recorder.cpp
    src/setup.h src/setup.cpp
    src/gallery.h src/gallery.cpp
    src/controller.h src/controller.cpp
    src/siteshots.h src/siteshots.cpp
    src/settingstest.h src/settingstest.cpp
    assets/photos.qrc
)

if(WIN32)
    add_executable(linclip WIN32 ${LINCLIP_SOURCES} src/platform_win.cpp assets/app.rc)
    set_target_properties(linclip PROPERTIES OUTPUT_NAME Linclip)
    target_link_libraries(linclip PRIVATE ole32 winmm dxgi user32 advapi32)
elseif(APPLE)
    set(LINCLIP_ICNS ${CMAKE_SOURCE_DIR}/assets/icon.icns)
    set_source_files_properties(${LINCLIP_ICNS} PROPERTIES MACOSX_PACKAGE_LOCATION Resources)
    add_executable(linclip MACOSX_BUNDLE ${LINCLIP_SOURCES} src/platform_mac.cpp ${LINCLIP_ICNS})
    set_target_properties(linclip PROPERTIES
        OUTPUT_NAME Linclip
        MACOSX_BUNDLE_BUNDLE_NAME Linclip
        MACOSX_BUNDLE_GUI_IDENTIFIER net.local.Linclip
        MACOSX_BUNDLE_ICON_FILE icon.icns
        MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION}
        MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
        MACOSX_BUNDLE_INFO_PLIST ${CMAKE_SOURCE_DIR}/assets/Info.plist.in)
    target_link_libraries(linclip PRIVATE "-framework Carbon")
else()
    # Wayland: Bildschirmaufnahme über das XDG-Desktop-Portal (D-Bus) + PipeWire (GStreamer zur Laufzeit)
    find_package(Qt6 REQUIRED COMPONENTS DBus)
    add_executable(linclip ${LINCLIP_SOURCES} src/platform_linux.cpp src/wayland_capture.h src/wayland_capture.cpp
                   src/wayland_hotkeys.h src/wayland_hotkeys.cpp)
    target_link_libraries(linclip PRIVATE Qt6::DBus)
    find_package(X11)
    if(X11_FOUND)
        target_compile_definitions(linclip PRIVATE HAVE_X11)
        target_link_libraries(linclip PRIVATE X11::X11)
    endif()
endif()

target_link_libraries(linclip PRIVATE Qt6::Widgets Qt6::Network rnnoise)
target_compile_definitions(linclip PRIVATE APP_VERSION="${PROJECT_VERSION}")
if(MSVC)
    target_compile_options(linclip PRIVATE /utf-8 /W3 /Zc:__cplusplus)
endif()

if(UNIX AND NOT APPLE)
    include(GNUInstallDirs)
    install(TARGETS linclip RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
    install(FILES assets/net.local.Linclip.desktop DESTINATION ${CMAKE_INSTALL_DATADIR}/applications)
    install(FILES assets/icon.png DESTINATION ${CMAKE_INSTALL_DATADIR}/icons/hicolor/256x256/apps RENAME linclip.png)
    # Lizenz, Herkunft (Fork von Clipline) und Fremdlizenzen (RNNoise ist eingebaut; Qt/FFmpeg kommen vom System)
    install(FILES LICENSE NOTICE licenses/THIRD-PARTY.md licenses/RNNoise-BSD-3-Clause.txt
            DESTINATION ${CMAKE_INSTALL_DATADIR}/doc/linclip)
endif()
