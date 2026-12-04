# 构建与发布

[项目首页](../README.md) · [English](build.en.md)

## 在 Actions 中构建

选择 Build Gentoo Sheng (single boot) 或 Build Gentoo Sheng (dual boot)，点击 Run workflow，选择 main。前者使用 userdata，后者使用 linux。Build Gentoo Sheng image (reusable) 由这两个入口共同调用。

| 参数 | 默认 | 用途 |
| --- | --- | --- |
| username | sheng | 登录账号 |

当前提供 OpenRC + glibc 的 TTY 配置。默认密码为 `sheng`，进入系统后运行 `passwd` 修改。工作流提供 password 和 profile 选项。password 默认 sheng，可在表单中修改；表单密码会记录在运行元数据中。

完成后下载 `gentoo-sheng-<分区>-openrc-tty`，包内包含 `uboot-<分区>.img`、`rootfs-<分区>-openrc-tty.img` 和 `SHA256SUMS`。

## 构建方式

GitHub ARM64 runner 原生构建板级内核。Gentoo 根文件系统从固定 OpenRC stage3 展开，通过 Portage 优先使用兼容二进制包，未命中时源码构建。根镜像生成、检查和压缩上传均在 CI 执行。

内核与 ccache 共用按架构和源码配置哈希区分的 Actions 缓存。stage3、固件下载按内容哈希校验后复用；Portage 的 distfiles、binpkgs 和 ccache 在单双系统之间共享。用户态缓存每轮增量保存，失败任务也会尝试保存已完成的缓存。当前任务最长运行 350 分钟。

| 配置 | 文件 |
| --- | --- |
| 内核源码、配置和修订号 | [kernel-sources](../scripts/kernel-sources) |
| stage3、固件与校验值 | [image-sources](../scripts/image-sources) |
| 根文件系统构建 | [build-image](../scripts/build-image) |
| Actions 工作流 | [build.yml](../.github/workflows/build.yml) |

当前流程只上传镜像产物。Gentoo 设备包二进制仓库、发布签名及完整 Portage overlay 仍待接入。

主分支 push 和 PR 自动检查双系统镜像。单系统通过手动入口构建。两个入口共享相同的内核与编译缓存，按目标分区分别输出完整镜像包。

桌面构建入口已增加 tty、kde、gnome、niri、umbriel，手动构建默认选择 tty。新增桌面和设备适配正在 CI 验证。内屏启动参数与 Niri、Umbriel 默认请求 120 Hz，KDE/GNOME 启动后应用 120 Hz，实际显示模式仍需实机核对。

## 缓存范围

内核成品和编译 ccache 分开保存。内核构建成功后立即保存成品，后续根镜像失败仍能复用；内核编译失败时也尝试保存 ccache。只有成品缓存完整命中时才跳过内核构建，未命中时清除上轮不完整目录。

U-Boot 按架构、目标分区和固定上游版本单独缓存，命中后跳过 Nix 安装与构建。Portage 同时缓存 distfiles、binpkgs、下载到 binhost 的官方二进制包和 ccache。单双系统和不同桌面共享用户态缓存，具体包的兼容性仍由 Portage 核对。每次运行和重跑分别保存增量缓存。

GitHub 缓存有分支访问范围。分支可读取默认分支缓存，PR 可读取其 base 分支缓存。PR 产生的缓存通常只供同一个 PR 重跑使用，不能保证任意两个分支互读。
