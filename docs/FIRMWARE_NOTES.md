# Firmware implementation notes

## Source boundary

- Repository: <https://github.com/ploopyco/qmk_firmware>
- Branch: `ploopyco/nano-2`
- Commit: `a9b0289b65b8cf0a6943fba8e34c99c7d49e1eea`
- Keyboard: `ploopyco/nano_2/rev2_003`
- Custom keymap: `custom_via`

The current QMK path uses `nano_2`. Ploopy's separate Nano 2 programming page still contains the obsolete path `ploopyco/nano-2-trackball/rev2_003`.

## Stock CPI implementation

Ploopy's shared QMK code stores a CPI-array **index** in emulated EEPROM. On startup it reads the index and calls:

```c
pointing_device_set_cpi(dpi_array[keyboard_config.dpi_config]);
```

The checked source and official shipping `nano2_natural_dragscroll_toggle.uf2` contain:

```c
{ 600, 900, 1200, 1600, 2400 }
```

The compiled reset default is index `1`, or 900 CPI. The shared Ploopy readme still describes an older `{1200, 1600, 2400}` table and 1600 default; that text is stale. Ordinary UF2 flashing does not normally erase the stored index, so the current sensitivity of an individual device cannot be inferred from the compiled reset default alone.

## Why the override repeats the target five times

A one-entry array looks cleaner but is unsafe when EEPROM is preserved. The checked code validates an existing index with:

```c
if (keyboard_config.dpi_config > DPI_OPTION_SIZE) {
    eeconfig_init_kb();
}
```

The comparison should be `>=`. With a one-entry array, a normal stored index of `1` passes the check and then reads beyond the array.

This keymap instead uses:

```c
#define NANO2_TARGET_CPI <target>
#define PLOOPY_DPI_OPTIONS { NANO2_TARGET_CPI, NANO2_TARGET_CPI, NANO2_TARGET_CPI, NANO2_TARGET_CPI, NANO2_TARGET_CPI }
#define PLOOPY_DPI_DEFAULT 0
```

All five valid stock indices remain in bounds and resolve to the configured target. No shared QMK source or existing EEPROM setting needs to be modified. `scripts/build.sh` reads `NANO2_TARGET_CPI` directly when naming the UF2, so changing the CPI cannot leave a stale CPI label on a newly built file.

## Sensor range and axis quantization

The build script accepts the PAW3222 driver's 480–4020 CPI range. A target should still be selected and evaluated for its intended use rather than assumed to be useful merely because the sensor accepts it.

The driver quantizes the axes separately:

- X uses 30-CPI steps.
- Y uses 29-CPI steps.

For the v0.2.0 target of 600 CPI, those calculations yield 600 CPI on X and 609 CPI on Y. The 1.5% difference is inherent to the current QMK PAW3222 calculation, not the custom keymap.

## VIA and button behavior

`rules.mk` enables VIA, which compiles QMK raw-HID, dynamic-keymap, and VIA modules. The default keymap uses `MS_BTN1` (`0x00D1`).

The existing VIA mapping should normally persist across a UF2 flash. If it does not, the compiled fallback is still left click.

The Nano 2 hardware configuration defines momentary drag scroll. To match the named shipping `natural_dragscroll_toggle` UF2, the keymap overrides that default:

```c
#undef PLOOPY_DRAGSCROLL_MOMENTARY
#define PLOOPY_DRAGSCROLL_INVERT
```

This matters only if `Drag Scroll` is assigned to the physical button in VIA. With the supplied/default left-click mapping, the drag-scroll keycode is not invoked.

## Scope of changes

Only `keymap/custom_via/` is copied into the pinned QMK tree. No sensor driver, shared Ploopy code, hardware definition, bootloader code, USB VID/PID, or QMK core file is modified.
