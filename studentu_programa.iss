#define MyAppName "VU Arnoldas-Voroneckij Studentu programa"
#define MyAppVersion "3.0"
#define MyAppPublisher "VU"
#define MyAppExeName "studentu_programa.exe"

[Setup]
AppId={{8F9D7A36-2F20-4D0A-9B33-5C4E1A7D3000}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\VU\Arnoldas-Voroneckij
DefaultGroupName=VU\Arnoldas-Voroneckij
DisableProgramGroupPage=yes
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64
OutputDir=..\dist
OutputBaseFilename=Setup_v3.0
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayName={#MyAppName}
UninstallDisplayIcon={app}\{#MyAppExeName}

[Languages]
Name: "lithuanian"; MessagesFile: "compiler:Languages\Lithuanian.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Sukurti nuoroda darbalaukyje"; GroupDescription: "Papildomos nuorodos:"; Flags: checkedonce

[Files]
Source: "..\build\Release\studentu_programa.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\Release\StudentuDLL.dll"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{commonprograms}\VU\Arnoldas-Voroneckij\Studentu programa"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"
Name: "{autodesktop}\Studentu programa"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Paleisti studentu programa"; Flags: postinstall nowait skipifsilent
