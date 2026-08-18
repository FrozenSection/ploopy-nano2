#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${repo_root}/scripts/firmware_metadata.sh"
nano2_load_firmware_metadata "${repo_root}"

expected_firmware="${repo_root}/firmware/custom/${NANO2_FIRMWARE_NAME}"
if [[ ! -f "${expected_firmware}" ]]; then
    echo "Current release firmware is missing: ${expected_firmware}" >&2
    echo "Run ./scripts/build.sh before verification." >&2
    exit 1
fi

(
    cd "${repo_root}/firmware"
    if command -v shasum >/dev/null 2>&1; then
        shasum -a 256 -c SHA256SUMS.txt
    else
        sha256sum -c SHA256SUMS.txt
    fi
)

python3 "${repo_root}/scripts/verify_uf2.py" \
    "${repo_root}"/firmware/custom/*.uf2 \
    "${repo_root}"/firmware/stock/*.uf2

python3 -m json.tool "${repo_root}/via/nano2.json" >/dev/null
echo "VIA JSON: valid"
echo "Current release: ${NANO2_FIRMWARE_NAME}"
