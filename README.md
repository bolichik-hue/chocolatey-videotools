# chocolatey-videotools

Chocolatey package source for **Video Tools** — a Windows desktop app for converting and merging video with ffmpeg.

- Project: https://bolik.online/videotools.php
- Releases: https://github.com/bolichik-hue/VideoTools/releases
- Package: `videotools` (version 0.15.0)

## Build and test

```powershell
choco pack
choco install videotools --source . -y
choco uninstall videotools -y
```

## Publish to the Chocolatey community repository

```powershell
choco apikey --key <API_KEY> --source https://push.chocolatey.org/
choco push videotools.0.15.0.nupkg --source https://push.chocolatey.org/
```

## Updating for a new release

1. `videotools.nuspec`: update `version` and `releaseNotes`.
2. `tools\chocolateyinstall.ps1`: update `url64` and `checksum64`.
3. Run `choco pack` and `choco push`.
