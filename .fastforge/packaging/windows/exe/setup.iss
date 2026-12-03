; Inno Setup script for the Mnemorium Windows client.
;
; fastforge renders this file with its packaging variables (${NAME}) and
; compiles it after staging the Flutter bundle under PACKAGING_DIRECTORY, so
; the identity comes from .fastforge/config.yaml and windows/runner/Runner.rc.
; fastforge's EXECUTABLE_NAME prefers the pubspec name (`ui.exe`), which does
; not exist, so the executable is named explicitly here; keep AppExe in sync
; with BINARY_NAME in windows/CMakeLists.txt.
;
; The installer is per-user: PrivilegesRequired=lowest resolves {autopf} to
; %LOCALAPPDATA%\Programs and never elevates.

#define AppExe "mnemorium-ui.exe"

[Setup]
AppId=${APP_ID}
AppName=${APP_DISPLAY_NAME}
AppVersion=${BUILD_NAME}
AppVerName=${APP_DISPLAY_NAME} ${BUILD_NAME}
AppPublisher=Mnemorium
AppPublisherURL=${APP_HOMEPAGE}
AppSupportURL=${APP_HOMEPAGE}
AppUpdatesURL=${APP_HOMEPAGE}
DefaultDirName={autopf}\Mnemorium
DefaultGroupName=${APP_DISPLAY_NAME}
DisableProgramGroupPage=yes
AllowNoIcons=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputBaseFilename=${OUTPUT_BASE_FILENAME}
SetupIconFile=${PACKAGING_DIRECTORY}\setup.ico
LicenseFile=${PACKAGING_DIRECTORY}\LICENSE
UninstallDisplayName=${APP_DISPLAY_NAME}
UninstallDisplayIcon={app}\{#AppExe}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "${PACKAGING_DIRECTORY}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs; Excludes: "setup.ico"

[Icons]
Name: "{autoprograms}\${APP_DISPLAY_NAME}"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\${APP_DISPLAY_NAME}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon
