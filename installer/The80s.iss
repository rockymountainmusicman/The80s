; Inno Setup script, built by the CI workflow (see .github/workflows/build.yml)
[Setup]
AppId={{D4B7206E-91C3-4F8A-B65D-3A0E8C17F924}
AppName=The80s
AppVersion=0.1.0
AppPublisher=uFx
DefaultDirName={autopf}\The80s
DisableProgramGroupPage=yes
SourceDir=..
OutputDir=installer\Output
OutputBaseFilename=The80s-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin

[Types]
Name: "full"; Description: "Full installation"
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin"; Types: full custom; Flags: fixed
Name: "standalone"; Description: "Standalone application"; Types: full

[Files]
Source: "dist\VST3\The80s.vst3\*"; DestDir: "{commoncf64}\VST3\The80s.vst3"; Flags: recursesubdirs createallsubdirs ignoreversion; Components: vst3
Source: "dist\Standalone\The80s.exe"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist; Components: standalone

[Icons]
Name: "{autoprograms}\The80s"; Filename: "{app}\The80s.exe"; Components: standalone
