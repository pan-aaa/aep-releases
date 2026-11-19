# C01 + C02 r2 组合规格轴审查

2026-11-18。审查者 `coldstart_member_spec_review`。基线采用 root 声明的 `main 0bcf341563d84ad79a576a89b377c23f198d4e15`，没有查询 Git。

**接收固定 C02 r2 五候选用于静态集成：`acceptedForStaticIntegration=true`，P1=0、P2=0、P3=0。** 接收对象是 `patches/coldstart-selection-intent-20261118-r2/`，SEAL SHA-256 为 `d5a6348b81a64d69662dc9039a903eb27a44ada1e206e56ce3faf71d47dcf676`；精确五文件摘要与全部审查输入见 `RESULT.json`。最终工具另见 `TOOLS-REVIEW.json`。

## 接收对象与证据

root 已应用的 C01 r2 SourceDirectory 前像为 `cf6cfb2bae53e21933bd1adf74be2579036016b5e820c79ae4869c20dcec5a14`。C02 以该前像覆盖 SourceDirectory、SourceRuntime、FollowDiagnostics、f10_contract，另增 export_selection_intent。不能把 C01 旧 diff 再叠加到本候选，也不能把旧生成 `2dmdukg6` 当作已包含组合源码。

独立以文件读取和 SHA-256 重算核验：五候选均等于 root 给定摘要；43 个封存 payload 的字节数/摘要及封存树文件集合全部一致；31 个作者固定输入当前无漂移。SourceDirectory 的 C01 `members` 全方法、`membership` 前缀和外部成员分支逐字保留；f10_contract 独立替换重算仅增加 music_intent tag。已读取全部组合差异、设计、范围、报告和实际选择/恢复/Owner 调用接缝。没有运行候选、检查器、生成器、测试、合成事件、生产代码、Git、构建、设备或网络操作。

r1 不作为接收对象。现存 r1 的 20 个原件与历史副本的摘要、大小和最后写入时间均匹配 R1_HISTORY；首轮 SEAL/VERIFY/RESULT 原字节曾被覆盖的事实明确保留，不能从当前快照重建或冒充首轮原件。当前 r2 是本轮独立重新审查的固定对象。

## 业务规格核对

1. **保存声明不授予运行成员。** `declared`/`orderedIntent` 从 managed_apps_v2、oem_members_v3 取得完整声明和稳定顺序，不借 PM/discovery 增加成员。实际 beans 仍通过 C01 members、原 add/available 及实际 iconList。暂时不可见或 restore 返回 null 不改成用户 Remove；失败、异签或不可用项当次仍不进入实际成员。

2. **真实 Add 与旧选择身份分开。** C01 的 saved signer 与 Catalog signer 比较、外部 Add 的同签复用/异签更新及安装失败写 prefs 前返回保持原样。selected_identity_v1 另外绑定 stable key 与 signer。旧选择在首次 merge 的 members 之前仅从原保存成员行迁移；没有行、空 signer、多 signer、畸形/不匹配绑定均保持不可恢复，不能从当前 Found/PM 补签名。已存在绑定不会因被动发现或 Add 被刷新；新的真实选源/原严格门合格自动跟随才能改写选择绑定。

3. **等待与明确空选择有不同含义。** 有声明但当前不可用的保存选择使运行选择为 0，并保留原 key/签名/顺序。SELECTED 从未存在才允许真实宿主 fallback，且不将它保存；SELECTED 已存在且为空则被动恢复保持空。真实 next=0 回调即便运行已空仍经 beforeSelect(0) 提交，淘汰等待旧项。宿主初始化 listener 已走 restoreCardSelection，未将初始化伪装为真实空选择。

4. **新提交优先，移除不复活。** persist 仅允许 EXPLICIT/AUTOMATIC，非零选择必须同时属于当前实际目录和保存声明，空选择只允许 EXPLICIT。其唯一两个 Java 调用方是原 beforeSelect 和已合格 followSelection。ORDER、SELECTED、身份伴随字段使用同一 Editor 更新；新 B 或真实空选择替换等待 A，后续恢复不会再选择旧 A。明确移除使保存声明消失，restoredId 清选择及绑定；以后重新 Add 不继承被移除的旧选择。

5. **多成员顺序和 OEM 暂隐藏得到保留。** merge 保存完整 intent，不再保存可见投影；真实新选择只移动该 key 到完整顺序首位，其余成员相对顺序保留。OEM membership 从已保存 oem_members_v3 开始，仅增删本次目标，只有首次缺键才从 actual 初始化，因此在网易暂隐藏时操作另一 OEM 不会删除其旧声明。实际运行仍经过 netease/可用性门，未把隐藏声明显示为实际成员。

6. **RESTORED 与运行安全门保持。** 被动 restoreSelection 没有持久化调用，只发布 RESTORED；同 key/selectionEpoch 的重绑沿原 Owner 规则保留原 origin 和身份锚点，新的被动恢复不会升为 EXPLICIT。原 closeBrowser、seek/token/显式恢复锚点清理、歌词失效和 lease 门继续成立。SelectedObservationOwner、PlaybackSourceFollower、BrowserSession、SelectionGuard 未被候选修改；原全局 null/未知状态拒绝、同包唯一 token、实际成员、签名/UID/安装代际、播放确认与旧 callback 门未放宽。没有新轮询、后台 merge、启动、焦点探测或被动 transport 调用。

7. **诊断只说明意图与投影。** music_intent 使用固定槽、重复限流、全局窗口上限及既有有界队列/F10 writer。exporter 复用原有 envelope、恢复后缀和预算，字段/数字/域/配对校验与 writer 对应。apply 返回、恢复 next 和诊断计数均不被解释为磁盘持久化、媒体连接、播放或故障根因确认。原 f10 parser 除 tag 增量外未变。

## 结论边界

本轮没有开放规格发现。该接收只允许 root 依最终固定合同执行组合静态集成；没有接受尚未产生的新 generation、DELTA、真实宿主/SDK/ABI/严格回读或最终生产收尾。后续必须另出 `GENERATED-RECEPTION.json`，不能以本报告、旧 2dmdukg6 或作者静态断言替代。也不批准 V226 最终发行、reviewed=true、冻结、完整构建或实车效果；现场冷启动/恢复故障是否由此链造成仍未确认。
