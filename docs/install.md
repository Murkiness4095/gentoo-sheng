# 安装指南

[项目首页](../README.md) · [English](install.en.md)

当前 Gentoo 镜像尚未通过实机启动验收。下列步骤用于开发测试，刷入会覆盖所选分区，先备份数据和原启动镜像。

## 选择镜像

| 布局 | 根分区 | 启动 |
| --- | --- | --- |
| single | userdata | Gentoo 单系统，覆盖 Android 用户数据 |
| dual | linux | Android 保留 A 槽，Gentoo 使用 B 槽 |

从成功的 Actions 下载完整镜像包并解压，运行 `sha256sum -c SHA256SUMS`。布局和分区必须一致。

## 单系统

需要已解锁 bootloader，并确认允许清除 userdata。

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

## Android / Gentoo 双系统

先确认 Android 从 A 槽启动，且已有可以覆盖的独立 linux 分区。分区准备参考 [同设备双系统指南](https://github.com/Murkiness4095/nixos-sheng/blob/main/docs/dual-boot.md)。以下命令覆盖 B 槽启动链与 linux 分区。

```sh
fastboot getvar partition-size:linux
fastboot flash boot_b uboot-linux.img
fastboot erase dtbo_b
fastboot erase linux
fastboot flash linux rootfs-linux-openrc-tty.img
fastboot set_active b
fastboot reboot
```

返回 Android 时进入 fastboot，运行 `fastboot set_active a` 再重启。

## 首次启动

默认账号密码均为 sheng。登录后运行 passwd 改密。检查 `uname -r`、`findmnt /` 和 `df -h /`，核对根分区与自动扩容结果。使用 `nmtui` 配置网络，需要提权时运行 `sudo nmtui`。

扩容由 OpenRC local 服务在启动时执行，成功后写入 `/var/lib/gentoo-sheng/root-grown`。TTY 显示、触摸键盘输入和网络均需实机验证。当前镜像尚未集成 USB 维护串口，测试前应保留可用的恢复环境。
