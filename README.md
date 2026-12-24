# AeroDesk Packs

Cloud-built ARM64 runtime rootfs packs for **AeroDesk** (**Powered by Always Possible**).

## Available Packs
- `linux-dev-core` (`linux/arm64`): Debian Bookworm slim rootfs with Bash, Git, Python 3 (`venv` + `pip`), Clang/LLVM, Make, Nano, networking utilities, and pinned ARM64 `code-server` bound strictly to loopback `127.0.0.1:8443`.
- `pack-adreno-turnip-arm64` (`linux/arm64`): Debian Trixie slim rootfs for AeroDesk's **Native Rootless X11** architecture (zero VNC, zero noVNC, zero Xvfb, zero Openbox). Bundles **Kron4ek `Wine-Builds` `10.0` x86_64 WoW64**, **Box64 `v0.4.4` (`ARM_DYNAREC`)**, **DXVK `v3.2.1`** (`x64` + `x32`), **Mesa Freedreno (Turnip)** Vulkan ICD manifest (`/opt/aerodesk/packs/turnip/freedreno_icd.aarch64.json`), Liberation Fonts, and `/opt/aerodesk/x11-window-watch.py` window metadata watcher targeting `/tmp/.X11-unix/X0`.

## Cloud-Only Build Policy
All runtime rootfs archives are built strictly on GitHub Actions cloud runners (`ubuntu-latest` + QEMU ARM64 Buildx for `linux-dev-core`; native `ubuntu-24.04-arm` for `pack-adreno-turnip-arm64`) and published exclusively as GitHub Release assets (never committed to Git history). No proprietary Microsoft Windows files, ISOs, or licensed DLLs/fonts are included.

## Build Trigger (GitHub Actions)
Run the `Build Runtime Packs` workflow (`build-packs.yml`) via `workflow_dispatch` with:
- `pack_tag`: release tag name (e.g. `packs-v0.2.1`)
- `target_pack`: `linux-dev`, `adreno-turnip`, or `all`

## License
Scripts and build recipes in this repository are licensed under **GNU GPL v3.0 or later** ([LICENSE](LICENSE)). Third-party upstream binaries installed into released rootfs images remain subject to their respective open-source licenses; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
