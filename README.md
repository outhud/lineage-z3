# LineageOS 24.0 for the Sony Xperia Z3

Unofficial LineageOS 24.0 (Android 17) for the **Xperia Z3** (D6603 / D6653, codename `z3`, board `leo`):
the 3.4 shinano kernel, SELinux enforcing, signed builds with updates through the LineageOS Updater.

Tested on D6603. Feedback from D6653 owners is welcome.

[Download the 20 December 2026 build](https://github.com/outhud/lineage-z3/releases/tag/lineage-24.0-20261220-UNOFFICIAL-z3) · [Kernel source for this build](https://github.com/outhud/android_kernel_sony_msm8974/tree/lineage-24.0-20261220-UNOFFICIAL-z3)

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

## Clean install

**This erases your data.** Back up first. Follow these steps if you are coming from stock, LineageOS 18.1 or another ROM. These files are for the Xperia Z3 D6603 and D6653 only. Do not use them on the Z3 Compact or Z3 Dual.

- Start with Sony firmware **23.5.A.1.291** already installed before leaving stock. The ROM relies on the modem and bootloader from that firmware.
- You need an unlocked bootloader. Unlocking wipes the phone and can permanently remove Sony DRM keys. Read [Sony’s bootloader guidance](https://opendevices.sony.net/aosp-on-xperia-open-devices/get-started/unlock-bootloader) before unlocking.
- Install Android platform-tools on your computer. Charge the phone before starting.

1. From the [20 December release](https://github.com/outhud/lineage-z3/releases/tag/lineage-24.0-20261220-UNOFFICIAL-z3), download the ZIP, both IMG files and the three matching `.sha256` files. Verify each checksum. Open a terminal in the download folder.
2. With the phone off, hold **Volume Up** while connecting USB to enter fastboot. Check that `fastboot devices` shows your Z3. Run each command separately and stop if a flash fails.

```
fastboot flash boot lineage-24.0-20261220-UNOFFICIAL-z3-boot.img
fastboot flash FOTAKernel lineage-24.0-20261220-UNOFFICIAL-z3-recovery.img
fastboot reboot
```

3. Immediately unplug USB. At the first vibration, **hold Volume Up** until recovery appears. To try again from power off, leave USB unplugged, press Power and hold Volume Up at the vibration.
4. In recovery choose **Factory reset → Format data / factory reset**. When it finishes, return to the main menu. Reconnect USB, choose **Apply update → Apply from ADB**, then run this on the computer.

```
adb sideload lineage-24.0-20261220-UNOFFICIAL-z3.zip
```

5. Check that recovery reports success. Choose **Reboot system now**. The first boot takes a few minutes.

## Updates

For future updates, open **Settings → System → Updater**. You can also sideload a newer ZIP from this series using **Apply update → Apply from ADB**. Back up first and skip the factory reset when updating within this series.

## Reporting bugs
Please report issues with this unofficial build in the XDA thread or open a [GitHub issue](../../issues).
Include your model, build date, steps to reproduce and the relevant log excerpt. Remove personal information before sharing logs. Keep full bug reports private.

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
