# Gentoo Sheng

[简体中文](README.md)

Gentoo ARM64 for the Xiaomi Pad 6S Pro (sheng), using OpenRC and glibc. Portage prefers compatible official binary packages and builds missing packages from source in GitHub Actions.

This is the initial TTY image build. Device boot testing is pending. The kernel and firmware use pinned Debian-sheng sources, and U-Boot uses a pinned nixos-sheng revision. Desktop integration, the device overlay and rolling device package publication are still being implemented.

Run Build Gentoo Sheng in Actions. The dual layout uses linux, and single uses userdata. The bundle includes U-Boot, a sparse root image and checksums. All compilation and image builds run in GitHub Actions.

The initial account and password are both sheng. Change the password with passwd after login.

Update Portage-managed userspace with:

```sh
sudo emerge --sync
sudo emerge --ask --verbose --update --deep --newuse --getbinpkg @world
```

The initial image deploys its kernel directly. Kernel ebuilds and deployment hooks remain pending, so this command currently updates only Portage-managed packages.
