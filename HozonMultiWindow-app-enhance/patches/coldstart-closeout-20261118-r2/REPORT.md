# 冷启动成员意图 r2 最小静态候选

2026-11-18。本轮是在拒绝 v1 后创建的独立 r2，未修改 v1、生产文件、Git、设备或原始车端资料。声明主线基线为 `main 0bcf341563d84ad79a576a89b377c23f198d4e15`；本 worker 未运行 Git。车1实际运行 V223 是 root 的取证结论；V225 和 11 月 18 日源码修改尚未因此得到实车验证。

r2 只修改 `SourceDirectory.members()` 与 `membership()`。它保留恢复暂时失败的保存记录，并在复用目录项前比较保存签名；新目录身份只有经过用户明确添加才替换旧记录。静态控制流说明见下文。没有运行代码、编译、构建、单测或事件模拟，不能据此宣称现场根因、恢复或安全行为已在运行中验证。

## v1 拒绝原因与 r2 对应范围

生产的原始缺陷仍成立：`SourceDirectory.members()` 对 `SourceDiscovery.restore()==null` 的非空 JSON 行不保留，随后用缩减数组写回 `managed_apps_v2`。`SourceDiscovery.inspect():94-110` 把 `NameNotFoundException` 和 `SecurityException` 合并为 null，不能将其等同确认卸载。一次暂不可读可持久删除过去的加入意图，后续自动恢复没有记录可用。

v1 仅保留该行，存在独立审查确认的跨签名继承路径，禁止集成：动态包 P 保存 signer=A；本次冷启动首次 restore=null，因此只保留 A 且未注册 Catalog；P 后来以 signer=B 可读；仅打开管理器，`SourcePicker.Rows.getView():97 → Found.register():32` 就可注册 B；后续 merge 直接复用 byPackage 的 B 而不比较 A，导致 B 继承过去 A 的成员意图。`knownSigner()` 此时比较 B，不能阻止此链。它不需要冒用 A 的 UID/token，也不依赖合成事件。两个内置固定签名项及本进程已按 A 建立的 Catalog 不属于该注册序列。

r2 在最终取得或注册 Entry 后、`result.add()` 前比较 row.signer 和 e.signerSha256，不匹配则保留原 row 并退出本行。这样上述已注册 B 不能凭 A 的旧行进入实际成员。此处只是保存意图与目录项的等值绑定，不是新做的实时包身份认证；原来的 installed/enabled、签名、UID、token、权限与租约门保持原代码。

## 四处精确替换

`candidate/SourceDirectory.java` 是唯一候选 Java。`before/SourceDirectory.java` 是当前生产逐字节前像；`candidate.diff` 是两者的精确 unified diff。

1. `members()` 的 null 分支保存原 JSONObject 后 continue；当前调用既不注册也不添加该行实际成员。
2. `members()` 取得最终 Entry 后，保存签名与 Entry 签名不等则保存原 JSONObject 后 continue。
3. `membership()` 处理同 package 旧行时，只有 `join && !present` 且旧行 signer 等于当前 Entry signer 才复用该行并标记 present。复用时不更新 service，保留原有同签名记录语义。签名不同的旧行不会令 present=true；只有真实用户 Add 才在原有新行逻辑写入当前 Entry 的 package/service/signer。
4. 新增或替换行的 installed 检查仍位于 `join && !present` 路径，失败提前 return。next 此时只有局部内存变化，尚未写 prefs，因此失败会完整保留原保存意图，避免过滤掉 A 后因 B 不再可见而把空数组写回。现有同签名行的复用仍保留原本不再做该 installed 检查的语义。

未新增类、字段、方法、catch、调度或配置键；未修改 SourceCatalog、SourceDiscovery、SourceAvailability、Owner/Follower/Browser、固定签名或 UID/token 锚点；未放宽 knownSigner；未改变 service 合并策略。真实用户添加/移除的唯一 Java 调用点仍是 `SourcePicker.java:110-112`，前面的发现与渲染不会调用 membership。

## 边界路径逐项核对

| 输入或时序 | r2 保存意图与实际目录行为 | 后续身份边界 |
| --- | --- | --- |
| restore 由于暂不可读返回 null | 原 JSONObject 留在 retained；本次不注册、不 result.add。 | 等待以后真实 merge；不由 PM 恢复本身触发。 |
| 真实卸载导致 restore=null | 同样保留过去意图，当前不加入。现接收器不区分 REMOVED/replacing，因此这里不能精确清除。 | installed/identity 门仍拒绝不可用包。保留意图是已接受语义。 |
| 同签名重装 | 后续真实 merge 成功、保存签名与 Entry 相等时，旧意图可重新进入实际目录。 | 原有 UID/安装时间/token 锚点限制保持；不自动承认本进程已失配的锚点。 |
| 首次 null 后，picker 仅发现并注册 B，旧记录 signer=A | A 与 B 不相等，A 行保留但不 result.add。关闭或再次打开 picker 均不授权 B。 | 原 v1 跨签名继承路径在实际成员入口被拒绝。 |
| 用户明确 Add 已注册 B，保存旧记录 signer=A | 不复用 A；installed=true 才写 B 的 package/service/signer，并删除同 package 的旧记录。 | 这是一项真实新加入操作；后续原有身份门仍须通过。 |
| 明确 Add 新/替换身份，安装检查失败 | 先 return，完全不写 MEMBERS、不 merge、不 refreshView；原 prefs 完整保留。 | 不凭失败检查建立新意图。用户后续真实操作可再试。 |
| 用户明确 Remove | 同 package 的所有保存行仍被移除，不受 signer 比较影响。 | 撤销与选择/目录租约门保持原代码。 |
| 已建立 Catalog A，但实际包后来变为 B | Catalog signer 不在 r2 轮转；旧行 A 仍可能保持实际目录成员，行为同基线。picker 也沿用已知 A，不构造新的 B Entry。 | knownSigner 对实际 B 比较 A 而拒绝。r2 不声称支持任意进程内换签重加。 |
| signer 字段缺失或空，Entry 非空 | optString 默认空串，与非空 Entry 不等；原 row 留存但不加入。真实 Add 可按正常新行规则替换。 | 不是认证通过。 |
| signer 字段缺失或空，Entry 也为空 | 空==空维持已有目录行为，行可进入实际列表；r2 未新增空签名授权。 | 合法单证书 SHA256 不可能为空，knownSigner 最终必拒空 Entry；不能称其身份已验证。 |
| 未知包有多签名、签名信息缺失或签名读取异常 | `SourceDiscovery.signer():112-122` 返回空串。若 picker 先注册空 Entry，非空旧 row 不匹配；若 restore 首先按保存行注册，仍使用保存 signer，行为同基线。 | knownSigner 拒多签名、缺失信息、数量不为一、异常；正常读取的不同 digest 也拒绝。 |
| 重复保存行 | 可读且签名匹配的实际成员仍由 result.add 去重；不匹配/不可读行保留，不增长记录数。新 Add 或 Remove 按 package 收敛同包记录。 | 每行都经同一签名等值门，保留行不能靠前序不同签名行继承。 |
| 非 JSONObject 或畸形字段 | 非对象仍按原行为过滤；不能恢复的 JSONObject 留存，不创造新字段或新身份。 | 原异常范围未扩；未声称吞掉所有 RuntimeException。 |

同 package 的既有多个不同 signer 行可能在一次 merge 中按当前 Catalog 选择匹配的一行，其余留存；这是逐行意图的保留，不是新增数据。重启后 Catalog 的先后建立仍按原 register 规则，r2 未设计历史多身份迁移。显式 Add 的去重/替换会收敛这类旧行。没有新事件或状态机来主动轮换 Catalog signer。

## 恢复触发与未扩范围

真实 merge 入口仍只有 helper 初始化/重建（`SoundIconViewHelper.smali:348/361`）、当前卡片 reattach（`SourceRuntime.attachCard():351 → refreshDirectory()`）、attached 卡片收到真实包事件（`SourceRuntime:309`）、真实网易设置 observer 经 `setHasNetEaseSource`（helper smali:893）及用户成员操作。打开/关闭管理器只 scan/render，不 merge；Owner/Follower 的 2 秒周期也不 merge。因此可见性恢复后仍要等待既有真实 merge，不能声称立刻恢复。

四个配置键仍在 `music_sources_v1.xml`：selected_key、ordered_keys、managed_apps_v2、oem_members_v3；没有独立自动跟随开关。Settings.System 的 netease_cloudmusic_installed 只控制 OEM source8。r2 仅保护 MEMBERS 意图：暂不可见时选源/顺序可能被 fallback 覆盖，以及 prepareHelper 初始 Settings 读取失败后无新增 retry，均是独立未修改问题。Owner/Follower/Browser、V225 与 11 月 18 日的完整静态恢复接线已记录于只读 v1 `REPORT.md`；其原 v1 候选结论已被本报告替代，不能将 v1 作为允许集成的代码。

## 静态检查与输入固定

`inspect_candidate.py` 只读静态字节并写本目录 INPUTS.json/VERIFY.json：验证候选恰好等于四次指定替换、变化局限两个方法、生产前像未漂移、仅有一个候选 Java、精确 diff、换行/BOM、当前输入摘要，以及拒绝的 v1 全目录与创建 r2 时的快照相同。V1_SNAPSHOT.json 固定其所有文件的路径/字节数/SHA256，不修改被固定文件。INPUTS.json 包含源码、调用点、政策和 v1 独审报告的当前摘要及 r2 载荷摘要。

这些检查不执行生产 Java，不是单元测试或事件模拟，也不能替代编译或实车验收。当前交付是可增量独立审查的静态候选。源端原始配置/日志未由本 worker 读取、复制或写入任何交付文件；现场问题保持开放。
