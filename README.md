# Mali-G615-unlock
A lightweight Magisk / KernelSU / APatch module for **(Dimensity 8300-Ultra)** running **AOSP ROMs** that removes artificial ROM thermal caps and unlocks the full **1400 MHz** hardware GPU frequency.

## Features
- **Full 1400 MHz GPU Unlock:** Clears `THERMAL_AP` ceiling (`set 4 -1 -1`) in `/proc/gpufreqv2/limit_table` and sets Mali `devfreq` max clock to `1400 MHz`.
- **Clean GED Tuning:** Enables `ged_smart_boost` with `15 ms` governor polling.

## Compatibility
- **Device:** Poco X6 Pro (`duchamp` / MT6897)
- **ROM:** AOSP ROMs with `gpufreqv2` caps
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
Use at your own risk. Hardware safety limits (`SEGMENT` and `THERMAL_EB`) remain enabled, though sustained peak GPU loads will increase heat and battery drain during heavy gaming or benchmarks.
