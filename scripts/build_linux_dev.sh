#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# AeroDesk Packs - Cloud builder for linux-dev-core (ARM64)
# Powered by Always Possible

set -euo pipefail

PACK_TAG="${1:-${PACK_TAG:-packs-v0.1.0}}"
REPO_SLUG="${GITHUB_REPOSITORY:-alwayspossible0-pixal/AeroDesk-Packs}"
DIST_DIR="dist"
IMAGE_TAG="aerodesk-linux-dev:${PACK_TAG}"
CONTAINER_NAME="aerodesk-export-$$"
OUT_FILENAME="aerodesk-linux-dev-arm64-${PACK_TAG}.tar.gz"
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
  -f docker/Dockerfile.linux-dev \
  .

echo "Exporting flat ARM64 rootfs to ${OUT_PATH}..."
docker create --platform linux/arm64 --name "${CONTAINER_NAME}" "${IMAGE_TAG}" /opt/aerodesk/start-dev.sh >/dev/null
docker export "${CONTAINER_NAME}" | gzip -9 > "${OUT_PATH}"

SIZE_BYTES="$(wc -c < "${OUT_PATH}" | tr -d '[:space:]')"
APPROX_MB="$(( (SIZE_BYTES + 1048575) / 1048576 ))"
SHA256_HASH="$(sha256sum "${OUT_PATH}" | awk '{print $1}')"
DOWNLOAD_URL="https://github.com/${REPO_SLUG}/releases/download/${PACK_TAG}/${OUT_FILENAME}"

(
  cd "${DIST_DIR}"
  sha256sum "${OUT_FILENAME}" > SHA256SUMS-linux-dev.txt
)

python3 - "${DIST_DIR}/pack-meta-linux-dev.json" \
  "${OUT_FILENAME}" "${SHA256_HASH}" "${SIZE_BYTES}" "${APPROX_MB}" "${PACK_TAG}" "${DOWNLOAD_URL}" <<'PY'
import json, sys
out_path, filename, sha256, size_bytes, approx_mb, pack_tag, download_url = sys.argv[1:8]
payload = {
    "packId": "linux-dev-core",
    "filename": filename,
    "sha256": sha256,
    "sizeBytes": int(size_bytes),
    "approxSizeMb": int(approx_mb),
    "packTag": pack_tag,
    "downloadUrl": download_url,
    "publisher": "Always Possible"
}
with open(out_path, "w", encoding="utf-8") as fh:
    json.dump(payload, fh, indent=2)
    fh.write("\n")
PY

echo "Built ${OUT_PATH} (${SIZE_BYTES} bytes, ~${APPROX_MB} MB)"
echo "SHA-256: ${SHA256_HASH}"
