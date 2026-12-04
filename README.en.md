# gentoo-sheng

[简体中文](README.md) · English

Gentoo ARM64 glibc with OpenRC and U-Boot for the Xiaomi Pad 6S Pro (`sheng`). Portage prefers signed board kernels from the Sheng repository and compatible official Gentoo binaries, with source builds as a fallback. [Sheng ARM64 OpenRC package index](https://murkiness4095.github.io/gentoo-sheng/arm64-openrc/Packages)

Build layouts cover a Gentoo-only installation on `userdata` and Android / Gentoo dual boot on `linux`. The initial TTY build is under validation. No Gentoo image has passed device acceptance yet. Desktop integration and board services are still in development. Portage-managed kernel and firmware updates await testing on the tablet.

| Task | Documentation |
| --- | --- |
| Download, partitions and flashing | [Installation](docs/install.en.md) |
| OpenRC, binary packages and CI inputs | [Build and publish](docs/build.en.md) |
| Update userspace and check kernel update scope | [Rolling updates](docs/updates.en.md) |
| Touch, keyboard, audio and other device integration | [Sheng hardware](docs/hardware.en.md) |

[GitHub Actions build](https://github.com/Murkiness4095/gentoo-sheng/actions)

Kernel and firmware sources follow [debian-sheng](https://github.com/ianchb/debian-sheng), with U-Boot from [nixos-sheng](https://github.com/Murkiness4095/nixos-sheng). Device and boot integration also draws on [arch-sheng](https://github.com/Murkiness4095/arch-sheng), [Guix-sheng](https://github.com/Murkiness4095/Guix-sheng) and [void-sheng](https://github.com/Murkiness4095/void-sheng).
