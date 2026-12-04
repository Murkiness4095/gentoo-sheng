# Rolling updates

[Project home](../README.en.md) · [简体中文](updates.md)

## Portage updates

```sh
sudo emerge --sync
sudo emerge --ask --verbose --update --deep --newuse --getbinpkg @world
```

Portage selects compatible binary packages based on architecture, configuration and USE flags. If no compatible binary is available, compilation runs on the machine executing emerge. Image-build compilation runs in GitHub Actions; post-install emerge commands run on the tablet.

After changing USE flags, review dependency changes, configuration updates and Gentoo news. Read news with `eselect news read`.

## Device kernel and firmware

New images register `sys-kernel/linux-sheng` in `@world`. After syncing the overlay, regular updates install new releases of the board kernel, DTB, modules and firmware. Dracut builds the initramfs and the post-install hook updates the U-Boot entries once the boot files are ready.

Existing images already configure the Sheng overlay. Run the following once to migrate, then use the regular update commands above.

```sh
sudo emerge --sync
sudo /var/db/repos/sheng/scripts/install-binhost
sudo install -Dm644 /var/db/repos/sheng/config/package.license /etc/portage/package.license/sheng
sudo emerge --ask sys-kernel/linux-sheng::gentoo-sheng
```

The new kernel becomes the default. After booting it and checking device functionality, run `sudo /usr/libexec/sheng-install-kernel confirm`. Later updates keep the last confirmed kernel available as a fallback. The first migration retains the image's original kernel.

If startup fails, select the `(previous)` entry in U-Boot. Once booted, run `sudo /usr/libexec/sheng-install-kernel rollback` to make it the default, or use `retry` to try the candidate again. Kernel fallback switches the kernel, DTB, initramfs and modules. It continues using the current userspace and on-disk firmware.

If the post-install hook reports a deployment failure, resolve the error and rerun `sudo /usr/libexec/sheng-install-kernel`. Deployed copies under `/boot/sheng` and `/usr/lib/modules` are retained for manual cleanup. Keep the versions listed in extlinux and the running kernel when cleaning up.

## Fork builds

Forks can run Actions independently. Official images configure the Sheng ARM64 OpenRC binhost for signed board kernel packages. The firmware ebuild only extracts upstream files. Userspace still prefers compatible official Gentoo binaries. Existing installs can enable the binhost with the `install-binhost` command above after syncing. Portage can fall back to source when a compatible binary is unavailable.
