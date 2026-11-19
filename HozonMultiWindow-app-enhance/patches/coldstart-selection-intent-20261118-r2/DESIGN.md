# 配置意图与运行目录投影 r2

2026-11-18。主线已认可方向；本 r2 目录只供审阅，root 独占集成。r1 仅为历史，当前可保全原件及时间见 R1_HISTORY.json；首轮封存元数据已被原脚本覆盖的缺失见 R1-AUDIT.md。r2 在全部修订完成后才创建一次 SEAL，之后检查只读。

`managed_apps_v2` / `oem_members_v3` 决定保存的加入声明，实际 iconList 继续走 C01 r2 和原有可用性门。`ordered_keys` 保存完整声明的顺序，不以本次运行可见列表替换。用户选源和已满足原严格门的自动跟随只把选中项移到保存顺序首位，其他项保持相对次序，包括暂不可见项。

主线追加授权覆盖 OEM 同类入口：membership 的 OEM 分支从已保存 OEM_MEMBERS 开始，只增删本次目标；仅第一次没有该键才从 actual(helper) 初始化。否则操作另一 OEM 项会把暂不可见的原厂网易意图永久删除。C01 members 全方法和 membership 的外部成员分支保持逐字原样。

`selected_key` 只有真实显式选择（含空选择）和已合格自动跟随可以替换。被动 `restoreSelection` 不写偏好。保存选择仍有加入声明但暂不可用时，运行选择为 0；以后既有真实 merge 再以 RESTORED 恢复，原 Owner 的身份/成员/token/播放确认门保持。新选择已原子更新保存键，因此等待中的旧选择不能再覆盖它。

真实 `selectExternal(..., next=0)` 回调即便当前运行已空，也执行 `beforeSelect(0)`，从而清除等待中的保存选择。初始化已走独立 `restoreCardSelection` 接缝，不会因此被算成真实空选择。

明确移除后键不在保存声明中，清空保存选择及签名绑定；以后重加只恢复加入，不恢复被移除的选择。原 schema 没有 SELECTED 表示首次使用，可继续使用实际宿主 fallback，但不把该 fallback 写成保存意图。SELECTED 存在且为空表示已明确空选择，所有被动恢复均保持空。

新增 `selected_identity_v1`，值为 `[stableKey, signerSha256]`（空选择/OEM 为 `[]`），用于防止同包新身份继承旧选源。旧记录首次恢复前，只从该 key 的原保存成员行迁移；多个不同 signer、缺失 signer 或旧绑定不对应当前 key 时保持不可恢复，不从 discovery/PM 刷新绑定。新真实选源/合格自动跟随可写当前 Catalog 绑定。C01 r2 的成员签名比较和运行身份认证都保持。

新增有界 `music_intent` 数字诊断，复用 FollowDiagnostics 既有队列和 F10 writer；配套 exporter 及 f10_contract tag 增量一并交付。不得把意图恢复/Editor.apply 返回当作媒体已连接、正在播放或磁盘落盘证明。

需主线审定：等待时运行选择 0；移除后清空而不挑第一项；旧无签名/多签名意图保持等待；新字段迁移不可从当前安装身份补全。没有后台 merge、轮询、焦点探测、启动或 transport 命令。

验证限静态字节、差异、作用域、签名/调用方和 Python 语法；无单测、合成事件、应用模拟、生成、构建、网络或 ADB。车1仍 V223，候选运行效果未验证。
