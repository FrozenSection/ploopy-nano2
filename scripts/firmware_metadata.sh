#!/usr/bin/env bash

# Load release metadata shared by build.sh and verify.sh.
nano2_load_firmware_metadata() {
    local repo_root="$1"

    # shellcheck source=/dev/null
    source "${repo_root}/qmk-source.env"

    NANO2_KEYMAP_SOURCE="${repo_root}/keymap/${QMK_KEYMAP}"
    NANO2_VERSION="$(tr -d '[:space:]' < "${repo_root}/VERSION")"
    NANO2_TARGET_CPI="$(
        awk '$1 == "#define" && $2 == "NANO2_TARGET_CPI" { print $3; exit }' \
            "${NANO2_KEYMAP_SOURCE}/config.h"
    )"

    if [[ ! "${NANO2_TARGET_CPI}" =~ ^[0-9]+$ ]]; then
        echo "NANO2_TARGET_CPI must be defined as an integer in ${NANO2_KEYMAP_SOURCE}/config.h" >&2
        return 1
    fi

    if ((NANO2_TARGET_CPI < 480 || NANO2_TARGET_CPI > 4020)); then
        echo "NANO2_TARGET_CPI must be within the PAW3222 range of 480-4020 CPI" >&2
        return 1
    fi

    if [[ ! "${NANO2_VERSION}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
        echo "VERSION must contain a semantic version such as 0.2.0" >&2
        return 1
    fi

    NANO2_FIRMWARE_NAME="ploopy_nano2_rev2_003_${NANO2_TARGET_CPI}cpi_via_v${NANO2_VERSION}.uf2"
}
