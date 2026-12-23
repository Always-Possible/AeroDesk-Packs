# AeroDesk Packs

Cloud-built ARM64 runtime rootfs packs for **AeroDesk** (**Powered by Always Possible**).

## Available Packs
- `linux-dev-core` (`linux/arm64`): Debian Bookworm slim rootfs with Bash, Git, Python 3 (`venv` + `pip`), Clang/LLVM, Make, Nano, networking utilities, and pinned ARM64 `code-server` bound strictly to loopback `127.0.0.1:8443`.

## Cloud-Only Build Policy
All runtime rootfs archives are built strictly on GitHub Actions cloud runners (`ubuntu-latest` + QEMU ARM64 Buildx) and published exclusively as GitHub Release assets (never committed to Git history).

## Build Trigger (GitHub Actions)
Run the `Build Runtime Packs` workflow (`build-packs.yml`) via `workflow_dispatch` with:
- `pack_tag`: release tag name (e.g. `packs-v0.1.0`)
- `target_pack`: `linux-dev` or `all`

## License
Scripts and build recipes in this repository are licensed under **GNU GPL v3.0 or later** ([LICENSE](LICENSE)). Third-party upstream binaries installed into released rootfs images remain subject to their respective open-source licenses; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
