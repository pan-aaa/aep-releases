# 冷启动成员候选 v1：规范与安全边界独立审查

2026-11-18。结论：**P1=0，P2=1，P3=0；当前 v1 不允许最小集成。** 唯一阻断项是保存的旧签名意图可被仅发现注册的新签名目录项继承。已接受的“真实卸载后同签名重装保留旧加入意图”不是本报告的问题。

## Standards（规范）

**[P2] 保留的旧 row 可跨签名继承实际成员资格。** 候选 `candidate/SourceDirectory.java:56` 保留恢复为 null 的 row，却未建立其保存签名的目录锚点。对非内置动态包 P：保存 row 的 signer=A；新进程最初 restore 返回 null；之后 P 以签名 B 可读，用户仅打开管理器，`SourcePicker.java:97 → SourceDiscovery.Found.register():32` 即按 B 注册目录。后续真实 merge 的 `SourceDirectory.java:57-59` 直接复用该目录项，不比较 row.signer=A，遂加入实际 iconList。`knownSigner()` 比较目录项的 B，因此不能挡住此链；新进程 UID/token 锚点也只会捕获 B。前像 null 分支会删除 row，不具备该序列的旧意图继承条件。须在实际成员准入处约束保存签名，同时保留用户明确重新添加新身份的入口。

本项是安全正确性问题，非坏味道判断。仓库 `docs/music-external-membership.md:3,5` 规定必须主动添加具体应用且“merely discovering does not join”；`docs/music-source-support.md:9` 说明用户选择后保存并识别签名。异签名继承超出本次接受的同签名重装语义。未发现独立的基线坏味道；未重复工具已强制的格式检查。

## 精确读取证据

以下为实际读取的静态控制流，文件均相对于 `E:/muwindown/HozonMultiWindow-app-enhance/`：

| 位置 | 实际行为及影响 |
| --- | --- |
| `patches/coldstart-closeout-20261118/candidate/SourceDirectory.java:49-62` | null row 被 retained；当前调用不 register、不 result.add；成功时只在 e==null 才使用保存的 signer。 |
| `target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDiscovery.java:23-32,90-110` | Found.register 可注册；未知包 scan 可读当前签名；restore 的两类 PM 异常合并为 null；已知项优先沿用 Catalog 签名。 |
| `target/java/com/hozonauto/netahome/dockcard/media/sources/SourcePicker.java:71-84,96-112` | 仅显示发现结果即 register；实际用户添加点击在后面的独立监听器。 |
| `target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCatalog.java:23-35,39-52` | 只有汽水/风火轮是内置固定项；其他动态包不存在时按传入 signer 创建，已有项被直接复用，不按 saved row 校正。 |
| `target/java/com/hozonauto/netahome/dockcard/media/sources/SourceAvailability.java:26-48,53-71,77-87` | installed/enabled、UID、服务权限和单签名门存在；签名比较目标是 e.signerSha256，不是保存 row。 |
| `target/java/com/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower.java:181-250` | 权限、完整 capture、全局 PLAYING、同包唯一 token、实际 joined 和身份门仍在；这些门不能恢复被换成 B 的旧意图签名约束。 |
| `target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java:160-174,298-311,346-376,412-416` | helper/card 租约在 merge 之前检查；实际包事件先 merge 再更新 Picker。所报序列采用冷启动首次 null、之后普通可见性恢复，不依赖把包事件错误排在 scan 之后。后续用户对另一条目的真实成员操作也会 merge。 |
| `target/java/com/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner.java:87-128,135-165,382-435` | 成员/观察/选择代次、初始 UID/install/update 和权限门保持；新进程没有旧 A 的完整 UID/token 锚点替代 saved signer。 |
| `target/java/com/hozonauto/netahome/dockcard/media/sources/SelectionGuard.java:22-38` | 主线程和 stamp 约束未改变。 |

异签名条件明确限于动态包；已有内置固定签名项或已在本进程按 A 注册的目录项不会按上述链改成 B。此报告未声称绕过 Android 权限或冒用 A 的 UID/token；问题是错误地把旧用户成员授权迁移给 B。该路径只需静态源码判断，未创建或运行事件模拟。

## 输入与候选范围核对

已独立重算 `coldstart-closeout-20261118/INPUTS.json` 声明的 **21 个输入及 5 个载荷共 26 项**，大小及 SHA256 全部匹配，详见本目录 `INPUTS.json`。生产 SourceDirectory 与 before 摘要相同：`55aee1a4c3a33806f8818915997fe8e0d000da47312c8a454e50903055bb2511`。候选为 `bacbbe75da9b90f75a5adac3f8a1daec2ba159a3f4a6d9d6533acafb64909725`；diff 为 `bc9b5058b3e15589b0f60cd90bc4d6c5e8df10961a5aa025c4b6904206c902e0`。

独立内容比较确认：候选 Java 仅一份；before 中旧分支出现一次；按真实 LF 换行替换该分支后逐字符等于 candidate，未增加类、字段、方法、catch 或其他行为。首次本地比较误用 CRLF 因而返回 false，读取换行数后更正为 LF；该过程及结果已保留在输入摘要中，未改候选。

异常与 JSON 范围：`JSONArray.put(Object)` 在此加入从同一 JSON 数组读取的既有 JSONObject，不引入新 checked exception、对象循环或新的解析入口。非 JSONObject 行仍被跳过；失败 JSONObject（包括畸形字段和重复项）会继续保留，成功项仍按 result.add 去重。此变化不自行增加记录数量，未发现独立的崩溃或增长问题。主动移除仍按 package 删除 saved rows（候选 94-101）；r2 若增加签名约束，应检查用户明确重新添加 B 时确实替换旧 A 记录，不能让仅保留旧记录成为无法解除的状态。

## 采用的成文要求与边界

实际读取 `C:/Users/W/.agents/skills/code-review/SKILL.md` 的规范轴/坏味道基线、`C:/Users/W/.agents/skills/app-enhance/SKILL.md` 及 `references/sop.md:29,35,67`（全调用方及恢复/缓存/错误路径、禁止单测、无运行证据不报实际生效）。已读 using-superpowers，其 SUBAGENT-STOP 对本 worker 生效；验证声明采用 verification-before-completion 的证据要求。按父任务固定的独立规范轴执行，不再次派生审查代理。

仓库递归查找未发现 `AGENTS.md`、`CLAUDE.md`、`CODING_STANDARDS.md` 或 `CONTRIBUTING.md`。另读 `docs/agent-operating-memory.md`、`baseline-and-seams.md`、`domains.md`、`spec-acceptance.md`、`music-public-priority-policy.md`、`media-static-closure-20261116.md`、`media-static-recovery-20261118.md`、`media-static-recovery-round2-20261118.md`，并检索 `media-next-release-dispatch-20261112.md` 的权限/身份/最小候选约束。无与上述安全结论相反的成文约定。

声明基线为 `main 0bcf341563d84ad79a576a89b377c23f198d4e15`；未运行 Git，不能独立证明该 SHA 的引用关系。除本独占审查目录外没有写入；未修改生产、metadata、候选或前像，未运行编译器、生成器、单测、合成事件、设备或网络操作。静态通过项不代表编译、实车恢复或现场根因已验证。
