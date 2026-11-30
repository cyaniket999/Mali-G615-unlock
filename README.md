# Dimensity 8300 GPU & CPU Unlocker

A lightweight Magisk / KernelSU / APatch module for **(Dimensity 8300-Ultra)** running **CUSTOMS AOSP ROMS** that removes artificial ROM thermal caps and unlocks full hardware CPU & GPU frequencies.

## Why This Exists
On AOSP/LineageOS builds without Xiaomi's proprietary Joyose/Game Turbo services, the vendor thermal daemon locks MediaTek's `THERMAL_AP` limiter to `OPP 13` (~1100 MHz) and caps `devfreq` at `601 MHz`. This module bypasses those user-space limits at the `gpufreqv2` PPM level while leaving MediaTek's native hardware thermal protection (`THERMAL_EB`) intact.

## Features
- **Full 1400 MHz GPU Unlock:** Clears `THERMAL_AP` ceiling (`set 4 -1 -1`) in `/proc/gpufreqv2/limit_table` and sets Mali `devfreq` max clock to `1400 MHz`.
- **CPU Frequency Unlock:** Uncaps all CPU clusters to hardware `cpuinfo_max_freq` with faster `schedutil` ramp-up (`500 us`).
- **Clean GED Tuning:** Enables `ged_smart_boost` without conflicting PowerHAL flags.
- **Zero Bloat:** ~25-line shell script with one-time boot setup and a lightweight 5s guard loop.

## Compatibility
- **Device:** Poco X6 Pro (`duchamp` / MT6897)
- **ROM:** LineageOS 23.x (and other AOSP ROMs with `gpufreqv2` caps)
- **Root:** KernelSU / APatch / Magisk

## Installation
1. Download the latest release `.zip` from **Releases**.
2. Flash it in **KernelSU**, **APatch**, or **Magisk**.
3. Reboot your device.

## Verify It Works
Run in Termux or ADB shell:
```bash
su -c "grep 'PPM Ceiling' /proc/gpufreqv2/gpufreq_status"
```
Expected output:
```text
[PPM Ceiling]    LimitIndex:  0, Limiter:  0, Priority:  9
```
## Disclaimer
Use at your own risk. Hardware safety limits (`SEGMENT` and `THERMAL_EB`) remain enabled, though sustained peak loads will increase heat and battery drain.
