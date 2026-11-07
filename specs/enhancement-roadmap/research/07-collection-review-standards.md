# 采集版规范轴审查

日期：2026-11-07。固定点 `fae2382`，范围为工作区 diff 及新增 collection 四份 Java、生成/发行五脚本和两份配置。依据本目录 `spec.md`、工程 `docs/baseline-and-seams.md`、app-enhance 的 `SKILL.md` 与 `references/sop.md`；未发现 AGENTS/CODING_STANDARDS/CONTRIBUTING。本报告只覆盖规范轴，未执行单元测试、构建、ADB或设备操作。

## 当前结论：已提出P2由协调者修复并复核

后续独立验收追加发现（协调者记录）：另有快照配额提前释放P2，不属于此前审查已覆盖结论。已在 `monitored.run` 中使配额覆盖complete的成功/早退/失败处理，finally才释放；当前NavCollector SHA为 `2aab9e8c2aec3894f252803ab2b0e8895b9004d712fc0aa7d950897b7d06f372`，生成报告ey_v2t9k通过。1034候选撤销上车交付资格，新版完整构建中。最终状态以交付记录及独立验收报告为准，不将本追加说明冒充原规范审查者终审。

2026-11-07 后续记录（协调者追加）：用户因账户并发限制要求停止全部子代理，规范轴最后一次独立复核因此中断。本节保留原发现，不伪称审查者已给出最终独立结论。协调者将许可改为由 `observeGate(Object,boolean):long` 返回，宿主同次回调用 v2/v3 传给 `wrap(Runnable,Object,long)`；wrap核对非负、latestGate及相同epoch，toggle推进epoch并撤销gate。交错A(e)→B禁止(e+1)→A wrap→C恢复中，A无法获得e+1；入口失效与开关同样撤销旧许可。规格轴已独立复核该修复，见[06报告](06-collection-review-spec.md)。

当前 NavCollector SHA-256 为 `6ffd65d04a2de5ab53e063ad4e7c70a093d78668a6b68b0813340ffd2a8eff92`，宿主 SrUnityHelper$2 为 `df60dee1a5e78d728ba8d0b3b99a4cbf06d9a5c8625189ba2084c37ee0bbd9f3`。重新编译生成 `.work/feature-generation-uqkpx0rx/report.json` 通过，完整八类与宽值调用均进入本次构建静态检查。已提出的缺陷无未处理项；最终独立规范复核因调度停止而未完成，后续整包独立验收保留。

### 原P2发现与当时状态

2026-11-07 10:21增量复核发现：`NavCollector.java:213` 在 `wrap` 中读取当下 `gateEpoch`，未绑定同一次回调在 `observeGate` 中取得的许可。回调A先观测允许后被抢占，回调B观测禁止推进epoch，A恢复后会取得新epoch；之后回调C观测恢复，A旧样本的写入回执可同时满足 `latestGate` 和 `pending.gateEpoch == gateEpoch`，错误恢复“进行中”。若A跨过整个禁止→允许区间才进入wrap，仅增加 `latestGate` 判断也不足以解决。当前没有可依赖的回调串行契约。

这违反 `spec.md` 采集交互“进行中必须有近期有效数据且落盘成功”及采集契约“恢复后需新的有效写入回执”的代际边界。建议由同次 `observeGate` 返回epoch/token，宿主将它传给wrap，校验token与当前epoch、许可及开关代际；不能在wrap重新赋予旧回调新的许可序号。协调者已独立确认，并告知将停止自己启动的构建、保留审计现场；修订及重新生成后的复核尚未完成。本审查未执行终止进程或修改产品文件。

生成器枚举全部 Java 和 javac 内部类，检查 D8/反汇编闭包、依赖、输入摘要、生成结果及安装残留；发行检查保留原五日志类、六宿主历史快照、作者/增强身份、证书、兼容条件和原厂 SO 断言。最终核验代码重新读取上一签名 APK，与本次所有 DEX 类、方法、分区及非 DEX 载荷比较，并将当前源与最终 DEX 对账。未见本范围内需要阻断的工具逻辑缺陷。

初次审查时 `release-plan.json` 的 `reviewed=false` 和待填生成报告是明确的整合停点，不记为缺陷。之后计划填写与构建由协调者执行；本次增量只审 collection Java，不重新审核计划或构建结果。以上为代码审查，不表示修改后的生成、完整发行或运行验收已通过。

## 已修问题的复核

- 原并发配对风险：宿主使用 `newCachedThreadPool` 且共享 `mEnvironmentData`，仅 ThreadLocal token 不能证明输出对应本输入。协调者已在 `NavCollector.monitored` 监测所有经 wrap 的原 runnable；`activeWorkers/overlapEpoch` 检测重叠，`NavSnapshot.valid` 排除 `workerOverlap`，处理前后各比较有界输入。当前源码已关闭该发现，不改宿主调度或算法。仍保留 `input_atomic=false`，不声称能识别上游所有瞬时改写。
- 原停止边界风险：关闭完成后仍可能进行输入/输出复制。协调者已将 timestamp 读取放到许可检查后，加入 `beginCopy/endCopy` 与 `activeCopies`，关闭状态等待复制退出；采集钩子检查 generation/许可，停止后的状态回调不再更新采集缓存。原 runnable 继续原有处理。符合 `spec.md`“停止后无新增采集行为”和采集契约的关闭屏障要求。

## 判断题：0项未解决

曾指出 **Primitive Obsession（基本类型偏执）**：toggle 用诊断文案判断是否重试保存 false。协调者已改成 `disableSaveFailed`，控制语义不再依赖文字；该判断题已关闭。

增量复核：`NavCollector.observeGate` 仅启用且入口可用时读取三个宿主布尔字段，最大一秒一次、单槽最多512字节；关闭/入口失效清空该槽，与样本共用单写线程和重试边界。健康记录成功不会更新 `lastWrite/lastValidSample`，不能将心跳当有效采集。`NavSnapshot` 新增前次样本 sequence、写入开始及完成时间，按明确序号关联前次回执。`isUnityInitFinished/mIsUnityPaused/mCurrSrStatus` 已核对为当前宿主声明的 boolean 字段。

2026-11-07 10:21增量审查的 Java SHA-256：NavCollector `858cff0cbc4f36312fcf8a2fc56acee77e9eabf7dcda108ea9bab2d88eedb6c5`；NavSnapshot `c9e8b96c248689213ed16ff816a516da81a65276243262e728368effbc5f1323`；NavCollectionButton `799ad0b110f37ca5fafdd72a8d7a068d669064aea42c2c51923f8ef81cf1013e`；NavLogStore `e9b34ddec4c9515d7a5a8009cb0516fafe31d8e44210263098520b7b80dfbefb`。NavLogStore未变；按钮新增对有点击/长按行为的容器整体避让，未发现新规范问题。NavSnapshot→Pending的epoch传递本身正确；待修点是上游回调许可与epoch归属。之后如再改这些文件，应复核变更并重新生成。

已执行只读检查：五脚本 Python AST 解析通过、`git diff --check` 通过；反射字段的名称、类型和可见性已与当前宿主声明逐项核对，三个 private 门控字段走 `getDeclaredField/setAccessible`。静态检查自身明确排除完整 ART 数据流、平台/反射 ABI 和运行几何证明，因此不将这些未覆盖项误报为工具已承诺能力。最终生成闭包、签名 APK/AEP、实际点击区和持久化故障仍由协调者后续执行对应检查并留证。
