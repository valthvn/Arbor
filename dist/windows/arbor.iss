#ifndef AppVersion
  #error AppVersion must be defined (/DAppVersion=x.y.z)
#endif
#ifndef Arch
  #error Arch must be defined (/DArch=x86_64 or /DArch=aarch64)
#endif
#ifndef PackageDir
  #error PackageDir must be defined (/DPackageDir=<staged package directory>)
#endif
#ifndef OutputDir
  #define OutputDir "."
#endif
#ifndef FileVersion
  #define FileVersion AppVersion
#endif

#if Arch == "aarch64"
  #define ArchAllowed "arm64"
#else
  #define ArchAllowed "x64compatible"
#endif

[Setup]
AppId={{63A23AEC-6CE9-4640-93D1-7D572B556E85}
AppName=Arbor
AppVersion={#AppVersion}
AppVerName=Arbor {#AppVersion}
AppPublisher=Arbor
AppPublisherURL=https://github.com/valthvn/arbor
AppSupportURL=https://github.com/valthvn/arbor/issues
AppUpdatesURL=https://github.com/valthvn/arbor/releases
VersionInfoVersion={#FileVersion}
PrivilegesRequired=lowest
DefaultDirName={autopf}\Arbor
DisableProgramGroupPage=yes
DisableDirPage=auto
DisableReadyPage=yes
ArchitecturesAllowed={#ArchAllowed}
ArchitecturesInstallIn64BitMode={#ArchAllowed}
MinVersion=10.0
OutputDir={#OutputDir}
OutputBaseFilename=arbor-{#AppVersion}-windows-{#Arch}-setup
SetupIconFile=arbor.ico
UninstallDisplayIcon={app}\arbor.exe
UninstallDisplayName=Arbor
WizardStyle=modern
Compression=lzma2/max
SolidCompression=yes
CloseApplications=yes
RestartApplications=no
; Inno Setup 6.7+ turns on Windows' RedirectionGuard for Setup, and a
; per-user Setup passes it to the arbor.exe it opens from the finish page,
; then to the engine and every agent. None of them can then follow a junction
; or symlink the user made, such as skills linked into ~/.claude/skills
; (error 448, "untrusted mount point"), and in-app updates keep it.
RedirectionGuard=no

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#PackageDir}\arbor.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PackageDir}\arbor-update.json"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PackageDir}\arbor.png"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PackageDir}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PackageDir}\THIRD_PARTY_NOTICES.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PackageDir}\licenses\*"; DestDir: "{app}\licenses"; Flags: ignoreversion recursesubdirs createallsubdirs
#ifdef Zgx
Source: "{#PackageDir}\beta\*"; DestDir: "{app}\beta"; Flags: ignoreversion recursesubdirs createallsubdirs
#endif

[Icons]
Name: "{autoprograms}\Arbor"; Filename: "{app}\arbor.exe"
Name: "{autodesktop}\Arbor"; Filename: "{app}\arbor.exe"; Tasks: desktopicon

[Registry]
Root: HKCU; Subkey: "Software\Classes\arbor"; ValueType: string; ValueName: ""; ValueData: "URL:Arbor"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\arbor"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\arbor\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: """{app}\arbor.exe"",0"
Root: HKCU; Subkey: "Software\Classes\arbor\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\arbor.exe"" ""%1"""
; Whom the engine's notifications come from (crates/notify): Windows shows none from an unknown sender.
Root: HKCU; Subkey: "Software\Classes\AppUserModelId\io.github.valthvn.arbor"; ValueType: string; ValueName: "DisplayName"; ValueData: "Arbor"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\AppUserModelId\io.github.valthvn.arbor"; ValueType: string; ValueName: "IconUri"; ValueData: "{app}\arbor.png"

[Run]
Filename: "{app}\arbor.exe"; Description: "{cm:LaunchProgram,Arbor}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: files; Name: "{app}\arbor.exe.old"
Type: files; Name: "{app}\.arbor-update-incoming.exe"
Type: filesandordirs; Name: "{app}\.arbor-update-*"
Type: files; Name: "{app}\.arbor-completing.lock"
Type: files; Name: "{app}\arbor-version"
Type: files; Name: "{app}\.zeron-completing.lock"
Type: files; Name: "{app}\zeron-version"
Type: filesandordirs; Name: "{app}\beta"
