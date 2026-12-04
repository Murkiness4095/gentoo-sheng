# 滚动更新

[项目首页](../README.md) · [English](updates.en.md)

## Portage 软件更新

```sh
sudo emerge --sync
sudo emerge --ask --verbose --update --deep --newuse --getbinpkg @world
```

Sheng ARM64 OpenRC 二进制源已上线，新镜像会自动配置。该源提供签名的 `sys-kernel/linux-sheng` 内核包，用户空间继续优先使用兼容的 Gentoo 官方二进制包。找不到匹配版本或 USE flags 的二进制包时，Portage 会在平板上从源码构建。[线上软件包索引](https://murkiness4095.github.io/gentoo-sheng/arm64-openrc/Packages) · [二进制源配置](../config/binrepos.conf)

修改 USE flags 后，检查 emerge 提示的依赖变动、配置文件更新和新闻。可用 `eselect news read` 查看 Gentoo 新闻。

## 设备内核和固件

新镜像将 `sys-kernel/linux-sheng` 加入 `@world`。同步 overlay 后，常规更新会安装新发布的板级内核、DTB、模块和固件，并用 Dracut 生成 initramfs。完整启动文件就绪后，安装钩子更新 U-Boot 从根分区读取的启动配置。

旧镜像已配置 Sheng overlay。如果尚未启用项目二进制源，同步后执行以下命令。安装脚本会向 Portage 导入项目公钥并启用验签。独立的固件包只下载并解包上游固件，无需编译。

```sh
sudo emerge --sync
sudo /var/db/repos/sheng/scripts/install-binhost
sudo install -Dm644 /var/db/repos/sheng/config/package.license /etc/portage/package.license/sheng
sudo emerge --ask --getbinpkg sys-kernel/linux-sheng::gentoo-sheng
```

可以用下面的命令预览 Portage 能否选择二进制内核。加上 `--nodeps` 后，只检查内核包本身。

```sh
sudo emerge --pretend --verbose --getbinpkg --usepkgonly --nodeps sys-kernel/linux-sheng::gentoo-sheng
```

新内核成为默认启动项。启动后确认设备功能正常，再运行 `sudo /usr/libexec/sheng-install-kernel confirm`。后续升级会保留最近确认的内核作为回退项。首次迁移会保留旧镜像自带的内核。

启动异常时，从 U-Boot 菜单选择带 `(previous)` 的条目。进入系统后，运行 `sudo /usr/libexec/sheng-install-kernel rollback` 将旧内核设为默认，或用 `retry` 恢复尝试候选内核。回退切换内核及其 DTB、initramfs 和模块。系统继续使用当前的用户空间和磁盘固件。

如果 Portage 提示启动部署失败，可在解决报错后运行 `sudo /usr/libexec/sheng-install-kernel` 重试。部署副本由启动流程保留在 `/boot/sheng` 和 `/usr/lib/modules`，旧版本目前需要手动清理。清理时保留 extlinux 列出的版本和正在运行的内核。
