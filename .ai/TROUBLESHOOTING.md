# Troubleshooting

- `catalog signature does not match`: run `packaging/sign-catalog.ps1`.
- An installed app is not detected: check `DisplayName`, `Publisher` and `InstallLocation` under `HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\…_is1`.
