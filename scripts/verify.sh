#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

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
