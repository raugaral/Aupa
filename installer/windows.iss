; Packs the release build: iscc /DVersion=0.1.0 installer\windows.iss
; Installs for the current user only, so it never asks for an administrator.

[Setup]
AppId={{B7C2E0C5-3C0B-4E0B-9C36-6A2D8B1C7F41}
AppName=Aupa
AppVersion={#Version}
AppPublisher=raugaral
AppPublisherURL=https://github.com/raugaral/Aupa
LicenseFile=..\LICENSE
DefaultDirName={autopf}\Aupa
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.17763
OutputDir=..\dist
OutputBaseFilename=Aupa-{#Version}-windows-setup
SetupIconFile=..\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\aupa.exe
WizardStyle=modern
Compression=lzma2
SolidCompression=yes
; Aupa keeps running in the tray, and an update has to replace its files.
CloseApplications=force
RestartApplications=no

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "de"; MessagesFile: "compiler:Languages\German.isl"

[Tasks]
Name: desktopicon; Description: "{cm:CreateDesktopIcon}"; Flags: unchecked

[InstallDelete]
Type: filesandordirs; Name: "{app}\data"

[Files]
Source: "..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs

[Icons]
Name: "{autoprograms}\Aupa"; Filename: "{app}\aupa.exe"
Name: "{autodesktop}\Aupa"; Filename: "{app}\aupa.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\aupa.exe"; Description: "{cm:LaunchProgram,Aupa}"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "{sys}\taskkill.exe"; Parameters: "/f /im aupa.exe"; Flags: runhidden; RunOnceId: "StopAupa"

[Registry]
; The app itself adds this when the user turns on opening at login.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none; ValueName: "Aupa"; Flags: dontcreatekey uninsdeletevalue
