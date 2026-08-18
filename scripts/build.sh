#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${repo_root}/scripts/firmware_metadata.sh"
nano2_load_firmware_metadata "${repo_root}"

build_root="${PLOOPY_BUILD_ROOT:-${repo_root}/.build}"
qmk_dir="${build_root}/qmk_firmware"
keymap_source="${NANO2_KEYMAP_SOURCE}"
keymap_target="${qmk_dir}/keyboards/ploopyco/nano_2/keymaps/${QMK_KEYMAP}"
target_cpi="${NANO2_TARGET_CPI}"
firmware_name="${NANO2_FIRMWARE_NAME}"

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

if ! git -C "${qmk_dir}" cat-file -e "${QMK_COMMIT}^{commit}" 2>/dev/null; then
    git -C "${qmk_dir}" fetch --filter=blob:none "${QMK_REPOSITORY}" "${QMK_BRANCH}"
fi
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
echo "Target CPI: ${target_cpi}"
