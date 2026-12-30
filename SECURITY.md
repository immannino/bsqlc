# Security

Report a vulnerability privately through
[GitHub's security advisories](https://github.com/immannino/bsqlc/security/advisories/new).
Please do not open a public issue for it.

Fixes go into a new release of the latest version only. `bsqlc` is early software for a
pre-alpha language (`Blood 0.0.27`). It is pure Blood with zero FFI and uses `std.crypto.sha256`
only for deterministic manifest checksums of local source and generated files.

Problems in Blood itself or its first-party packages (including unaudited pre-alpha cryptography
and TLS) belong with [`anomalyco/blood`](https://github.com/anomalyco/blood/blob/dev/.github/SECURITY.md).
