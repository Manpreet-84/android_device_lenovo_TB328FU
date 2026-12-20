# TWRP device tree for Lenovo TB328FU

Unofficial development port for the Lenovo Tab M10 (3rd Gen) Wi-Fi
(TB328FU, Unisoc UMS512).

## Build inputs

Place the tree at `device/lenovo/TB328FU` in a TWRP Android 12.1 source
checkout. The retained recovery revision is
`5c3d206a5eeb3d446bcda8248a405a4b278bab5c` and the system/core revision is
`ac4f36c7eb076ea2c582061a21dfc49eaa71e623`. Apply the corresponding
patches from `patches/` in each project, and install
`retained-system-core-visible.h` as `system/core/init/tb328fu_visible.h`.
Supply the matching kernel and modules in `prebuilt/`. The checked-in
digest list identifies those inputs. The build target is
`lunch twrp_TB328FU-eng` followed by `m bootimage`. The Lenovo packaging
check used a separate final boot-image assembly step. This public tree
is a source snapshot and needs those locally supplied inputs to build.

## Hardware status

- A fresh build booted on slot A with working 1200 × 1920 display,
  touch, and recovery ADB.
- The preceding tested image backed up and restored boot A on microSD.
  Full SHA-256 readback matched before and after.
- Reboot → System on slot A returned to recovery. Returning to
  postmarketOS on slot B currently uses Reboot → Bootloader and a
  host-side slot switch.
- Android userdata decryption and official Team Win acceptance are
  unverified.
