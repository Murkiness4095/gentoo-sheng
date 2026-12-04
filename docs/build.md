# 构建与发布

[项目首页](../README.md) · [English](build.en.md)

## 在 Actions 中构建

选择 Build Gentoo Sheng (single boot) 或 Build Gentoo Sheng (dual boot)，点击 Run workflow，选择 main。前者使用 userdata，后者使用 linux。Build Gentoo Sheng image (reusable) 由这两个入口共同调用。

| 参数 | 默认 | 用途 |
| --- | --- | --- |
| username | sheng | 登录账号 |

当前提供 OpenRC + glibc 的 TTY 配置。默认密码为 `sheng`，进入系统后运行 `passwd` 修改。工作流提供 password 和 profile 选项。password 默认 sheng，可在表单中修改；表单密码会记录在运行元数据中。

完成后下载 `gentoo-sheng-<分区>-openrc-tty`，包内包含 `uboot-<分区>.img`、`rootfs-<分区>-openrc-tty.img` 和 `SHA256SUMS`。

推送到 main 或打开 PR 时，会自动检查所有配置的依赖。此检查与 TTY 镜像和设备包发布独立运行。手动运行双系统工作流时，可启用 **Check dependencies for all profiles without building images**。它在同一 ARM64 stage3 和 Portage 快照中检查 TTY、KDE、GNOME、Niri、Umbriel，汇总依赖失败后退出。完整镜像也会在编译前检查所选桌面的依赖。

想验证实际编译时，可启用 **Build all registered desktops independently**。它在双系统布局并行构建已注册的桌面，一个失败后其余任务继续运行。只检查依赖和完整矩阵同时启用时，优先执行依赖检查。

新增桌面时，在 `profiles/<名称>/profile.sh` 声明 `desktop_packages`，如有需要自定义 `setup_desktop` 并添加该目录下的 `package.use`。CI 自动发现这些配置。手动构建时从 profile 下拉框选常用桌面。要让新增桌面也出现在手动下拉框中，可以运行 `scripts/desktop-profiles --sync-workflows` 更新选项。

## 构建方式

GitHub ARM64 runner 原生构建板级内核。Gentoo 根文件系统从固定 OpenRC stage3 展开，通过 Portage 优先使用兼容二进制包，未命中时源码构建。根镜像生成、检查和压缩上传均在 CI 执行。


| 配置 | 文件 |
| --- | --- |
| 内核源码、配置和修订号 | [linux-sheng ebuild](../sys-kernel/linux-sheng) |
| stage3 与校验值 | [image-sources](../scripts/image-sources) |
| 根文件系统构建 | [build-image](../scripts/build-image) |
| Actions 工作流 | [build.yml](../.github/workflows/build.yml) |

[双系统主分支工作流](../.github/workflows/build-dual.yml) 先构建并签名 ARM64 内核二进制包。TTY 镜像从 CI 临时二进制源安装同一个包。镜像构建成功后，工作流将软件包和索引发布到 GitHub Pages，并核对线上索引与 CI 产物一致。[线上 Sheng ARM64 OpenRC 索引](https://murkiness4095.github.io/gentoo-sheng/arm64-openrc/Packages)

项目二进制源目前提供板级内核、DTB 和模块。固件由独立 ebuild 从上游下载。已有镜像启用签名二进制源的命令见[滚动更新](updates.md)。

主分支 push 和 PR 自动检查双系统镜像。单系统通过手动入口构建。两个入口共享相同的内核与编译缓存，按目标分区分别输出完整镜像包。

桌面构建入口已增加 tty、kde、gnome、niri、umbriel，手动构建默认选择 tty。新增桌面和设备适配正在 CI 验证。内屏启动参数与 Niri、Umbriel 默认请求 120 Hz，KDE/GNOME 启动后应用 120 Hz，实际显示模式仍需实机核对。

## 缓存范围


板级内核由 Portage 在 ARM64 runner 上构建，内核源码、配置和固件由 overlay Manifest 校验。

U-Boot 按架构、目标分区和固定上游版本单独缓存，命中后跳过 Nix 安装与构建。Portage 同时缓存 distfiles、binpkgs、下载到 binhost 的官方二进制包和 ccache。单双系统和不同桌面共享用户态缓存，具体包的兼容性仍由 Portage 核对。每次运行和重跑分别保存增量缓存。

GitHub 缓存有分支访问范围。分支可读取默认分支缓存，PR 可读取其 base 分支缓存。PR 产生的缓存通常只供同一个 PR 重跑使用，不能保证任意两个分支互读。
