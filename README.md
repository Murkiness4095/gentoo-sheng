# Gentoo Sheng

[English](README.en.md)

小米平板 6S Pro（sheng）的 Gentoo ARM64 移植。主线选择 OpenRC 和 glibc，Portage 优先使用兼容的官方二进制包，缺少兼容包时在 GitHub Actions 中源码构建。

当前处于首轮 TTY 镜像构建阶段，尚未完成实机启动验证。设备内核与固件沿用 Debian-sheng 的固定源版本，U-Boot 使用 nixos-sheng 的固定版本。完整桌面、设备服务 overlay 和设备包滚动发布仍在接入中。

## 构建

在 Actions 中选择 Build Gentoo Sheng。dual 使用 linux 分区，single 使用 userdata 分区。产物包含 U-Boot、Android sparse 根镜像和校验文件。所有内核和镜像构建都在 GitHub Actions 执行。

默认用户名和密码均为 sheng。登录后运行 passwd 改密。

## 更新

Gentoo 用户态通过 Portage 更新：

```sh
sudo emerge --sync
sudo emerge --ask --verbose --update --deep --newuse --getbinpkg @world
```

当前内核使用首轮镜像部署，尚未实现设备内核 ebuild 与更新钩子。上面的命令当前只覆盖 Portage 管理的软件。后续接入设备 overlay 后再验收整套滚动更新。
