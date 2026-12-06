# Nexura Performance

Magisk module source for Redmi Note 9 Pro (joyeuse/miatoll) running Evolution X.

## Scope
This project is intentionally conservative. It collects diagnostics for memory, swap/ZRAM, battery and thermal state while leaving Android's own LMKD, ART, thermal HAL and kernel scheduler in control.

It does **not**:
- kill or freeze applications;
- force CPU/GPU frequencies or change governors;
- alter thermal limits, SELinux, verified boot or bootloader state;
- conceal root or bypass app/device-integrity checks;
- guarantee compatibility with banking or government apps on rooted devices.

## Install
Install the ZIP produced by the GitHub Actions workflow from the Magisk app. Keep the previous known-good module ZIP for rollback. Disable older Nexura Performance versions before enabling a newer one; do not delete the previous version until the new one has been verified.

## Log
`/data/adb/nexura_performance/nexura.log`

## Safety
The service is diagnostic-only and does not change system tuning parameters.
