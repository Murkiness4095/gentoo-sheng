# 滚动更新

[项目首页](../README.md) · [English](updates.en.md)

## Portage 软件更新

```sh
sudo emerge --sync
sudo emerge --ask --verbose --update --deep --newuse --getbinpkg @world
```

Portage 根据系统配置、架构和 USE flags 选择可用的二进制包。无法使用二进制包时，会在执行更新的机器上源码编译。镜像构建中的编译运行于 GitHub Actions，刷入后的 emerge 则运行于平板。

修改 USE flags 后，检查 emerge 提示的依赖变动、配置文件更新和新闻。可用 `eselect news read` 查看 Gentoo 新闻。

## 设备内核和固件

首轮镜像直接部署板级内核与固件，它们尚未由可更新的设备 ebuild 管理。当前 emerge @world 不会自动更新这些文件。

设备 overlay、内核安装钩子、候选确认和旧内核回退仍待实现。当前 U-Boot 菜单包含一个 Gentoo 内核入口与 fastboot 入口。后续将参考 Arch 与 Void 的候选和 fallback 流程，完成后再发布迁移说明。

## Fork 构建

fork 后可自行运行 Actions。当前流程没有预配本项目专属设备二进制源。Portage 更新使用 Gentoo 配置的软件源；设备内核更新能力取决于后续 overlay 集成。
