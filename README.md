# Mali-G615-unlock.1.0

A lightweight, root-based Magisk / KernelSU / APatch module for the **(MediaTek Dimensity 8300-Ultra)** that removes the default `601 MHz` thermal ceiling on the **ARM Mali-G615 MC6** GPU while preserving stock `265 MHz` idle power-saving scaling.

---

## Features

- **Full 1.4 GHz Peak Clock:** Unlocks the Mali-G615 MC6 GPU from `601 MHz` (`OPP Index 47`) up to its full hardware maximum of `1400 MHz` (`OPP Index 0`).
- **Preserves Idle Battery Life:** Keeps minimum frequency scaling untouched at `265 MHz` (`OPP Index 64`) and retains MediaTek hardware shader core power-gating when idle.
- **Lightweight Thermal Watchdog:** Runs a minimal background loop (checking every `10s`) to prevent MediaTek's thermal daemon from silently re-clamping `cooling_device2` after screen-off or light warmups.
- **No-Reboot Live Toggle:** Toggling the module **OFF** or **ON** inside Magisk, KernelSU, or APatch takes effect within `5 seconds`—automatically restoring the stock `601 MHz` cap and thermal state without requiring a reboot.
- **Safe CPU & Memory Defaults:** Leaves CPU governors (`schedutil`), CPU thermal protections, and ZRAM swap completely untouched.

---

## Compatibility

- **Device:** Poco X6 Pro (`duchamp`) — MediaTek Dimensity 8300-Ultra
- **ROMs:** AOSP / LineageOS-based ROMs and HyperOS
- **Root Managers:** Magisk, KernelSU, KernelSU-next, APatch (universal module ZIP format)

---

## Installation

1. Download `Mali-G615-unlock`.
2. Open **Magisk**, **KernelSU**, **KernelSU-Next**, or **APatch** and go to the **Modules** tab.
3. Tap **Install from storage** and select `Mali-G615-unlock.zip`.
4. Reboot your device.

---

## Verification

Wait at least 15 seconds after booting, then run the following command in a root terminal (such as Termux) to verify the hardware GPU state:

```sh
su -c 'cat /proc/gpufreqv2/gpufreq_status | grep -E "REALOPP|PPM Ceiling|PPM Floor"'
```

Expected output when unlocked:
- `[PPM Ceiling] LimitIndex: 0, Limiter: 0` (`0` = `1400 MHz` unlocked)
- `[PPM Floor] LimitIndex: 64, Limiter: 0` (`64` = `265 MHz` idle floor)

---

## Thermal & Safety Notice

- Because this module overrides MediaTek's `601 MHz` GPU thermal clamp, the GPU will sustain higher clocks during extended 3D gaming sessions.
- Monitor battery temperatures during heavy loads (recommended to keep battery temperature under **43–45 °C**).
- If your device runs warm in hot ambient temperatures, toggle the module **OFF** in your root manager anytime (takes effect within 5 seconds without rebooting) or use an external phone cooler.

---

## License

Free to modify and distribute for personal and community use.

