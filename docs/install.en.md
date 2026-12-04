# Installation

[Project home](../README.en.md) · [简体中文](install.md)

Gentoo device boot acceptance is pending. These instructions are for development testing. Flashing overwrites the selected partitions. Back up data and original boot images first.

| Layout | Root partition | Boot arrangement |
| --- | --- | --- |
| single | userdata | Gentoo-only; replaces Android user data |
| dual | linux | Android in slot A, Gentoo in slot B |

Extract the complete artifact from a successful run and verify it with `sha256sum -c SHA256SUMS`. Match the artifact layout to the target partition.

## Single boot

Unlock the bootloader and confirm that userdata can be erased.

```sh
fastboot flash boot_a uboot-userdata.img
fastboot erase dtbo_a
fastboot flash boot_b uboot-userdata.img
fastboot erase dtbo_b
fastboot erase userdata
fastboot flash userdata rootfs-userdata-openrc-tty.img
fastboot set_active a
fastboot reboot
```

## Android / Gentoo dual boot

Confirm Android boots from slot A and a dedicated linux partition is available for replacement. See the [same-device partition guide](https://github.com/Murkiness4095/nixos-sheng/blob/main/docs/dual-boot.en.md). These commands replace slot B's boot chain and the linux filesystem.

```sh
fastboot getvar partition-size:linux
fastboot flash boot_b uboot-linux.img
fastboot erase dtbo_b
fastboot erase linux
fastboot flash linux rootfs-linux-openrc-tty.img
fastboot set_active b
fastboot reboot
```

To return to Android, enter fastboot, run `fastboot set_active a` and reboot.

## First boot

The default account and password are sheng. Change the password with passwd. Check `uname -r`, `findmnt /` and `df -h /` for the running kernel, root partition and filesystem expansion. Configure networking with `nmtui`, using `sudo nmtui` when elevated privileges are needed.

OpenRC's local service runs root expansion at startup and records success in `/var/lib/gentoo-sheng/root-grown`. TTY display, keyboard input and networking need device testing. USB maintenance serial is pending, so retain a working recovery environment for tests.

## Reboot to Fastboot or Recovery

New images support targeted reboots from Gentoo. The system shuts services down normally before the running kernel requests the selected mode.

```sh
sudo reboot bootloader
sudo reboot recovery
```

`bootloader` requests the device's Fastboot mode. `recovery` asks the firmware to boot Recovery, which depends on the active slot and whether Recovery is available in that layout. The wrapper checks the Sheng device tree and reboot driver first and reports missing support. Both destinations still need verification on the tablet.

To enable targeted reboot on an existing image, sync the overlay, install the helper package and enable the SysVinit hook.

```sh
sudo emerge --sync
sudo emerge --ask sys-apps/sheng-reboot::gentoo-sheng
sudo /usr/sbin/sheng-enable-reboot
```
