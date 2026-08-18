# Ploopy Nano 2 firmware

Custom QMK firmware for a Ploopy Nano 2 `rev2_003`, with:

- requested 1200 CPI sensitivity;
- VIA support;
- left click as the compiled button default; and
- Ploopy's natural/toggle drag-scroll behavior if `Drag Scroll` is later assigned in VIA.

## Release status

Current version: **v0.1.0**

The firmware has compiled reproducibly and passed static UF2, checksum, CPI-table, keycode, and VIA-module checks. It has **not yet been flashed to hardware**. The first hardware-validated version should be tagged `v1.0.0` only after completing [the release checklist](docs/RELEASE_CHECKLIST.md).

## Firmware files

- Custom: [`firmware/custom/ploopy_nano2_rev2_003_1200cpi_via_v0.1.0.uf2`](firmware/custom/ploopy_nano2_rev2_003_1200cpi_via_v0.1.0.uf2)
- Official Ploopy rollback: [`firmware/stock/nano2_natural_dragscroll_toggle_stock.uf2`](firmware/stock/nano2_natural_dragscroll_toggle_stock.uf2)

See [flashing and rollback instructions](docs/FLASHING.md) before using either file.

## Important stock-firmware finding

The shipping UF2 does not have a clean-reset default of 1600 CPI. The checked source and shipping binary contain `{600, 900, 1200, 1600, 2400}`, with compiled default index `1`, or **900 CPI**. A particular device can still be operating at another value because QMK stores the selected index in emulated EEPROM.

The detailed implementation analysis and rationale for the safe 1200-CPI override are in [firmware notes](docs/FIRMWARE_NOTES.md).

## Repository layout

```text
firmware/       Versioned custom UF2, official rollback UF2, and hashes
keymap/         Complete QMK keymap source added by this project
via/            Ploopy Nano 2 VIA device definition
docs/           Flashing, implementation notes, build evidence, checklist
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

1. Edit the files under `keymap/lower_cpi_1200_via/`.
2. Update `VERSION` and `CHANGELOG.md` when the change warrants a release.
3. Run `./scripts/build.sh` and `./scripts/verify.sh`.
4. Test on the Nano 2, including normal bootloader entry and stock rollback.
5. Commit the source and generated UF2 together, then create a matching Git tag.

## License

The keymap and firmware are derived from QMK and are provided under GPL-2.0-or-later. See [`LICENSE`](LICENSE).
