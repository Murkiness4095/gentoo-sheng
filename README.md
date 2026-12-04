# gentoo-sheng

[English](README.en.md) · 简体中文

小米平板 6S Pro（`sheng`）的 Gentoo ARM64 glibc + OpenRC 移植。使用 Portage 管理软件，优先安装兼容的官方二进制包，按 USE flags 和版本需要回退到源码构建。

提供单系统 `userdata` 与 Android / Gentoo 双系统 `linux` 两种构建布局。当前正在验证首轮 TTY 镜像，尚无通过实机验收的 Gentoo 镜像。桌面、板级服务和设备内核的 Portage 更新集成仍在开发。

| 你要做什么 | 从这里开始 |
| --- | --- |
| 下载镜像、查看分区和刷机步骤 | [安装指南](docs/install.md) |
| 查看 OpenRC、二进制策略与 CI 参数 | [构建与发布](docs/build.md) |
| 更新系统、了解内核更新范围 | [滚动更新](docs/updates.md) |
| 查看触屏、键盘、声音等接入状态 | [Sheng 设备功能](docs/hardware.md) |

[GitHub Actions 构建](https://github.com/Murkiness4095/gentoo-sheng/actions/workflows/build.yml)

板级内核和固件参考 [debian-sheng](https://github.com/ianchb/debian-sheng)，U-Boot 复用 [nixos-sheng](https://github.com/Murkiness4095/nixos-sheng)。启动菜单与设备集成参考 [arch-sheng](https://github.com/Murkiness4095/arch-sheng)、[Guix-sheng](https://github.com/Murkiness4095/Guix-sheng) 和 [void-sheng](https://github.com/Murkiness4095/void-sheng)。
