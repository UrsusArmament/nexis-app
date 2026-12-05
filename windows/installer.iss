; MeshCore Open TAK installer (Inno Setup 6), built by .github/workflows/build.yml:
;   ISCC /DAppVersion=9.5.0-tak /DNumericVersion=9.5.0.1234
;        /DSourceDir=...\build\windows\x64\runner\Release /DOutputDir=...\dist installer.iss
; Installs per user (no administrator prompt), so the app's own updater can run
; it silently: meshcore-open-tak-windows-setup.exe /SILENT closes the running
; app, updates it and starts it again.

#ifndef AppVersion
  #define AppVersion "0.0.0-dev"
#endif
#ifndef NumericVersion
  #define NumericVersion "0.0.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "..\build\windows\x64\runner\Release"
#endif
#ifndef OutputDir
  #define OutputDir "..\dist"
#endif

#define AppName "NEXIS"
#define AppExe "meshcore_open.exe"

[Setup]
AppId={{DFBBE33C-4C11-4E21-BE17-4CF17DD8AB96}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
VersionInfoVersion={#NumericVersion}
AppPublisher=Ursus Works
AppPublisherURL=https://github.com/UrsusArmament/nexis-app
AppUpdatesURL=https://github.com/UrsusArmament/nexis-app/releases/tag/latest-build
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir={#OutputDir}
OutputBaseFilename=meshcore-open-tak-windows-setup
SetupIconFile=runner\resources\app_icon.ico
UninstallDisplayIcon={app}\{#AppExe}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[InstallDelete]
; Flutter's assets and plugin DLLs change between builds; start clean.
Type: filesandordirs; Name: "{app}\data"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
; Also runs after a silent update, so the app comes back by itself.
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall
