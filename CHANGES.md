# 变更记录（相对上游）

## 2026-12-02

- 建立 fork，基线为上游 master `1587ae83`（2026-11-25）。
- 记录上游提交 `8863b04c8`（2026-11-21）已用 `utmpx 0.2.0` 替换 `utmp-rs`；master 在 LoongArch64
  上零补丁构建通过（2m13s，`tuigreet 0.11.0 (loongarch64-unknown-linux-gnu)`）。
- 补丁 `patches/utmp-raw-loongarch64.patch` 仅保留给 ≤0.11.2 线。
