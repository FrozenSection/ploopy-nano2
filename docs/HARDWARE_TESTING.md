# Hardware test log

## 2026-08-18 — v0.2.0 initial use

### Intended use and host settings

- Primary role: supplemental pointing device for panning whole-slide images on Windows.
- Windows pointer speed remained at 12.
- Windows Enhanced Pointer Precision remained enabled.
- The traditional mouse configuration was intentionally left unchanged.

### Results

- `ploopy_nano2_rev2_003_600cpi_via_v0.2.0.uf2` flashed and booted successfully.
- The Nano 2 enumerated and provided working pointer movement.
- 600 CPI felt slow for ordinary Windows navigation but approximately right for whole-slide-image panning.
- The current decision is to retain 600 CPI during extended use rather than optimize for general pointer navigation.
- Because sensitivity was changed in the Nano 2 firmware, the preferred traditional-mouse behavior was not altered through a global Windows setting.

### Still to verify

- Extended X/Y motion quality, including any stalls or unexpected behavior.
- The physical button's compiled left-click fallback and VIA-displayed mapping as separate tests.
- VIA remapping and persistence after a power cycle.
- Button-held `RPI-RP2` entry as a documented recovery test.
- Stock-firmware rollback and subsequent restoration of the custom firmware.

This is partial hardware validation, not completion of the `v1.0.0` release checklist.
