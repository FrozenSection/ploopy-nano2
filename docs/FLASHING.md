# Flashing and rollback on macOS

The custom UF2 replaces the Nano 2 application firmware; it does not coexist with the stock UF2. The RP2040 ROM bootloader is separate and remains available for rollback.

## Before flashing

- Confirm that the device is a Ploopy Nano 2 using the `rev2_003` QMK target.
- Keep both the custom and stock UF2 files locally available.
- Verify that the trackball and button work before changing firmware.
- Do not start with a flash-nuke UF2. It is a recovery tool, not a routine installation step.

## Install the custom firmware

1. Unplug the Nano 2.
2. Hold its physical button while plugging it into the Mac.
3. Release the button when the RP2040 mass-storage volume appears. It is normally named `RPI-RP2`.
4. In `firmware/custom/`, identify the CPI- and version-matched UF2 printed by the build script. Confirm that its version matches `VERSION`, then copy it onto `RPI-RP2`.
5. The volume should disappear automatically and the Nano 2 should reboot.
6. Verify pointer movement and left click before changing anything in VIA.
7. If VIA needs the device definition, load `via/nano2.json`, authorize the device, and confirm `Mouse Btn1`.
8. Unplug and reconnect once more to confirm that behavior persists.

The VIA web application requires Chrome, Edge, Opera, or another WebHID-capable browser. Safari does not provide WebHID.

## Hardware bootloader fallback

If holding the button does not expose `RPI-RP2`:

1. Unplug the Nano 2.
2. Open it and identify the two boot vias documented by Ploopy.
3. Bridge only those two vias with metal tweezers or a paper clip.
4. Plug the Nano 2 in while maintaining the bridge.
5. Remove the bridge after `RPI-RP2` appears.

## Normal stock rollback

1. Enter `RPI-RP2` mode using the same button-hold procedure.
2. Copy `firmware/stock/nano2_natural_dragscroll_toggle_stock.uf2` onto the volume.
3. Let the Nano 2 reboot and test pointer movement and the button.

Ordinary rollback usually preserves the VIA mapping and stored CPI index. This custom firmware does not intentionally change that index, so rollback should restore the prior stock selection unless the index was changed separately.

## Full flash reset

Use Ploopy's documented flash-nuke procedure only if normal flashing does not recover the device. A flash nuke clears emulated EEPROM as well as firmware. After flashing the nuke, flash the stock UF2 again.

After a full reset, the checked stock binary initializes to 900 CPI and `Drag Scroll`; left click must be assigned again in VIA.
