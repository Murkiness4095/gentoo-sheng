# Sheng 设备功能

[项目首页](../README.md) · [English](hardware.en.md)

以 Debian-sheng 的板级功能为适配参考。下表按当前仓库代码记录接入状态，Gentoo 实机验收尚未开始。

| 功能 | 当前实现 | 验收或后续工作 |
| --- | --- | --- |
| 启动链 | 固定 U-Boot、内核、DTB 和 dracut initramfs | 启动 TTY 与根分区挂载待测 |
| 内屏 | 启动参数请求 3048×2032、120 Hz | 核对实际模式 |
| 固件 | 安装固定版本 Sheng 固件，早期固件加入 initramfs | 核对驱动加载日志 |
| 自动扩容 | OpenRC local 启动服务 | 比对分区和文件系统容量 |
| 网络 | NetworkManager 与动态 DNS 配置 | Wi-Fi 驱动、认证与重连待测 |
| 声音 | 已安装 Debian 板级 ALSA UCM，桌面音频服务待接入 | 扬声器、麦克风和耳机 |
| 触屏和笔 | THP 用户态服务尚待接入 | 多点、笔压、120 Hz 和配对 |
| 原装键盘 | MCU 固件、QTEE 与 devauth OpenRC 服务已接入，待构建和实测 | 输入、认证与背光 |
| 自动旋转 | SSC、FastRPC、IIO 用户态服务尚待接入 | 四方向与触摸坐标 |
| 快充 | MiPPS 用户态认证、udev 触发和 OpenRC 服务已接入，待实测 | 充电协商与桌面通知 |
| 指纹 | fprintd 与 FPC 后端尚待接入 | 录入和验证 |
| 桌面 | 当前仅 TTY | 桌面包、登录器、中文与输入法 |
| USB 维护 | Niri 和 Umbriel 提供 USB 网卡与密钥 SSH | 正常启动后通过 USB 连接电脑 |

报告问题时附上 Actions 链接、布局、内核版本和日志。其他发行版上的验收结果可用于比较，Gentoo 的具体服务仍需单独验证。
