# Security

Report vulnerabilities privately through this repository's GitHub security advisories.

The catalog signing key (`%USERPROFILE%\.re-maked-launcher\catalog-signing-key.pem`) must never be committed. If it leaks, generate a new pair, replace `crates/core/assets/own-catalog-public-key.pem` and release a new launcher.

Setup programs are checked against the SHA-256 that GitHub publishes for the release asset. They are not code-signed.
