# Build

Rust 1.95 or newer. `build.bat` builds the release program and the setup program (needs Inno Setup 6).

```powershell
cargo build --release -p re-maked-launcher
```

After editing `catalog/catalog.toml`, sign it first or the build fails. `cargo test` also needs network access once: the upstream test catalog is downloaded from getartcraft.com.
