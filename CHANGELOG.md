# Changelog

This project follows [Semantic Versioning](https://semver.org/). Versions below 1.0.0 are pre-hardware-validation builds.

## [0.2.0] - 2026-08-18

### Changed

- Reduced the Nano 2 target from 1200 CPI to 600 CPI for controlled whole-slide-image panning while leaving the preferred Windows mouse settings unchanged.
- Replaced CPI-specific keymap paths with the generic `custom_via` keymap.
- Made `NANO2_TARGET_CPI` in `config.h` the single CPI source used by both QMK and the generated UF2 filename.
- Added build-time validation for a missing, malformed, or out-of-range target CPI.

### Post-release hardware observation

- The 600-CPI UF2 flashed, booted, and provided working pointer movement.
- With the existing Windows pointer speed of 12 and Enhanced Pointer Precision enabled, 600 CPI felt slow for ordinary desktop navigation but approximately right for whole-slide-image panning.
- The target remains 600 CPI while extended testing continues.

### Known limitations

- Extended motion quality, live VIA behavior, mapping persistence, button-held boot entry as a recovery test, and stock rollback remain to be verified.

## [0.1.0] - 2026-08-18

### Added

- Reproducible Ploopy Nano 2 `rev2_003` QMK build pinned to Ploopy commit `a9b0289b65b8cf0a6943fba8e34c99c7d49e1eea`.
- Requested 1200 CPI across all five persisted stock sensitivity indices.
- VIA support with `MS_BTN1` as the compiled default button action.
- Natural/toggle drag-scroll semantics for future VIA remapping.
- Versioned custom UF2 and official Ploopy stock rollback UF2.
- Local verification scripts and GitHub Actions integrity checks.

### Known limitations

- Firmware has not yet been flashed or tested on physical hardware.
- Live VIA behavior, button-held boot entry, pointer feel, and rollback remain to be verified.
