# 上游同步机制（tuigreet-loongarch64）

本仓库是 [tuigreet/tuigreet](https://github.com/tuigreet/tuigreet) 的下游 fork，目标是：
① 保留一条在 LoongArch64 上验证过、可构建的线；② 跟住上游；③ 与上游保持清晰、克制的关系。

## 基线

- 基线是**上游 master**，不是发布 tag（上游发新 tag 后，以新 tag 为基线重新同步一次）。
- 上游 tag `0.11.2` 仍依赖 `utmp-raw 0.4.0`，需要 `patches/utmp-raw-loongarch64.patch`；
  上游 master（`1587ae83` 起）已改用 `utmpx 0.2.0`，**零补丁即可在龙芯构建**（2026-12-02 实测：
  `cargo build --release` 2m13s，产物 `tuigreet 0.11.0 (loongarch64-unknown-linux-gnu)`）。

## 同步流程（每 1–2 周，或需要新 tag 时）

```sh
git remote add upstream https://github.com/tuigreet/tuigreet.git   # GitHub fork 通常已自动有
git fetch upstream
git checkout loongarch64
git merge upstream/master
# 冲突处理：优先保留上游实现；只在上游仍未修的地方保留龙芯补丁
./ci/build-loong64.sh        # 回归：构建 + --version + 平台检查
git push origin loongarch64
```

## 冲突与补丁生命周期

1. 先看上游是否已修：上游已修（如 utmpx 替换 utmp-rs）→ **删掉对应补丁**，在 `CHANGES.md` 记一行。
2. 上游未修 → 保留补丁，更新补丁头的「适用版本」与「失效条件」。
3. 绝不把 fork 的补丁强推回上游 issue —— 上游维护者在 issue #261 已明确要求停止沟通并威胁封禁；
   我们只做下游维护，不对该仓库发帖/PR。

## 发布

- 每次同步并在龙芯构建通过后打 tag：`loongarch64-vX.Y.Z`（X.Y.Z 对齐上游版本号），
  tag 注释里写上游 commit。
- README 记录：对应上游 commit、构建环境（rustc 版本、内核）、验证结论。
