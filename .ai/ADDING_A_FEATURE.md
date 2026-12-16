# Adding an app to the catalog

1. The app's repository must be under `BartuAbiHD`, with releases that have `<id>-<version>-setup.exe` (or `<id>-v<version>-x86_64-pc-windows-msvc-setup.exe`). `<id>` is the app name in lower case with `-` for spaces.
2. The installer must be per-user Inno Setup; its `AppName` must equal the catalog `name`, and `AppPublisher` must be `BartuAbiHD`.
3. Put a PNG icon (at most 512×512 and 256 KiB) at `catalog/icons/<id>-<sha256>.png`.
4. Add an `[[apps]]` block to `catalog/catalog.toml`.
5. Sign: `pwsh packaging/sign-catalog.ps1`.
6. Commit the catalog, signature and icon to `main`. Running launchers see it on their next start.
