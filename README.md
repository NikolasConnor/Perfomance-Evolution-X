# Nexura Performance 1.5

Magisk module for Redmi Note 9 Pro (joyeuse/miatoll) on Evolution X.

## What changes are perceptible?
- Applies a reversible 0.5x Android UI animation profile after boot. This makes transitions and interface animations finish sooner; it does not increase raw CPU/GPU performance or game FPS.
- Saves the three original animation-scale values in `/data/adb/nexura_performance/animation-scales.backup`.
- Restores the saved values when the module is uninstalled.
- Records memory, swap/ZRAM and battery diagnostics every 15 minutes.

## What it deliberately does not do
- No CPU/GPU overclocking, forced governors or thermal-limit changes.
- No killing/freezing apps and no changes to Android LMKD or ART.
- No SELinux, verified-boot, bootloader, root-concealment or integrity-check modifications.
- No guarantee of banking/government-app compatibility on rooted devices.

## Install / rollback
Install the ZIP artifact from GitHub Actions through Magisk. Disable older Nexura Performance versions before enabling 1.5. Keep the old ZIP for rollback. To revert the UI profile without uninstalling, set the three animation scales back to their saved values in Developer options or uninstall 1.5 so its uninstall script restores them.

## Log
`/data/adb/nexura_performance/nexura.log`

The module is intentionally conservative: the Android kernel scheduler, LMKD, ART and thermal framework remain in control.
