# Re-Maked Launcher

[Türkçe](README-TR.md)

Installs, updates and opens the Re-Maked apps on Windows.

| App | Repository |
| --- | --- |
| Apple Music Re-Maked | <https://github.com/BartuAbiHD/Apple-Music-Re-Maked> |
| WhatsRustApp | <https://github.com/BartuAbiHD/WhatsRustApp> |

## How apps and updates arrive

- **New versions:** read from each app's GitHub Releases. Publish a release with a `…-setup.exe` asset and the launcher offers it.
- **New apps:** listed in [`catalog/catalog.toml`](catalog/catalog.toml), signed with an Ed25519 key. The launcher downloads it from this repository at startup, so a new app needs no new launcher release. See [.ai/ADDING_A_FEATURE.md](.ai/ADDING_A_FEATURE.md).

## Build

```powershell
cargo run -p re-maked-launcher
```

The program is `target\debug\re-maked-launcher.exe`. Details: [.ai/BUILD.md](.ai/BUILD.md).

## Install

Run `build.bat`. It makes a release build and, with [Inno Setup 6](https://jrsoftware.org/isinfo.php), the setup program `dist\re-maked-launcher-<version>-setup.exe`.

## Status

- The launcher does not update itself yet.
- Only Windows is supported for these two apps.
- Apart from `packaging/windows/installer.iss`, the packaging scripts under `packaging/` and the pages under `docs/` still describe the upstream project.

## Origin and licence

Forked from [ArtCraft Launcher](https://github.com/storytold/craft-launcher). This project is licensed under [AGPL-3.0](LICENSE); the upstream code it builds on is available under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE). See [NOTICE](NOTICE) and [ATTRIBUTION.md](ATTRIBUTION.md). The ArtCraft name and logo are trademarks of their owner and are not used as this project's brand.
