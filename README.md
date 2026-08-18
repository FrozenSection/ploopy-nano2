# Ploopy Nano 2 firmware

Custom QMK firmware for a Ploopy Nano 2 `rev2_003`, with:

- device-level sensitivity tuned for controlled whole-slide-image panning;
- VIA support;
- left click as the compiled button default; and
- Ploopy's natural/toggle drag-scroll behavior if `Drag Scroll` is later assigned in VIA.

## Release status

The current release number is stored in [`VERSION`](VERSION), and the current CPI is stored in `NANO2_TARGET_CPI` in [`keymap/custom_via/config.h`](keymap/custom_via/config.h). These are the authoritative values; release documents do not duplicate them.

The firmware has compiled reproducibly and passed static UF2, checksum, CPI-table, keycode, and VIA-module checks. Version 0.2.0 has also passed an initial hardware-use test: it flashed successfully, produced working pointer movement, and provided useful whole-slide-image panning at 600 CPI. Extended motion testing, VIA, persistence, bootloader recovery, and stock rollback remain open. See the [hardware test log](docs/HARDWARE_TESTING.md). The first fully hardware-validated version should be tagged `v1.0.0` only after completing [the release checklist](docs/RELEASE_CHECKLIST.md).

## Firmware files

- Custom builds: [`firmware/custom/`](firmware/custom/). Use the CPI- and version-matched file printed by `scripts/build.sh`.
- Official Ploopy rollback: [`firmware/stock/nano2_natural_dragscroll_toggle_stock.uf2`](firmware/stock/nano2_natural_dragscroll_toggle_stock.uf2)

See [flashing and rollback instructions](docs/FLASHING.md) before using either file.

## Important stock-firmware finding

The shipping UF2 does not have a clean-reset default of 1600 CPI. The checked source and shipping binary contain `{600, 900, 1200, 1600, 2400}`, with compiled default index `1`, or **900 CPI**. A particular device can still be operating at another value because QMK stores the selected index in emulated EEPROM.

The detailed implementation analysis and rationale for the safe fixed-CPI override are in [firmware notes](docs/FIRMWARE_NOTES.md).

## Repository layout

```text
firmware/       Versioned custom UF2, official rollback UF2, and hashes
keymap/         Complete QMK keymap source added by this project
via/            Ploopy Nano 2 VIA device definition
docs/           Flashing, implementation notes, build evidence, test log, checklist
scripts/        Reproducible build and integrity verification
qmk-source.env  Pinned QMK repository, branch, commit, keyboard, and keymap
VERSION         Firmware-project version
```

The full QMK tree is intentionally not committed. `scripts/build.sh` obtains the pinned Ploopy QMK revision in `.build/`, copies this repository's keymap into it, and compiles the UF2.

## Rebuild on macOS

Install the [official QMK environment](https://docs.qmk.fm/newbs_getting_started), confirm that both `qmk` and `arm-none-eabi-gcc` are available, then run:

```sh
./scripts/build.sh
./scripts/verify.sh
```

The original supplied binary was built on Apple silicon with QMK CLI 1.1.8 and Arm GNU Toolchain 13.2.Rel1. Exact source and verification details are in [the build record](docs/BUILD_RECORD.md).

## Future change workflow

1. Change only `NANO2_TARGET_CPI` in `keymap/custom_via/config.h` for a different sensitivity.
2. Update `VERSION` and `CHANGELOG.md` for the new release.
3. Run `./scripts/build.sh`; it reads the CPI definition and names the UF2 automatically.
4. Run `./scripts/verify.sh`.
5. Test on the Nano 2, including normal bootloader entry and stock rollback.
6. Commit the source and generated UF2 together, then create a matching Git tag.

## License

The keymap and firmware are derived from QMK and are provided under GPL-2.0-or-later. See [`LICENSE`](LICENSE).
