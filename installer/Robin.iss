#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif

#define AppName "Robin"
#define AppExeName "robin.exe"

[Setup]
AppId={{B62DAA4E-8E76-4D77-9AC9-982E1DCE6A20}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=Robin contributors
DefaultDirName={localappdata}\Programs\Robin
DefaultGroupName=Robin
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
SetupIconFile=..\Assets\robin.ico
UninstallDisplayIcon={app}\{#AppExeName}
LicenseFile=..\LICENSE
OutputDir=Output
OutputBaseFilename=Robin-Setup-{#AppVersion}-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Files]
Source: "..\publish\win-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Robin"; Filename: "{app}\{#AppExeName}"; WorkingDir: "{app}"
Name: "{autodesktop}\Robin"; Filename: "{app}\{#AppExeName}"; WorkingDir: "{app}"; Tasks: desktopicon
