$ErrorActionPreference = 'Stop'

$packageName = 'videotools'
$softwareNamePattern = 'Video_tools*'

[array]$keys = Get-UninstallRegistryKey -SoftwareName $softwareNamePattern

if ($keys.Count -eq 1) {
  $uninstallString = ($keys[0].UninstallString -replace '"', '').Trim()
  $packageArgs = @{
    packageName    = $packageName
    fileType       = 'exe'
    file           = $uninstallString
    silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
    validExitCodes = @(0)
  }
  Uninstall-ChocolateyPackage @packageArgs
} elseif ($keys.Count -gt 1) {
  Write-Warning "Found more than one uninstall entry for '$softwareNamePattern': $($keys.Name -join ', ')"
  throw "Multiple installations found; remove Video Tools manually."
} else {
  Write-Warning "No uninstall entry found for '$softwareNamePattern'."
}
