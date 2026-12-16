# Testing

```powershell
cargo test --workspace
```

Tests run with the upstream catalog (see [ARCHITECTURE.md](ARCHITECTURE.md)), so they do not cover the shipped catalog's content. The build verifies its signature and icon hashes.
