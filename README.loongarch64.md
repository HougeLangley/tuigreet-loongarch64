# tuigreet-loongarch64

[tuigreet](https://github.com/tuigreet/tuigreet) 的 LoongArch64 下游 fork：保留一条在龙芯上验证过、
可构建的线，并跟随上游同步。

## 为什么存在

- 2026-11-29 我们发现 `utmp-raw 0.4.0` 缺 `loongarch64` 的 cfg 分支，导致 tuigreet 在龙芯上直接
  `compile_error!`；给上游提了 issue #261（一行修复 + 构建证据）。
- 维护者以「疑似 LLM 沟通」为由关闭 issue 并明确要求不要再联系（详见
  `docs/UPSTREAM-SYNC.md`）。因此补丁由本 fork 下游维护。
- 2026-12-02 复查：上游 master 已用 `utmpx` 替换 `utmp-rs`，**在龙芯上零补丁构建成功**。本 fork 的
  长期价值转为「保持龙芯构建/回归验证」而不是维护补丁。

## 状态

| 上游版本 | 龙芯构建 | 补丁 |
|---|---|---|
| master `1587ae83`（2026-11-25） | ✅ 实测 2026-12-02，`tuigreet 0.11.0 (loongarch64-unknown-linux-gnu)` | 无 |
| 0.11.2（2026-11-25 tag） | ✅ 需补丁 | `patches/utmp-raw-loongarch64.patch` |

## 构建

```sh
cargo build --release
./target/release/tuigreet --version
```

或直接跑回归脚本：`./ci/build-loong64.sh`。

## 与上游的关系

- 本 fork 不向上游发帖/PR（尊重维护者意愿），只做下游维护；
- 同步流程、冲突处理与补丁生命周期见 `docs/UPSTREAM-SYNC.md`。
