# 递增版本构建脚本
# 用法：powershell -ExecutionPolicy Bypass -File .\build.ps1
# 产物：<交付目录>\ProStream-<N>.exe，N 自动 +1（N 记录在 build-number.txt）

param(
    [string]$Dest = 'C:\Users\Administrator\Desktop\rus3.3等2项文件',
    [switch]$NoIncrement   # 只重新构建、不改版本号（覆盖当前编号）
)

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$nFile = Join-Path $PSScriptRoot 'build-number.txt'
$current = 0
if (Test-Path $nFile) {
    $raw = (Get-Content $nFile -Raw).Trim()
    if ($raw -match '^\d+$') { $current = [int]$raw }
}

# 交付目录里已存在更大的编号时，以它为准，避免号重复
if (Test-Path $Dest) {
    $maxExisting = Get-ChildItem $Dest -Filter 'ProStream-*.exe' -ErrorAction SilentlyContinue |
        ForEach-Object {
            if ($_.BaseName -match '^ProStream-(\d+)$') { [int]$Matches[1] }
        } | Measure-Object -Maximum
    if ($maxExisting.Maximum -and [int]$maxExisting.Maximum -gt $current) {
        $current = [int]$maxExisting.Maximum
    }
}

$version = if ($NoIncrement) { $current } else { $current + 1 }
$out = Join-Path $Dest "ProStream-$version.exe"

Write-Host "构建版本 $version -> $out" -ForegroundColor Cyan

# MSVC 目标更稳；同时把 MinGW 放进 PATH 以防万一
$env:Path = "C:\mingw64\bin;$env:Path"
cargo +stable-x86_64-pc-windows-msvc build --release
if ($LASTEXITCODE -ne 0) { throw "cargo build 失败（exit $LASTEXITCODE）" }

if (-not (Test-Path $Dest)) { New-Item -ItemType Directory -Path $Dest -Force | Out-Null }
Copy-Item 'target\release\prostream.exe' $out -Force
Set-Content $nFile $version -Encoding ASCII

$size = [math]::Round((Get-Item $out).Length / 1MB, 1)
Write-Host "完成：$out（$size MB，版本 $version）" -ForegroundColor Green
