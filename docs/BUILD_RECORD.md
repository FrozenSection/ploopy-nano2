# Build and verification record

## Build host

- Apple-silicon MacBook Air
- macOS 26.6.1
- QMK CLI 1.1.8 in a workspace-local Python environment
- Arm GNU Toolchain 13.2.Rel1 (`arm-none-eabi-gcc 13.2.1`)

## Source boundary

- Ploopy QMK: `a9b0289b65b8cf0a6943fba8e34c99c7d49e1eea`
- ChibiOS: `8bd61b804303f1614d574546c2dd735eeabb09f5`
- ChibiOS-Contrib: `8d863d9ee4eecea68ad8d15f7e7c2b451aea79d9`
- Pico SDK: `d0c5cac430cc955b65efa0e899748853d9a80928`

Build command:

```sh
qmk compile -kb ploopyco/nano_2/rev2_003 -km custom_via
```

## v0.2.0 completed checks

- An untouched vendor-default keymap compiled successfully before customization.
- The custom keymap compiled successfully with no source warnings or errors.
- The build included QMK `raw_hid`, `dynamic_keymap`, and `via` modules.
- The linked `dpi_array` is 10 bytes containing five little-endian 600 values (`58 02` repeated five times).
- The compiled default keycode is `0x00D1`, QMK's `MS_BTN1`.
- UF2 family ID is `0xE48BFF56` (RP2040), targeting `0x10000000`.
- Two consecutive v0.2.0 builds were byte-for-byte identical.

## Supplied v0.2.0 custom UF2

- Filename: `ploopy_nano2_rev2_003_600cpi_via_v0.2.0.uf2`
- Size: 81,920 bytes
- SHA-256: `b65f18abe86b85ec61f032e246732914a0f0be0c38c7746dd402246eade94a9a`

## Preserved v0.1.0 custom UF2

- Filename: `ploopy_nano2_rev2_003_1200cpi_via_v0.1.0.uf2`
- Size: 81,920 bytes
- SHA-256: `3acf811bbafb47ff7f73d2533b890bb765a3c6adf7f1a05fa34deff5b9e3eeb9`

## Official Ploopy rollback UF2

- Original repository name: `nano2_natural_dragscroll_toggle.uf2`
- Size: 93,696 bytes
- SHA-256: `74d50946490a1b69aaebb4c83b6537020721a2ecfe3b06df0b7357491a39f2c9`

## Unverified boundary

The Nano 2 was not connected during this build. Pointer feel, physical click behavior, button-held boot entry, live VIA communication, persistence after power cycle, and stock rollback remain hardware checks.
