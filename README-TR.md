# Re-Maked Launcher

[English](README.md)

Re-Maked uygulamalarını Windows'ta kurar, günceller ve açar.

| Uygulama | Depo |
| --- | --- |
| Apple Music Re-Maked | <https://github.com/BartuAbiHD/Apple-Music-Re-Maked> |
| WhatsRustApp | <https://github.com/BartuAbiHD/WhatsRustApp> |

## Uygulamalar ve güncellemeler nasıl geliyor

- **Yeni sürümler:** her uygulamanın GitHub Releases sayfasından okunur. `…-setup.exe` dosyalı bir sürüm yayınlaman yeterli.
- **Yeni uygulamalar:** Ed25519 ile imzalanan [`catalog/catalog.toml`](catalog/catalog.toml) dosyasında listelenir. Launcher açılışta bu dosyayı bu depodan indirir; yeni uygulama için launcher sürümü çıkarmak gerekmez. Adımlar: [.ai/ADDING_A_FEATURE.md](.ai/ADDING_A_FEATURE.md).

## Derleme

```powershell
cargo run -p re-maked-launcher
```

Program: `target\debug\re-maked-launcher.exe`. Ayrıntı: [.ai/BUILD.md](.ai/BUILD.md).

## Kurulum

`build.bat` dosyasını çalıştır. Release derlemesi alır ve [Inno Setup 6](https://jrsoftware.org/isinfo.php) kuruluysa `dist\re-maked-launcher-<sürüm>-setup.exe` kurulum programını üretir.

## Durum

- Launcher henüz kendini güncellemiyor.
- Bu iki uygulama için yalnızca Windows destekleniyor.
- `packaging/` betikleri ve `docs/` sayfaları hâlâ üst projeyi anlatıyor.

## Köken ve lisans

[ArtCraft Launcher](https://github.com/storytold/craft-launcher) projesinden çatallandı. Bu proje [AGPL-3.0](LICENSE) lisanslıdır; dayandığı üst proje kodu [MIT](LICENSE-MIT) veya [Apache-2.0](LICENSE-APACHE) ile sunulur. [NOTICE](NOTICE) ve [ATTRIBUTION.md](ATTRIBUTION.md) dosyalarına bakın.
