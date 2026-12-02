# patches/

每个补丁文件头注释四项：来源、原因、上游状态、失效条件。

| 补丁 | 来源 | 原因 | 上游状态 | 失效条件 |
|---|---|---|---|---|
| `utmp-raw-loongarch64.patch` | 我们 2026-11-29 提的 tuigreet issue #261（被维护者关闭） | `utmp-raw 0.4.0` 的 `lib.rs` 用 `cfg(any(target_arch=...))` 分派，缺 `loongarch64` 分支，直接 `compile_error!`；龙芯与 aarch64 同组（64 位 Linux、`libc::utmpx` 布局一致） | 未合入；**上游 master 已在 2026-11-21 改用 `utmpx` crate（提交 8863b04c8），该补丁只对 ≤0.11.2 有意义** | 上游发布含 `utmpx` 的新 tag 后删除本补丁 |
