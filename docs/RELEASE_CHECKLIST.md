# Hardware release checklist

Complete these checks before promoting the project from `v0.x` to `v1.0.0`.

## Device and recovery

- [ ] Confirm the device is a Ploopy Nano 2 appropriate for the `rev2_003` QMK target.
- [ ] Confirm the stock firmware currently provides pointer movement.
- [ ] Confirm the stock UF2 is available on another local drive or computer.
- [ ] Confirm holding the physical button during plug-in exposes `RPI-RP2`.

## Custom firmware

- [ ] Verify `firmware/SHA256SUMS.txt` before flashing.
- [ ] Flash the version-matched custom UF2.
- [ ] Confirm the Nano 2 enumerates normally after automatic reboot.
- [ ] Confirm smooth X and Y pointer movement without stalls or inversion.
- [ ] Confirm the physical button produces a normal left click.
- [ ] Confirm the configured CPI provides controlled whole-slide-image panning with the existing preferred Windows mouse settings.
- [ ] Confirm the traditional mouse still behaves as expected because no global Windows setting was changed.

## VIA and persistence

- [ ] Load `via/nano2.json` and authorize the Nano 2.
- [ ] Confirm the single button displays `Mouse Btn1`.
- [ ] Change the button temporarily, confirm the change, then restore `Mouse Btn1`.
- [ ] Power-cycle the Nano 2 and confirm left click persists.

## Rollback

- [ ] Re-enter `RPI-RP2` using the button-hold method.
- [ ] Flash the tracked stock rollback UF2.
- [ ] Confirm stock pointer movement and the expected persistent button mapping.
- [ ] Reflash the custom UF2 and repeat the basic movement/click check.

## Release

- [ ] Record results and any anomalies in `CHANGELOG.md`.
- [ ] Set `VERSION` to `1.0.0` if no firmware changes are required, or create another `0.x` build if they are.
- [ ] Rebuild, run `./scripts/verify.sh`, commit, and tag the verified release.
