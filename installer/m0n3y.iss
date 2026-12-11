; Bộ cài m0n3y cho Windows.
; Không gọi ISCC trực tiếp: chạy scripts\build-release.ps1, script truyền vào
; AppVersion, FileVersion và BuildDir.

#if !Defined(AppVersion) || !Defined(FileVersion) || !Defined(BuildDir)
  #error Thieu tham so. Hay chay scripts\build-release.ps1
#endif

[Setup]
; Không bao giờ đổi AppId: Windows dùng nó để nhận ra bản đã cài khi nâng cấp.
AppId={{0353BB64-CE5A-4F31-BDFC-97A3C113692A}
AppName=m0n3y
AppVersion={#AppVersion}
AppVerName=m0n3y {#AppVersion}
AppPublisher=m0n3y
AppPublisherURL=https://github.com/guong-de-thay/m0n3y
AppSupportURL=https://github.com/guong-de-thay/m0n3y/issues
AppUpdatesURL=https://github.com/guong-de-thay/m0n3y/releases
VersionInfoVersion={#FileVersion}

; Cài cho riêng người dùng hiện tại, không cần quyền admin:
; {autopf} = %LOCALAPPDATA%\Programs.
PrivilegesRequired=lowest
DefaultDirName={autopf}\m0n3y
DefaultGroupName=m0n3y
DisableProgramGroupPage=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0

; Trùng tên mutex trong windows\runner\main.cpp để nhắc đóng app đang chạy.
AppMutex=vn.m0n3y.m0n3y.SingleInstance

WizardStyle=modern
SetupIconFile=..\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\m0n3y.exe
UninstallDisplayName=m0n3y
Compression=lzma2
SolidCompression=yes
OutputBaseFilename=m0n3y-{#AppVersion}-setup

[Languages]
Name: "vi"; MessagesFile: "Vietnamese.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#BuildDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\m0n3y"; Filename: "{app}\m0n3y.exe"
Name: "{group}\{cm:UninstallProgram,m0n3y}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\m0n3y"; Filename: "{app}\m0n3y.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\m0n3y.exe"; Description: "{cm:LaunchProgram,m0n3y}"; Flags: nowait postinstall skipifsilent

; Cố ý không có [UninstallDelete]: dữ liệu ở %APPDATA%\vn.m0n3y\m0n3y phải còn
; nguyên sau khi gỡ.
