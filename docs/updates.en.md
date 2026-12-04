# Rolling updates

[Project home](../README.en.md) · [简体中文](updates.md)

## Portage updates

```sh
sudo emerge --sync
sudo emerge --ask --verbose --update --deep --newuse --getbinpkg @world
```

The Sheng ARM64 OpenRC binhost is live and new images configure it automatically. It serves the signed `sys-kernel/linux-sheng` package. Gentoo's official binhosts continue to supply compatible userspace packages. Portage builds from source on the tablet when the requested version or USE flags have no compatible binary. [Live package index](https://murkiness4095.github.io/gentoo-sheng/arm64-openrc/Packages) · [Binhost configuration](../config/binrepos.conf)

After changing USE flags, review dependency changes, configuration updates and Gentoo news. Read news with `eselect news read`.

## Device kernel and firmware

New images register `sys-kernel/linux-sheng` in `@world`. After syncing the overlay, regular updates install new releases of the board kernel, DTB, modules and firmware. Dracut builds the initramfs and the post-install hook updates the U-Boot entries once the boot files are ready.

For an existing installation without the Sheng binhost, sync the overlay and run these commands once. The installer imports the project signing key into Portage and enables signature verification. The separate firmware ebuild downloads and extracts the upstream firmware without compiling it.

```sh
sudo emerge --sync
sudo /var/db/repos/sheng/scripts/install-binhost
sudo install -Dm644 /var/db/repos/sheng/config/package.license /etc/portage/package.license/sheng
sudo emerge --ask --getbinpkg sys-kernel/linux-sheng::gentoo-sheng
```

To check whether Portage can select a binary kernel without merging anything, run the following. With `--nodeps`, this checks the kernel package alone.

```sh
sudo emerge --pretend --verbose --getbinpkg --usepkgonly --nodeps sys-kernel/linux-sheng::gentoo-sheng
```

The new kernel becomes the default. After booting it and checking device functionality, run `sudo /usr/libexec/sheng-install-kernel confirm`. Later updates keep the last confirmed kernel available as a fallback. The first migration retains the image's original kernel.

If startup fails, select the `(previous)` entry in U-Boot. Once booted, run `sudo /usr/libexec/sheng-install-kernel rollback` to make it the default, or use `retry` to try the candidate again. Kernel fallback switches the kernel, DTB, initramfs and modules. It continues using the current userspace and on-disk firmware.

If the post-install hook reports a deployment failure, resolve the error and rerun `sudo /usr/libexec/sheng-install-kernel`. Deployed copies under `/boot/sheng` and `/usr/lib/modules` are retained for manual cleanup. Keep the versions listed in extlinux and the running kernel when cleaning up.
