; Modified for Linclip (a fork of Clipline) in 2026 - see NOTICE for the changes.
; Linclip installer (Inno Setup 6/7). Build: iscc /DMyAppVersion=1.0.0 packaging\windows\linclip.iss
; Expects the portable build in dist\Linclip (see build.bat / release workflow).
#ifndef MyAppVersion
  #define MyAppVersion "1.0.0"
#endif
#define MyAppId "{8FBB8307-6E30-4268-A382-E8FE03D0FACC}"

[Setup]
AppId={{#MyAppId}
AppName=Linclip
AppVersion={#MyAppVersion}
AppPublisher=Linclip
DefaultDirName={autopf}\Linclip
DefaultGroupName=Linclip
UninstallDisplayIcon={app}\Linclip.exe
SetupIconFile=..\..\assets\icon.ico
OutputDir=..\..\dist
OutputBaseFilename=Linclip-windows-x64-setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
DisableProgramGroupPage=yes
DisableDirPage=no
UsePreviousAppDir=yes
CloseApplications=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
; Desktop-Symbol nur bei der Erst-Installation anbieten. Bei Updates (auch still über den eingebauten Updater)
; bleibt das Symbol, wie es ist: kein neues Anlegen, kein Springen an eine andere Stelle, gelöscht bleibt gelöscht.
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Shortcuts:"; Flags: unchecked; Check: IsFirstInstall

[Files]
Source: "..\..\dist\Linclip\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{autoprograms}\Linclip"; Filename: "{app}\Linclip.exe"; AppUserModelID: "net.local.Linclip"
Name: "{autodesktop}\Linclip"; Filename: "{app}\Linclip.exe"; AppUserModelID: "net.local.Linclip"; Tasks: desktopicon; Check: IsFirstInstall

[Run]
Filename: "{app}\Linclip.exe"; Description: "Start Linclip"; Flags: nowait postinstall skipifsilent

[UninstallRun]
; Laufende Instanz beenden, bevor Dateien entfernt werden
Filename: "{sys}\taskkill.exe"; Parameters: "/f /im Linclip.exe"; Flags: runhidden; RunOnceId: "StopLinclip"

[Registry]
; Autostart-Eintrag (legt Linclip selbst an) beim Deinstallieren entfernen
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none; ValueName: "Linclip"; Flags: uninsdeletevalue dontcreatekey

[Code]
var
  FirstInstall: Boolean;

// Vorherige Installation? Inno Setup trägt sich unter HKLM (alle Benutzer) oder HKCU (nur ich) ein.
// Das Desktop-Symbol der Erst-Installation steht im Deinstallations-Protokoll und wird beim echten
// Deinstallieren entfernt.
function InitializeSetup(): Boolean;
var
  Key: String;
begin
  Key := 'Software\Microsoft\Windows\CurrentVersion\Uninstall\{#MyAppId}_is1';
  FirstInstall := not (RegKeyExists(HKLM64, Key) or RegKeyExists(HKLM32, Key) or RegKeyExists(HKCU, Key));
  Result := True;
end;

function IsFirstInstall(): Boolean;
begin
  Result := FirstInstall;
end;
