// 构建期资源处理：
// 1) cabinet：把 resources/ffmpeg.cab（32MB，由 105MB ffmpeg.exe 用 makecab 压缩而来）
//    编译期嵌入二进制，运行时由 src/ffmpeg.rs 调用系统 expand 解压并复用。
//    这是 GitHub 原版把 exe 控制在约 40MB 的关键（直接内嵌 ffmpeg.exe 会到 115MB）。
// 2) 窗口/任务栏图标：src/ui.rs 通过 include_bytes!("../resources/app_icon.png") 嵌入。
// 3) exe 文件图标（资源管理器）：用 rcedit 在编译后注入 app.ico
//    （本机 windres 精简工具链缺 cc1，无法在 build.rs 阶段用 rc 嵌入）。

fn main() {
    let manifest = std::env::var("CARGO_MANIFEST_DIR").unwrap();

    // cabinet 路径（绝对路径，include_bytes! 用）
    let cab = std::path::Path::new(&manifest).join("resources").join("ffmpeg.cab");
    if cab.exists() {
        println!("cargo:rustc-env=PROSTREAM_FFMPEG_CAB={}", cab.display());
    } else {
        // 回退：没有 cab 时用原始 ffmpeg.exe（此时 exe 会变大到 ~115MB）
        let exe = std::path::Path::new(&manifest).join("resources").join("ffmpeg.exe");
        println!("cargo:rustc-env=PROSTREAM_FFMPEG_CAB={}", exe.display());
    }

    // 解压后 ffmpeg.exe 的精确大小，用于释放后的完整性校验
    let exe = std::path::Path::new(&manifest).join("resources").join("ffmpeg.exe");
    let len = std::fs::metadata(&exe).map(|m| m.len()).unwrap_or(0);
    println!("cargo:rustc-env=PROSTREAM_FFMPEG_LEN={}", len);

    println!("cargo:rerun-if-changed=resources/ffmpeg.cab");
    println!("cargo:rerun-if-changed=resources/ffmpeg.exe");
    println!("cargo:rerun-if-changed=resources/app.ico");
    println!("cargo:rerun-if-changed=resources/app_icon.png");
}
