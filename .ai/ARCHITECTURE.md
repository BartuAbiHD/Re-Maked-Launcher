# Architecture

- `crates/core`: catalog, versions, release parsing, asset choice. `catalog/` is verified and compiled in by `build.rs`, then refreshed at runtime (`hosted_catalog.rs`).
- `crates/native`: GitHub requests, detection (`detect.rs`), install and removal (`install.rs`). Setup programs are found through `_is1` uninstall keys.
- `crates/ui-egui`: interface. `i18n::brand` renames upstream product names when drawn.
- `apps/re-maked-launcher`: desktop shell, builds `re-maked-launcher.exe`.
- Cargo feature `upstream-catalog`: enabled only by dev-dependencies, so inherited tests see the original ArtCraft catalog. `re_maked_launcher_core::UPSTREAM` reflects it.
