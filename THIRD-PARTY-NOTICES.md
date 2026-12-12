# 第三方组件许可声明

Third-Party Notices for AI_16606

本程序在编译期与运行期使用了下列第三方组件。各组件的版权归其各自作者所有，
本声明不改变、也不替代其原有许可条款。

---

## 一、内嵌二进制组件

### FFmpeg — GPL v3

| 项目 | 内容 |
|---|---|
| 组件 | FFmpeg |
| 版本 | `9.1-essentials_build-www.gyan.dev` |
| 构建参数 | `--enable-gpl --enable-version3 --enable-static`（libavcodec 63.24.100） |
| 版权 | Copyright (c) 2000-2026 the FFmpeg developers |
| 许可 | **GNU General Public License v3.0 or later（GPL-3.0-or-later）** |
| 项目主页 | https://ffmpeg.org/ |
| 完整源码 | 本仓库 Release 附带的 `ffmpeg-9.1-source.tar.xz`；或 https://ffmpeg.org/releases/ffmpeg-9.1.tar.xz |

本程序以 cabinet 压缩形式内嵌 ffmpeg 可执行文件（见 `源码/resources/ffmpeg.cab`，
解压后为 `ffmpeg.exe`），首次运行时释放到 `%LOCALAPPDATA%\ProStream\bin`。

由于该构建启用了 `--enable-gpl`，此 ffmpeg 二进制整体受 **GPL-3.0-or-later** 约束。
按 GPL-3.0 第 6 条，分发本程序二进制时已同时提供其对应源码（即上述 ffmpeg 9.1 源码包）。

GPL-3.0 完整文本见本仓库 [LICENSE](LICENSE)；FFmpeg 源码包内亦附有 `COPYING.GPLv3`
（即 GPL 第 3 版全文，内容与 LICENSE 一致），以及 `COPYING.GPLv2`、`COPYING.LGPLv3` 等。

### 该 ffmpeg 构建内含的 GPL 组件

以下库被静态编译进上表中的 ffmpeg 二进制，其源码不在 FFmpeg 源码包内，
需从各自项目获取：

| 组件 | 用途 | 许可 | 源码 |
|---|---|---|---|
| libx264 | H.264 视频编码 | GPL-2.0-or-later | https://code.videolan.org/videolan/x264 |
| libx265 | H.265 / HEVC 编码 | GPL-2.0 | https://bitbucket.org/multicoreware/x265_git |
| libxvid | MPEG-4 ASP 编码 | GPL-2.0-or-later | https://labs.xvid.com/ |
| libvidstab | 视频稳定 | GPL-2.0-or-later | https://github.com/georgmartius/vid.stab |

---

## 二、Rust 依赖（crate）

以下为本程序直接依赖的开源 crate。完整依赖树（含间接依赖）见 `源码/Cargo.lock`。

| crate | 用途 | 许可 |
|---|---|---|
| anyhow | 错误处理 | MIT OR Apache-2.0 |
| thiserror | 错误类型派生 | MIT OR Apache-2.0 |
| serde | 序列化框架 | MIT OR Apache-2.0 |
| serde_json | JSON 读写 | MIT OR Apache-2.0 |
| parking_lot | 同步原语 | MIT OR Apache-2.0 |
| crossbeam-channel | 多线程通道 | MIT OR Apache-2.0 |
| once_cell | 惰性静态初始化 | MIT OR Apache-2.0 |
| chrono | 日期时间 | MIT OR Apache-2.0 |
| bytemuck | 零拷贝类型转换 | Zlib OR Apache-2.0 OR MIT |
| windows | Win32 API 绑定 | MIT OR Apache-2.0 |
| windows-capture | Windows Graphics Capture 屏幕采集 | MIT |
| fast_image_resize | 图像缩放 | MIT OR Apache-2.0 |
| image | PNG 编解码 | MIT OR Apache-2.0 |
| eframe | GUI 框架 | MIT OR Apache-2.0 |
| egui | 即时模式 GUI | MIT OR Apache-2.0 |
| rfd | 原生文件对话框 | MIT |
| tracing | 结构化日志 | MIT |
| tracing-subscriber | 日志订阅器 | MIT |

各 crate 的许可全文见其官方仓库或 crates.io 页面。MIT 与 Apache-2.0 的完整文本见：

- MIT: https://opensource.org/licenses/MIT
- Apache-2.0: https://www.apache.org/licenses/LICENSE-2.0

---

## 三、本程序自身

AI_16606 以 **GPL-3.0-or-later** 发布，
Copyright (C) 2026 ZCQ_12088016606，完整条款见 [LICENSE](LICENSE)。

如需在闭源产品中集成或免除源码公开义务，须事先取得作者书面商业授权，详见 [COMMERCIAL.md](COMMERCIAL.md)。

---

## 四、如何获取源码

| 内容 | 位置 |
|---|---|
| AI_16606 自身源码 | 本仓库（main 分支） |
| FFmpeg 9.1 源码 | Release 附件 `ffmpeg-9.1-source.tar.xz`，或 https://ffmpeg.org/releases/ffmpeg-9.1.tar.xz |
| 上述 GPL 编码库 | 见上文各组件「源码」列 |
| Rust crates | crates.io 对应版本，或 `cargo vendor` 导出 |
