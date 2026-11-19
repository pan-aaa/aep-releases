# 冷启动成员 r2：规范与安全边界独立审查

2026-11-18。**acceptedForStaticIntegration=true；P1=0、P2=0、P3=0。** 只允许当前 SHA `cf6cfb2bae53e21933bd1adf74be2579036016b5e820c79ae4869c20dcec5a14` 的单一 Java 候选进入后续静态生成验收。v1 原报告与拒绝结论保留，不以 r2 接收覆盖它们。

## Standards（规范）

无新增发现。r2 `candidate/SourceDirectory.java:56,59-60` 在 restore=null 时只保留 saved row；若仅发现注册的 Catalog signer=B 与 row.signer=A 不同，则保留 A 并跳过 result.add。因此 v1 的跨签名成员继承路径被阻断。`membership():95-103` 只有真实 Add 才保留签名匹配行，或以当前 Entry 新建记录替换同包旧行；installed 检查失败提前 return，局部 next 不落盘，旧 A 意图不会因失败的替换丢失。Remove 继续按包删除所有旧行。成文的自愿添加与身份边界保持；未发现独立坏味道，未重复工具已强制的内容。

## 边界与实际读取证据

- null 分支仍在 register/result.add 之前；成功恢复也须通过 saved signer 与最终 Entry 的等值门。已接受的同签名重装仍可在以后真实 merge 恢复意图；没有新增轮询或立即恢复保证。
- 仅打开 Picker 时 `SourcePicker.java:97 → SourceDiscovery.java:32` 可注册 B，但 `members():59` 现拒绝旧 A。Picker 真正的 Add 仍只在 110-112 行点击路径，既有 helper/view 租约门保留。显式 Add B 过滤旧 A，写当前 B；Remove 不受新签名条件阻挡。
- `SourceAvailability.java:53-87`、Follower 181-250、Owner 87-165/382-435 与 Runtime 160-174/298-376/412-416 已按 v1 读取链复核，installed/enabled、单证书签名、UID、权限、唯一 token、PLAYING、成员/选择/观察代次及租约未改。等值门绑定持久意图，不替代运行身份认证。
- 本进程 Catalog 已固定为 A、实包后来为 B 时，Catalog 不会轮转，knownSigner 继续拒绝 B；同进程任意换签重加不是 r2 新增能力。空 signer 对空 Entry 的原目录行为保留，但 knownSigner 仍拒绝合法摘要不匹配的空值，不构成新认证授权。
- 两个方法外逐字节保持；未加类、字段、方法、catch、配置键。JSONArray.put 加入既有 JSONObject，不新增 checked exception 或循环引用。非对象过滤保持；重复成功行仍用 result.add 去重，不可读/异签名行保留且不增数；Add/Remove 按 package 收敛。四处替换未产生新的异常吞没。

独立重算 r2 `INPUTS.json` 声明的 23 输入、7 项被拒 v1 只读项、6 载荷，共 **36 项**，大小/SHA 全匹配。生产仍与 before 的 `55aee1a4...` 一致，候选恰好为四处唯一替换，LF 保持，只有一份候选 Java；准确 pin 见 `RESULT-R2.json`。本 worker 未执行作者 inspector，独立静态字节比较得出相同候选范围。一次 PowerShell 本地期望字符串拼接比较返回 false，改用直接 bytes 构造后四处匹配且与候选完全相等；候选未改动。

规范来源沿用 v1 已读 code-review 与 app-enhance SOP、`docs/music-external-membership.md:3,5`、`music-source-support.md:9` 和媒体静态恢复文档。根目录未发现额外 AGENTS/CLAUDE/CODING_STANDARDS/CONTRIBUTING。声明基线 main `0bcf341563d84ad79a576a89b377c23f198d4e15` 未通过 Git 解析；本 worker 不执行 Git。仅写本独占审查目录。

selected_key/ordered_keys 的独立恢复缺口按父任务另线评估，本接收不覆盖它。尚未编译或接收实际生成，未做完整 APK/AEP、单测、合成事件、设备或网络验证，未确认现场根因，也未关闭冷启动运行问题。集成工具另见 `TOOLS-REVIEW.md`，组合候选仍需复审。
