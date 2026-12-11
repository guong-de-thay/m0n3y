<#
.SYNOPSIS
  Build bản Release rồi đóng gói thành bộ cài và bản zip portable trong dist\.
.DESCRIPTION
  Cần: Flutter trong PATH, Visual Studio (Desktop development with C++) và
  Inno Setup 6.5 trở lên.
.PARAMETER Version
  X.Y.Z hoặc X.Y.Z-hậu_tố. Mặc định lấy từ pubspec.yaml.
.EXAMPLE
  .\scripts\build-release.ps1
.EXAMPLE
  .\scripts\build-release.ps1 -Version 1.0.0-mvp
#>
param(
    [string]$Version,
    [int]$BuildNumber = 1
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot

if (-not [Environment]::Is64BitProcess) {
    throw 'Hãy chạy bằng PowerShell 64-bit.'
}

$match = Select-String -Path (Join-Path $root 'pubspec.yaml') -Pattern '^version:\s*(\d+\.\d+\.\d+)' |
    Select-Object -First 1
if (-not $match) { throw 'Không đọc được version trong pubspec.yaml.' }
$pubVersion = $match.Matches[0].Groups[1].Value

if (-not $Version) { $Version = $pubVersion }
if ($Version -notmatch '^(\d+\.\d+\.\d+)(-[0-9A-Za-z.-]+)?$') {
    throw "Version '$Version' không đúng dạng X.Y.Z hoặc X.Y.Z-hậu_tố."
}
$buildName = $Matches[1]
if ($buildName -ne $pubVersion) {
    throw "Version $Version không khớp pubspec.yaml ($pubVersion). Hãy tăng version trong pubspec.yaml trước khi gắn tag."
}

# Tìm ISCC trước khi build để thiếu thì dừng ngay.
$iscc = (Get-Command iscc.exe -ErrorAction SilentlyContinue).Source
if (-not $iscc) {
    $bases = $env:ProgramFiles, ${env:ProgramFiles(x86)}, (Join-Path $env:LOCALAPPDATA 'Programs')
    $iscc = foreach ($major in 7, 6) {
        foreach ($base in $bases) { Join-Path $base "Inno Setup $major\ISCC.exe" }
    }
    $iscc = $iscc | Where-Object { Test-Path $_ } | Select-Object -First 1
}
if (-not $iscc) {
    throw 'Không tìm thấy Inno Setup. Cài bằng: winget install JRSoftware.InnoSetup'
}

Push-Location $root
try {
    flutter build windows --release --build-name $buildName --build-number $BuildNumber
    if ($LASTEXITCODE -ne 0) { throw 'flutter build thất bại.' }
}
finally {
    Pop-Location
}

$release = Join-Path $root 'build\windows\x64\runner\Release'

# Kèm VC++ runtime để chạy được trên máy chưa cài Visual C++ Redistributable.
foreach ($dll in 'msvcp140.dll', 'vcruntime140.dll', 'vcruntime140_1.dll') {
    Copy-Item (Join-Path $env:SystemRoot "System32\$dll") $release -Force
}

$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null

$zip = Join-Path $dist "m0n3y-$Version-portable-win-x64.zip"
Compress-Archive -Path (Join-Path $release '*') -DestinationPath $zip -Force

& $iscc "/DAppVersion=$Version" "/DFileVersion=$buildName.$BuildNumber" "/DBuildDir=$release" "/O$dist" (Join-Path $root 'installer\m0n3y.iss')
if ($LASTEXITCODE -ne 0) { throw 'Đóng gói bộ cài thất bại.' }

Get-ChildItem $dist -Filter "m0n3y-$Version-*" | Select-Object Name, Length
