#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${repo_root}/qmk-source.env"

build_root="${PLOOPY_BUILD_ROOT:-${repo_root}/.build}"
qmk_dir="${build_root}/qmk_firmware"
keymap_source="${repo_root}/keymap/${QMK_KEYMAP}"
keymap_target="${qmk_dir}/keyboards/ploopyco/nano_2/keymaps/${QMK_KEYMAP}"
version="$(tr -d '[:space:]' < "${repo_root}/VERSION")"
firmware_name="ploopy_nano2_rev2_003_1200cpi_via_v${version}.uf2"

for required_command in git qmk arm-none-eabi-gcc rsync shasum; do
    if ! command -v "${required_command}" >/dev/null 2>&1; then
        echo "Missing required command: ${required_command}" >&2
        exit 1
    fi
done

if [[ ! -d "${qmk_dir}/.git" ]]; then
    mkdir -p "${build_root}"
    git clone --filter=blob:none "${QMK_REPOSITORY}" "${qmk_dir}"
fi

git -C "${qmk_dir}" fetch --filter=blob:none origin "${QMK_BRANCH}"
git -C "${qmk_dir}" checkout --detach "${QMK_COMMIT}"
git -C "${qmk_dir}" submodule update --init --recursive

mkdir -p "${keymap_target}"
rsync -a --delete "${keymap_source}/" "${keymap_target}/"

(
    cd "${qmk_dir}"
    qmk compile -kb "${QMK_KEYBOARD}" -km "${QMK_KEYMAP}"
)

generated_uf2="${qmk_dir}/ploopyco_nano_2_rev2_003_${QMK_KEYMAP}.uf2"
destination_dir="${repo_root}/firmware/custom"
mkdir -p "${destination_dir}"
cp "${generated_uf2}" "${destination_dir}/${firmware_name}"

(
    cd "${repo_root}/firmware"
    shasum -a 256 custom/*.uf2 stock/*.uf2 > SHA256SUMS.txt
)

echo "Built firmware/custom/${firmware_name}"
