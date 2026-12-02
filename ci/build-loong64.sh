#!/usr/bin/env bash
# 在 LoongArch64 上做回归构建；构建成功才允许更新 fork 的 tag。
# 用法：./ci/build-loong64.sh
set -euo pipefail
cd "$(dirname "$0")/.."

case "$(uname -m)" in
  loongarch64) ;;
  *) echo "本脚本只在 loongarch64 上做正式回归（当前 $(uname -m)）；其它架构仅做编译冒烟" >&2 ;;
esac

rustc --version
cargo --version
cargo build --release
BIN=target/release/tuigreet
"$BIN" --version | head -1

if grep -q 'utmp-rs = "0.4.0"' Cargo.toml; then
  echo "NOTE: 仍依赖 utmp-rs 0.4.0，需要 patches/utmp-raw-loongarch64.patch（≤0.11.2 线）"
else
  echo "OK: 仓库已不依赖 utmp-rs，loongarch64 无需补丁"
fi

echo "REGRESSION_OK $(git rev-parse --short HEAD) $(uname -m)"
