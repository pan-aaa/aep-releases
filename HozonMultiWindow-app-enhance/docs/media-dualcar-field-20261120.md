# 2026-11-20 两车现场与车2暂停凭据接入

日期与时间均为 Asia/Shanghai。工作根仍为 `E:/muwindown/HozonMultiWindow-app-enhance`，HEAD 为 `a408675059e501f1da202edaec21b0cd45ce7ce0`，包含此前合法未提交修改。本轮相对 V227 的冻结输入核对，不能仅以 Git HEAD 代替。

## 当前结果

- 车1：18:24 启动后曾跟随，切歌后卡片播放状态失去同步，18:29 左右点击卡片后恢复。自动绑定撤销及点击恢复的链条已有现场证据；首次切歌失效的具体状态字段未被保存，修复仍开放。用户要求后，已创建独立会话 `01a1f8ae-7822-7070-a1a7-ccacc6d9c622`，继续调查并准备最小候选。
- 车2：17:02 附近真实暂停未建立暂停凭据，5 秒新鲜度门随后撤词。原厂音源状态语义与增强层判断不一致的根因已闭环。r2 修补已接入 Java、生成类及生成报告绑定，完成静态核对，尚未出包或实车验收。
- E 盘：独立清理会话 `01a1f87b-0248-7af2-a9a2-9269b83c2edb` 继续工作。首批删除 12 份无引用中间 APK，释放 2,484,145,800 字节；后续历史副本去重后，本轮读取 E 盘空闲为 5,397,106,688 字节。工程未搬迁；已有 C 盘原始日志及隔离候选目录保持，正式生成位于物理 E 盘 `.work`。

## 车1证据与缺口

现场独立报告为 `patches/media-dualcar-field-20261120-1756/INCIDENT-car1-1824.md`。原始证据仅在 `C:/Users/W/.codex/workspaces/media-dualcar-20261120-1756/evidence-1824/car1`，12 个只读命令全部退出 0，命令、时间及摘要见 `commands.json`。车端挂载 APK 仍为 V227，SHA256 `ab2d51a10a2e031d05754b2435bd8b29f8d52c1dff582698e4cf383df7856f96`。

18:24:18–21 已出现吒友 `io.neta.music` 的成功绑定、`flow1/document_accepted/view_draw`，不能沿用旧 17:30 窗口“未曾绑定”的结论。18:24:37 切歌附近，非空播放回调与元数据变化后，原流程取消；日志没有保存具体 `PlaybackState` 枚举，不能断言该瞬间为 null、暂停或停止。

18:24:40 网易 `com.netease.cloudmusic.iot`、uid10028 的空状态进入全局扫描，触发 `STATE_MISSING`；自动恢复的 route 随后撤回。18:24:45 同次扫描虽已累计一个 PLAYING，仍被该未知状态拒绝。18:26 另有吒友 session destroyed 和包变更，晚于初始故障，不倒推为首次原因。

18:29:18 的真实点击进入 `SourceRuntime.handleClick→open`，选择来源从 RESTORED 变为 EXPLICIT，连接与文档流程重新建立，与用户恢复观察一致。`card_observation_handoff/session_missing` 也可能表示 proof 不合格，不能据此认定吒友会话不存在。

独立调查继续核实首个失效环节及安全修复接缝。未知会话、多个 PLAYING、签名/UID/包版本、成员、token、lease 等门保持；不把恢复选择伪装为显式点击，也不把车2修补称为车1修复。

## 车2根因与修改

现场记录：17:01:50.060、source8 的真实 OEM 元数据为 `meta_playing=0/meta_new_state=0`，17:01:55.195 的暂停边界仍为 `explicitPlayback=false`，样本年龄 5005ms 后撤下歌词文档。

原厂 `DockCardMediaHolder.updatePlayState` 仅为 5/6/9/10 使用 `newPlayState`，source8 及其余音源使用 `isPlaying`。增强层却对所有 OEM 源要求 `newPlayState==2`，导致 source8 的真实暂停通知漏建凭据。原有 5 秒门按既定合同拒绝无凭据的陈旧样本，本轮未放宽该门。

唯一 Java 修改为 `target/java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java`，SHA256 `e5da0da6db9c591bcad14e42004dd8b0e1af44991017ccda71b64c5dd04921a7`。按原厂分组判断真实暂停，捕获并冻结 `newPlayState`，在主线程复核相等及该源语义。r2 排除已知正时长且 `position>=duration` 的终点通知，避免将结束误作暂停而保留末行。

源、同曲目及其时长、同进度、ingress、selection、host、attached、真实通知成功回放及原有新鲜度门全部保留；不从缓存 getter 制造暂停，不新增歌词保留到期时间。

## 验证与接收

证据目录：`patches/media-dualcar-field-20261120-1756`。

1. r2 候选经规格与规范两轴源码审查，未决 P1/P2 为 0。实际 SDK/Javac/D8、11,329 个宿主定义及 6,270 个 SDK 定义核对通过；ABI errors/unresolvedInheritedMembers 均空。224 个生成类完成 API28 汇编与严格 DEX 回读，三条验证命令退出 0。验证报告 `.work/media-dualcar-build-20261120-1756/validation-r2/REPORT.json`，SHA256 `159b6151d9fcab52117934d919c3a549d0a58cd5c7bf3b35a80c12b5f78245ce`；DEX SHA256 `cf342f2690d9045fa818ae08910525cf201304cb0bfd9b0ad508166d4ab95150`。
2. 接收前完整核对 V227 的 14,752 项冻结生产输入、53 份 Java 集合及三处无关 dirty。保存准备收据及生成前像，原子撤销 reviewed，再接收唯一 Java。源码接收实际退出 0。
3. 正式生成在物理 E 盘 `.work/feature-generation-7omtr2ay` 执行一次，九条命令全部退出 0，`installed=true` 仅表示生成 smali 已写入本地工程。报告 SHA256 `c9f469436488a3fafd1c8f83a1d1186197666f881da06d983035264c9513ad6d`，224 类与已审、已验证的 r2 候选逐字节相同。
4. `integrate.py bind` 实际退出 0，完整扫描 14,655 个 decoded 输入；相对 V227 只有 6 个生成类变化。累计 267 项允许变化、14 项历史保护输入及 5 处宿主覆盖合同通过，三处无关 dirty 摘要保持。元数据只改 release-plan 的允许变化摘要、生成绑定和 reviewed 状态，版本与描述不升级。
5. 最终定向核对实际源码集合、全部 224 类、候选与验证报告 pin、三处 dirty 及 release-plan 绑定，实际退出 0。集成收据 `INTEGRATION-RECEPTION.json` SHA256 `c29546a62562eb895a2e2e9d281a91fee8efbad637934f86f100083903284c96`；release-plan SHA256 `b88cc3c160eee1fb01a4df5be099ef73db9e3b475f33c205ce71fba072a75b91`，`reviewed=false`。
6. 最终生产接收经两轴独立定向核对，无新增 P1/P2。`review-production-spec.md` SHA256 `33655c222eb4413160124c3d55219b57018b7138b5e293aeedff23821c1ec3d3`；`review-production-standards.md` SHA256 `04eeaf7542cea34b02c955f892ecf6617ca01f08875b04b745c17ea025610a8f`。审查者核对正式、候选、验证汇编输入与生产的 224 类逐字节相同、唯一 Java/六类及历史前像、工具 pin 和最终收据，未重复完整 decoded 扫描。root 已完成的只读定向核对输出归档为 `FINAL-VERIFICATION.json`，SHA256 `3a38193bf4702dfa0fcc90586e4dc7394f7facc2016bb34ca0eef31f48430361`。

本轮未运行单元测试、合成媒体事件或播放控制，未出新 APK/AEP，未安装、导入、重启、提交、推送或发布。静态接入不能证明实车已修复；车2真实暂停持续保词、恢复播放及切歌边界仍须用新包自然运行验收。V227 旧成品、冻结声明与发行记录保持原样。
