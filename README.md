# LineageOS 24.0 for the Sony Xperia Z3

Unofficial LineageOS 24.0 (Android 17) for the **Xperia Z3** (D6603 / D6653, codename `z3`, board `leo`):
the 3.4 shinano kernel, SELinux enforcing, signed builds with updates through the LineageOS Updater.

Downloads are on the [Releases](../../releases) page: the flashable zip, `boot.img` and `recovery.img`, each
with a `.sha256` file.

## Status
**Works**
- Display, touch, double-tap to wake, brightness and auto-brightness, all 17 sensors
- Wi-Fi 2.4 and 5 GHz, hotspot (tethering over mobile data), Bluetooth incl. A2DP (LDAC) and HFP
- Calls, SMS, LTE data
- Cameras: rear and front stills, 1080p video, flash and torch, camera key
- Hardware video decoding and encoding (H.264, VP8, MPEG-4), Widevine L3
- Charging, clock kept across reboots
- Lineage recovery, install by adb sideload

**Known issues**
- No storage encryption: Android 13+ removed full-disk encryption, and file-based encryption needs kernel
  features the 3.4 kernel does not have.
- No per-app data usage or per-app network restrictions (they need eBPF, which 3.4 lacks).
- No VoLTE or Wi-Fi calling: calls use 2G/3G.
- Keystore and gatekeeper are software implementations (no hardware-backed keys).
- No Vulkan (the Adreno 330 has no Vulkan driver). HEVC and VP9 are decoded in software.
- `adb install` needs `--no-streaming`.
- Reboot after changing the SIM card.

**Not yet tested** (the test unit has a broken LED, headphone jack and NFC antenna): the notification LED by eye,
the 3.5 mm headset, FM radio, NFC, a GPS fix outdoors.

## Install
Before you start:
- The phone must have been updated to Sony's **last firmware, 23.5.A.1.291**, before leaving stock: the modem and
  bootloader firmware come from it.
- You need an **unlocked bootloader**. Unlocking erases the DRM keys in the TA partition for good: back up TA first
  if you may ever want them.
- These steps erase all data on the phone.

1. Download the zip, `boot.img` and `recovery.img` from the same release, and check their SHA-256 sums.
2. Turn the phone off, hold **Volume Up** and connect USB (blue LED: fastboot mode). Then:
   ```
   fastboot flash boot boot.img
   fastboot flash FOTAKernel recovery.img
   fastboot reboot
   ```
3. Right after `fastboot reboot`, **unplug the USB cable**. When the phone vibrates at the Sony logo, press and
   **hold Volume Up** until the recovery menu appears. (With USB connected, Volume Up at start-up can open fastboot
   mode instead.) Later, from a switched-off phone: press power, then hold Volume Up the same way.
4. In recovery: *Factory reset → Format data / factory reset*, then *Apply update → Apply from ADB*, and on the PC:
   `adb sideload lineage-24.0-YYYYMMDD-UNOFFICIAL-z3.zip`
5. *Reboot system now*. The first boot takes a few minutes.

Updates: *Settings → System → Updater*, or `adb sideload` a newer zip from recovery (data is kept).

## Reporting bugs
This is not an official LineageOS build: please don't report its bugs to LineageOS. Open an
[issue](../../issues) or post in the XDA thread, with the build date, what you did, and logs
(`adb logcat -b all -d > logcat.txt`, `adb bugreport`).

## Sources
| What | Where |
|---|---|
| Device tree | [outhud/android_device_sony_z3](https://github.com/outhud/android_device_sony_z3) |
| Kernel (GPL-2.0) | [outhud/android_kernel_sony_msm8974](https://github.com/outhud/android_kernel_sony_msm8974) |
| shinano and msm8974 common trees, platform patches | [outhud/android_device_sony_shinano-common](https://github.com/outhud/android_device_sony_shinano-common), [outhud/android_device_sony_msm8974-common](https://github.com/outhud/android_device_sony_msm8974-common) |
| Sony blobs | [marcogiannetta-pi/android_vendor_sony_shinano-common](https://github.com/marcogiannetta-pi/android_vendor_sony_shinano-common) |
| Local manifest | [local_manifests/z3.xml](local_manifests/z3.xml) |

Each release tags the same name in every fork. To build it yourself, see [BUILDING.md](BUILDING.md).

## Credits
- **marcogiannetta-pi**: the LineageOS 24.0 shinano and msm8974 trees, kernel and the Z3 Compact bring-up this
  port is built on
- The **LineageOS** team, and the LineageOS 18.1 Z3 and shinano maintainers whose device tree this continues
- **LineageOS-UL** for the legacy CAF msm8974 HALs and SELinux policy

## License
The files in this repository are under the Apache License 2.0 (see `LICENSE`). The kernel is GPL-2.0; the other
repositories keep their own licenses.
