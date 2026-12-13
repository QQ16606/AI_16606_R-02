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
| 版本 | `9.1-essentials_build-www.gyan.dev`（构建日期 2026-11-20） |
| 构建者 | gyan.dev（https://www.gyan.dev/ffmpeg/builds/） |
| 构建参数 | 见下方「编译配置」，`libavcodec 63.24.100` |
| 构建工具链 | gcc 16.2.0 (Rev6, Built by MSYS2 project)，静态链接 |
| 版权 | Copyright (c) 2000-2026 the FFmpeg developers |
| 许可 | **GNU General Public License v3.0 or later（GPL-3.0-or-later）** |
| 项目主页 | https://ffmpeg.org/ |
| 上游源码 | https://github.com/FFmpeg/FFmpeg/commit/74e4393595 |
| 对应源码包 | 本仓库 Release 附带的 `ffmpeg-9.1-source.tar.xz`（FFmpeg 9.1 完整源码 + `GYAN_BUILD_INFO/`：实测 configure 参数、可复现构建脚本、外部库版本清单、构建者官方 README） |

编译配置（从发布二进制 `ffmpeg -version` 实测，逐字）：

```
configuration: --enable-gpl --enable-version3 --enable-static --disable-w32threads
--disable-autodetect --enable-cairo --enable-fontconfig --enable-iconv --enable-gnutls
--enable-libxml2 --enable-gmp --enable-bzlib --enable-lzma --enable-zlib --enable-libcurl
--enable-libsrt --enable-libssh --enable-libzmq --enable-avisynth --enable-sdl2
--enable-vapoursynth --enable-libwebp --enable-libx264 --enable-libx265 --enable-libxvid
--enable-libaom --enable-libopenjpeg --enable-libvpx --enable-mediafoundation
--enable-libass --enable-libfreetype --enable-libfribidi --enable-libharfbuzz
--enable-libvidstab --enable-libvmaf --enable-libzimg --enable-amf --enable-cuda-llvm
--enable-cuvid --enable-dxva2 --enable-d3d11va --enable-d3d12va --enable-ffnvcodec
--enable-libvpl --enable-nvdec --enable-nvenc --enable-vaapi --enable-openal
--enable-libgme --enable-libopenmpt --enable-libopencore-amrwb --enable-libmp3lame
--enable-libtheora --enable-libvo-amrwbenc --enable-libgsm --enable-libopencore-amrnb
--enable-libopus --enable-libspeex --enable-libvorbis --enable-librubberband
```

本程序以 cabinet 压缩形式内嵌 ffmpeg 可执行文件（见 `源码/resources/ffmpeg.cab`，
解压后为 `ffmpeg.exe`），首次运行时释放到 `%LOCALAPPDATA%\ProStream\bin`。

由于该构建启用了 `--enable-gpl`，此 ffmpeg 二进制整体受 **GPL-3.0-or-later** 约束。
按 GPL-3.0 第 6 条，分发本程序二进制时已同时提供其对应源码，即 Release 附件
`ffmpeg-9.1-source.tar.xz`。
该包不是 ffmpeg.org 的 vanilla 发行包：它由 FFmpeg 官方 9.1 源码树 + 该构建的
`GYAN_BUILD_INFO/`（实测 configure 参数、可复现构建脚本、外部库版本清单）组成，
对应上游构建点 https://github.com/FFmpeg/FFmpeg/commit/74e4393595。
之所以不以 vanilla 发行包充当对应源码：本程序内嵌的是 gyan.dev 的 essentials 构建，
其配置（启用哪些外部库、静态链接、`--disable-autodetect`）与 vanilla 默认配置不同，
用 vanilla 源码按默认参数编译不出等价二进制；构建者的差异全部体现在 configure 参数上，
故这些参数与复现脚本一并提供，以完整满足 GPL-3.0 第 6 条对「构建与安装信息」的要求。

GPL-3.0 完整文本见本仓库 [LICENSE](LICENSE)；FFmpeg 源码包内亦附有 `COPYING.GPLv3`
（即 GPL 第 3 版全文，内容与 LICENSE 一致），以及 `COPYING.GPLv2`、`COPYING.LGPLv3` 等。

### 该 ffmpeg 构建内含的 GPL 组件

以下库被静态编译进上表中的 ffmpeg 二进制，其源码不在 FFmpeg 源码包内，
需从各自项目获取。版本取自 gyan.dev 官方 9.1 essentials 包的库版本清单，
并与发布二进制的实测输出交叉核对（x264 取自 H.264 码流 SEI、x265/aom/vpx 取自编码日志）：

| 组件 | 该构建版本 | 用途 | 许可 | 源码 |
|---|---|---|---|---|
| libx264 | `0.165.3223`（core 165 r3223 0480cb0） | H.264 视频编码 | GPL-2.0-or-later | https://code.videolan.org/videolan/x264 |
| libx265 | `4.3-107-g0aa41217` | H.265 / HEVC 编码 | GPL-2.0 | https://bitbucket.org/multicoreware/x265_git/src/master/ · https://github.com/videolan/x265 |
| libxvid | `xvidcore 1.3.7-5` | MPEG-4 ASP 编码 | GPL-2.0-or-later | https://labs.xvid.com/ · https://github.com/arthenica/xvidcore |
| libvidstab | `vid.stab v1.1.0-291-ge2445c4` | 视频稳定 | GPL-2.0-or-later | https://github.com/georgmartius/vid.stab |
| librubberband | `v4.0.0-2-ge4296ac` | 变速 / 变调（音频） | GPL-2.0-or-later | https://github.com/breakfastquay/rubberband |

上表各库的版本后缀 `-g<commit>` 即为该构建所用的上游提交，可按此检出对应源码。
其余外部库为非 GPL 系（BSD / LGPL / Apache 等），不影响 GPL 义务，完整清单与版本见
源码包内 `GYAN_BUILD_INFO/external-libraries.txt`。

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
| FFmpeg 9.1 源码（含构建信息） | Release 附件 `ffmpeg-9.1-source.tar.xz`；上游构建点 https://github.com/FFmpeg/FFmpeg/commit/74e4393595 |
| 上述 GPL 编码库 | 见上文各组件「源码」列（版本后缀 `-g<commit>` 即对应提交） |
| Rust crates | crates.io 对应版本，或 `cargo vendor` 导出 |
