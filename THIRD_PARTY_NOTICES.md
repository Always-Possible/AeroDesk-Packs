# Third-Party Notices

**AeroDesk Packs** (Powered by Always Possible) assembles open-source upstream software packages inside downloadable ARM64 Linux runtime packs. Each upstream project retains its own copyright and license terms:

| Component | Description | License |
| --- | --- | --- |
| **Debian (`bookworm-slim` / `trixie-slim`)** | Base Linux ARM64 rootfs packages (`bash`, `coreutils`, `ca-certificates`, `curl`, `xz-utils`, `file`, `nano`, `procps`, `iproute2`, `less`, `cabextract`, `pulseaudio-utils`, X11/xcb/audio/SDL2 runtime libraries) | DFSG / GPL / LGPL / MIT / BSD |
| **code-server (`v4.151.0` ARM64)** | Browser-based VS Code IDE server (`github.com/coder/code-server`) | MIT License |
| **Python 3 (`python3`, `python3-venv`, `python3-pip`)** | Python interpreter and standard package tooling | PSF License / MIT |
| **Clang / LLVM & Make** | C/C++ compiler toolchain and build automation (`llvm.org`) | Apache-2.0 WITH LLVM-exception / GPL-3.0-or-later |
| **Git** | Distributed version control system (`git-scm.com`) | GPL-2.0-only |
| **Kron4ek `Wine-Builds` (`10.0` x86_64 WoW64)** | Windows API compatibility layer (`github.com/Kron4ek/Wine-Builds`, `winehq.org`) | LGPL-2.1-or-later |
| **Box64 (`v0.4.4`)** | Linux x86_64 userspace emulator with ARM64 Dynarec (`github.com/ptitSeb/box64`) | MIT License |
| **DXVK (`v3.2.1`)** | Vulkan-based Direct3D 8/9/10/11 implementation (`github.com/doitsujin/dxvk`) | zlib License |
| **Mesa Turnip / Freedreno (`mesa-vulkan-drivers`, `libvulkan1`, `libgl1-mesa-dri`, `vulkan-tools`)** | Open-source Adreno Vulkan & DRI drivers (`mesa3d.org`) | MIT License |
| **X11 Client Utilities (`x11-utils`, `x11-xserver-utils`)** | Rootless X11 window metadata query utilities (`xwininfo`, `xprop`) | MIT / X11 License |
| **Liberation Fonts (`fonts-liberation`)** | Open-source metrically compatible desktop fonts | SIL OFL 1.1 |

VNC, noVNC, Xvfb, and Openbox have been removed from `pack-adreno-turnip-arm64` in favor of AeroDesk's native rootless X11 server (`/tmp/.X11-unix/X0`). No proprietary Microsoft Windows files, ISOs, or licensed DLLs/fonts are included in any AeroDesk runtime pack. Full license texts for Debian-packaged tools are documented upstream via Debian Salsa / `packages.debian.org/bookworm` and `packages.debian.org/trixie`.
