# Changelog

This project follows [Semantic Versioning](https://semver.org/). Versions below 1.0.0 are pre-hardware-validation builds.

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
