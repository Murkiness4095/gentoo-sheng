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

新镜像将 `sys-kernel/linux-sheng` 加入 `@world`。同步 overlay 后，常规更新会安装新发布的板级内核、DTB、模块和固件，并用 Dracut 生成 initramfs。完整启动文件就绪后，安装钩子更新 U-Boot 从根分区读取的启动配置。

旧镜像已配置 Sheng overlay。首次迁移运行以下命令，之后使用上面的常规更新流程。

```sh
sudo emerge --sync
sudo /var/db/repos/sheng/scripts/install-binhost
sudo install -Dm644 /var/db/repos/sheng/config/package.license /etc/portage/package.license/sheng
sudo emerge --ask sys-kernel/linux-sheng::gentoo-sheng
```

新内核成为默认启动项。启动后确认设备功能正常，再运行 `sudo /usr/libexec/sheng-install-kernel confirm`。后续升级会保留最近确认的内核作为回退项。首次迁移会保留旧镜像自带的内核。

启动异常时，从 U-Boot 菜单选择带 `(previous)` 的条目。进入系统后，运行 `sudo /usr/libexec/sheng-install-kernel rollback` 将旧内核设为默认，或用 `retry` 恢复尝试候选内核。回退切换内核及其 DTB、initramfs 和模块。系统继续使用当前的用户空间和磁盘固件。

如果 Portage 提示启动部署失败，可在解决报错后运行 `sudo /usr/libexec/sheng-install-kernel` 重试。部署副本由启动流程保留在 `/boot/sheng` 和 `/usr/lib/modules`，旧版本目前需要手动清理。清理时保留 extlinux 列出的版本和正在运行的内核。

## Fork 构建

Fork 可以自行运行 Actions。官方镜像配有 Sheng ARM64 OpenRC 二进制源。它发布签名的板级内核，固件包只解包上游文件。用户空间仍优先使用兼容的 Gentoo 官方二进制包。已有安装在同步 overlay 后运行上面的 `install-binhost` 即可启用；缺少兼容二进制时，Portage 可以回退到源码构建。
