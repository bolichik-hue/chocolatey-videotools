$ErrorActionPreference = 'Stop'

$packageName = 'videotools'
$toolsDir    = Split-Path -Parent $MyInvocation.MyCommand.Definition
$url64       = 'https://github.com/bolichik-hue/VideoTools/releases/download/v0.15.0/VideoTools-Setup-0.15.0.exe'
$checksum64  = '24c3565d244c55154ab218d42908382db88a81962b0c910a198035030a2c200d'

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
