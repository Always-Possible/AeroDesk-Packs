#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# AeroDesk Packs - Cloud builder for pack-adreno-turnip-arm64 (x86_64 Wine WoW64 + Box64 + DXVK + Turnip, Native X11)
# Powered by Always Possible

set -euo pipefail

PACK_TAG="${1:-${PACK_TAG:-packs-v0.2.1}}"
REPO_SLUG="${GITHUB_REPOSITORY:-Always-Possible/AeroDesk-Packs}"
DIST_DIR="dist"
IMAGE_TAG="aerodesk-adreno-turnip:${PACK_TAG}"
CONTAINER_NAME="aerodesk-turnip-export-$$"
OUT_FILENAME="aerodesk-adreno-turnip-arm64-${PACK_TAG}.tar.gz"
OUT_PATH="${DIST_DIR}/${OUT_FILENAME}"

mkdir -p "${DIST_DIR}"

cleanup() {
  docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "Building ${IMAGE_TAG} (linux/arm64)..."
docker buildx build \
  --platform linux/arm64 \
  --load \
  -t "${IMAGE_TAG}" \
  -f docker/Dockerfile.wine-adreno-turnip \
  .

echo "Running runtime verification inside built image..."
BOX64_VER="$(docker run --rm --platform linux/arm64 "${IMAGE_TAG}" /usr/local/bin/box64 --version | tr -d '\r' | head -n 1)"
WINE_VER="$(docker run --rm --platform linux/arm64 "${IMAGE_TAG}" bash -lc 'WINEDEBUG=-all /usr/local/bin/box64 /opt/aerodesk/wine/bin/wine --version' | tr -d '\r' | tail -n 1)"
echo "Verified Box64: ${BOX64_VER}"
echo "Verified Wine via Box64: ${WINE_VER}"

echo "Exporting flat ARM64 rootfs to ${OUT_PATH}..."
docker create --platform linux/arm64 --name "${CONTAINER_NAME}" "${IMAGE_TAG}" /opt/aerodesk/start-wine.sh >/dev/null
docker export "${CONTAINER_NAME}" | gzip -9 > "${OUT_PATH}"

SIZE_BYTES="$(wc -c < "${OUT_PATH}" | tr -d '[:space:]')"
APPROX_MIB="$(( (SIZE_BYTES + 1048575) / 1048576 ))"
SHA256_HASH="$(sha256sum "${OUT_PATH}" | awk '{print $1}')"
DOWNLOAD_URL="https://github.com/${REPO_SLUG}/releases/download/${PACK_TAG}/${OUT_FILENAME}"

(
  cd "${DIST_DIR}"
  sha256sum "${OUT_FILENAME}" > SHA256SUMS-adreno-turnip.txt
)

python3 - "${DIST_DIR}/pack-meta-adreno-turnip.json" \
  "${OUT_FILENAME}" "${SHA256_HASH}" "${SIZE_BYTES}" "${APPROX_MIB}" "${PACK_TAG}" "${DOWNLOAD_URL}" \
  "${BOX64_VER}" "${WINE_VER}" <<'PY'
import json, sys
out_path, filename, sha256, size_bytes, approx_mib, pack_tag, download_url, box64_ver, wine_ver = sys.argv[1:10]
payload = {
    "packId": "pack-adreno-turnip-arm64",
    "filename": filename,
    "sha256": sha256,
    "sizeBytes": int(size_bytes),
    "approxSizeMb": int(approx_mib),
    "packTag": pack_tag,
    "downloadUrl": download_url,
    "verifiedVersions": {
        "box64": box64_ver,
        "wine": wine_ver,
    },
    "components": {
        "base": "debian:trixie-slim (linux/arm64)",
        "wine": "Kron4ek Wine-Builds 10.0 x86_64 WoW64",
        "box64": "v0.4.4 (ARM_DYNAREC)",
        "dxvk": "v3.2.1 (x64+x32)",
        "gpuDriver": "Mesa Freedreno Turnip ICD",
        "display": "Native rootless X11 (/tmp/.X11-unix/X0) + x11-window-watch.py"
    },
    "publisher": "Always Possible"
}
with open(out_path, "w", encoding="utf-8") as fh:
    json.dump(payload, fh, indent=2)
    fh.write("\n")
PY

echo "Built ${OUT_PATH} (${SIZE_BYTES} bytes, ~${APPROX_MIB} MiB)"
echo "SHA-256: ${SHA256_HASH}"
