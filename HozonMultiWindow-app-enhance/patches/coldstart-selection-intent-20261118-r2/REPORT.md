# 冷启动选源/顺序意图保护：r2 独立静态候选

2026-11-18。主线已认可设计方向，本 **r2** 目录交 root 双轴独审和集成；本 worker 未应用生产改动。当前交付包括 DESIGN.md、五文件源码后像、精确 candidate.diff、原始前像、31 个固定输入、静态检查脚本及结果。车1在本任务收到的最后取证结论仍运行 V223，V225 和今天的源码修改尚无本候选运行证据。

r1 仅历史，不作为可接受候选。收到冻结要求后，已将当时 r1 全部 20 文件/313204 字节和观测文件时间逐字保全；当前可取得 r1 seal SHA256 为 `233c5a31b31bd93beff5e798d6f4b625b8bcf1b2026cbd988a45b19d04c7ab19`。较早 r1 的 SEAL/VERIFY/RESULT 曾被检查脚本刷新，首轮原字节及准确时间无法补回，不冒充完整保全。R1-AUDIT.md、R1_HISTORY.json、history/r1-current/ 和 R1_R2_TRANSITION.json 明确接收边界、现存原件和完整可取得的前后摘要。r2 候选源码/diff 与捕获时 r1 当前版本逐字相同；r2 的元数据、工具和报告另行修订，最后才创建一次 seal。

## 基线与范围

- root 声明 HEAD：`0bcf341563d84ad79a576a89b377c23f198d4e15`。本 worker 没有运行 Git 或改动索引。
- SourceDirectory 采用 **已由 root 应用的 C01 r2** 前像，SHA256 `cf6cfb2bae53e21933bd1adf74be2579036016b5e820c79ae4869c20dcec5a14`、14536 字节。候选的 `members()` 全方法、`membership()` 入口/外部成员分支与此基线逐字相同；按 root 追加授权只增量改变其 OEM 保存声明分支，见下文。
- C01 之前原 target 前像也固定于 INPUTS.json：`coldstart-closeout-20261118-r2/before/SourceDirectory.java`，SHA256 `55aee1a4c3a33806f8818915997fe8e0d000da47312c8a454e50903055bb2511`、14246 字节。它只用于溯源，不能作为本补丁的应用前像。
- 第一次捕获命令因 target 不再等于旧 14246 字节输入而退出 1，没有生成前像/候选/输入清单。随后收到 root 的 C01 apply 回执，并核对 APPLICATION.json；重新捕获以当前 r2 为前像，退出 0。这是已确认的协调变更，不是被忽略的漂移。
- 另外三个现存文件逐字固定当前生产前像：SourceRuntime.java、FollowDiagnostics.java、scripts/f10_contract.py；新增 scripts/export_selection_intent.py。不修改原宿主 smali。
- 所有本 worker 写入均在本独占目录；没有生产 target/scripts/metadata/out、共享日志、其他 worker 目录、Git、ADB 或网络写入。

## 根因和完整写入链

`SourceAvailability.inspect()` 的 installed=false 包含当前用户不可见和读取异常，不能作为用户撤销意图或确认卸载。C01 r2 保留这种情况下的 managed_apps_v2 原行，并保住旧 signer 与目录 Entry 的成员绑定，但未保护 ORDER/SELECTED。

1. `SourceDirectory.merge()` 经过 available、实际 members 和 OEM 声明构造运行 keys，然后原代码 `save(c,keys)` 无条件用这个投影替换 `ordered_keys`。暂不可见的包被永久移出顺序，即使成员行已被 r2 保留。
2. `SourceRuntime.directoryChanged()` 在当前项不在运行 keys 时选择第一项 fallback；`restoreSelection()` 再调用通用 persist，把 fallback 同时写入 `selected_key` 和 ORDER。
3. `restoredId()` 先尝试历史项，失败就接受宿主 mode 或第一项，不能区分首次使用、明确空选择和仍待恢复的历史选择。后续 merge 只检查当前 fallback 仍在列表，也不会主动回到旧历史选择。

原通用 `SourceDirectory.persist()` 在 Java 只有三处调用：beforeSelect（真实显式选源）、followSelection（已满足原自动跟随门）、restoreSelection（被动恢复）。宿主 `SoundIconViewHelper.initSoundIconView` 通过 restoredId → restoreSelection → showCurIcon 恢复；列表图标真实点击先把 bean 移到首位，再 beforeSelect 和 onPageSelect。`showCurIcon` 也会把 bean 移到首位，但只写独立 OEM 兼容 JSON。未发现拖动排序入口。

宿主 `sound.mode.sp_1.0` 的 legacy JSON 经 legacyJson 只保存 OEM，不保存动态 ui handle。MediaManager.setCurrentMode 写原 OEM mode，保持原入口。它们不直接写本任务的 music_sources_v1；本候选也不把它们升级为保存选源的授权。

## 取舍与实现

仅删除 restoreSelection 的 persist 不够：merge 仍删 ORDER，后续有效 fallback 仍挡住历史项恢复。保留不可用 bean 又会改变“实际列表就是实际成员”的既有合同。本候选将保存声明/顺序与运行投影分开；新集合只管理意图，不授予运行成员、身份或会话权限。

### 顺序

`declared()` 读取 OEM 保存声明和 managed_apps_v2 原保存包名，包括尚不能恢复 Catalog 的包；不查询 PM、注册 Entry 或调用 membership。`orderedIntent()` 保留原 ORDER 中仍有保存声明的 key，再追加新声明。merge 仍经原 add/available 和 C01 members 构建运行 beans，但保存完整 intent。

真实选源或已合格自动跟随只把选中 key 移到完整保存顺序首位，其余项保持相对顺序。例：保存 `[A,B,C]`，A 暂不可见，运行 `[B,C]`，保存仍 `[A,B,C]`；真实选择 C 后保存 `[C,A,B]`，A 恢复后也不会盖掉 C。这里是源码控制流推导，没有运行合成用例。

明确移除使原 MEMBERS/OEM 声明删除该 key，orderedIntent 才将它移出保存顺序。没有从 PM 失败推断移除。原数据已经缺失或畸形时，本候选不能凭旧 key 创造加入声明，也不能恢复此前版本已丢失的顺序。

root 追加指出的同类入口已纳入：C01 r2 `membership()` OEM 分支原先从 `current=actual(helper)` 遍历重建 nativeKeys。原厂网易保存为已加入、但 hasNetEaseSource=false 时，真实 Add/Remove 另一 OEM 会写回不含网易的 OEM_MEMBERS，后续 merge 再无法恢复。这与 ORDER 覆盖同为“运行投影反写持久声明”。候选从已存在 OEM_MEMBERS 的保存 key 声明开始，仅对本次 entry 做 add/remove；只有首次没有此键才沿原 actual 初始化。未查询当前可用性筛掉旧 key，未恢复明确移除项，也未改 C01 外部成员分支的任何字节。这是用户追加范围，非静默改动成员修补。

### 选择与权限

`persist(helper,id,origin)` 仅允许 EXPLICIT 或 AUTOMATIC，检查选中 key 确实在实际 iconList 和保存声明中；空选择只允许 EXPLICIT。beforeSelect/followSelection 是其仅有两个调用方，沿用原严格门，未新增自动跟随来源。ORDER、SELECTED、签名伴随字段通过同一 Editor.apply 更新；这是内存偏好变更及异步写入请求，不保证已经落盘。

`restoreSelection` 完全移除持久化调用；运行变更仍仅以 RESTORED 交给 Owner。同一 selectionEpoch/key 的再绑定沿原 Owner 规则保持既有 origin 和不可变身份锚点；失去实际成员后再恢复不会重新获得旧 EXPLICIT 权限。close Browser、清 seek/旧 token/显式恢复锚点、歌词失效和 UI 准备保持原代码。

`directoryChanged` 先发布实际成员集，再经 restoredId 解析当前保存意图并调用被动恢复。解析规则：

| 保存状态 | 运行行为 | 保存行为 |
| --- | --- | --- |
| SELECTED 键从未存在 | 保留实际当前项，或沿宿主真实 mode/原列表 fallback 初始化，origin=RESTORED | 不将 fallback 写成保存选择。merge 仍可保存完整顺序。 |
| SELECTED 存在且为空 | 运行 0，等待选择 | 始终保持空，不被 merge 改成第一项。 |
| 非空 key 有声明、签名绑定且实际可用 | 选择该实际 Entry，origin=RESTORED | 保留原意图。原身份/唯一 token/播放确认门另行决定能否观察。 |
| 非空 key 有声明，但 Catalog 未恢复或当前不可用 | 运行 0；不命名其他项为当前播放 | key、签名和顺序保留。 |
| 非空 key 有声明，但签名绑定缺失、歧义或不匹配 | 运行 0 | 保留旧绑定；不从已安装身份重新绑定。 |
| 保存声明已无该 key，包括真实明确移除 | 运行 0 | 清 SELECTED 和签名绑定，ORDER 同时由声明收敛；以后重加不恢复被移除的旧选择。 |
| 真实用户选 B，或原严格门已合格自动跟随 B | 原真实路径提交 B | 原子替换保存选择/签名并移动 B 到保存顺序首位；旧 A 不再是恢复目标。 |
| 真实空选择回调，运行本来已为 0 | 仍执行 beforeSelect(0)，沿原显式选择失效流程 | 明确提交 SELECTED=""，淘汰正在等待的 A。 |

最后一项需要一个独立小修：原 selectExternal(...,next=0) 在 emptySelected=true 时跳过 beforeSelect。现在真实回调始终提交空选择，避免等待中的旧 A 后来复活。初始化 listener 已改走 restoreCardSelection，精确调用点见已固定宿主 smali，不会因此被当作用户选择。未新增“清空”按钮，也未假设现有 UI 一定能产生 0 回调。

### 最小签名伴随字段

新增偏好 `selected_identity_v1`，外部选源保存 JSON 数组 `[stableKey, signerSha256]`，空选择/OEM 为 `[]`。key 必须一起保存，避免把旧签名错误套给另一个 key。无需持久化 uiId、UID、token、安装时间或 EXPLICIT/AUTOMATIC 权限；原运行身份合同保持。

必要性：仅存包名 key 时，旧 A 暂不可见 → picker 发现同包 B → C01 正确阻止继承 A 成员 → 用户真实 Add B 后，单独的 selected_key 仍不能区分旧 A 的选源与新 B。Add 授予成员资格，并不单独授予 B 继承旧 A 选源。新字段让这两项授权保持独立。

旧记录迁移在 merge 调用 members **之前**，只读取该 key 原保存成员行。单一非空 signer 可迁移；多个不同 signer、缺 signer 或无行写不可恢复的空 signer 绑定，保持等待。已存在的伴随字段不被被动刷新；若 key 不一致、字段畸形或 signer 空，仍等待真实选源/合格自动跟随替换。两个固定来源也沿保存行与固定 Catalog 精确比较，不从 Found/PM 补签名。

首次引入此字段只能绑定当前保存成员合同，不能重建此前已被旧版本替换/丢失的历史签名。已有多个不同身份历史行的复杂迁移不在本候选中；不选择其中任意一个。显式 Add 可收敛成员行，但不会更新旧选源绑定；新的真实选源/合格自动跟随才能更新该绑定。

### 恢复入口和不变的安全边界

等待状态不增加调度。恢复仅依赖原 helper 初始化/重建、卡片 reattach、attached 卡片真实包广播、真实网易设置 observer 和真实成员操作所触发的 merge；初始化紧随 merge 的 restoredId 调用也仍是原接缝。可见性恢复本身不保证立刻触发，因此不能承诺无事件时自动立即恢复。

C01 r2 的保留 null 行、签名等值检查、外部真实 Add 签名替换/安装失败提前退出、外部真实 Remove 全包清除保持原样；仅 OEM 成员分支新增上述保存声明保护。available/add/joined、Catalog 固定身份与进程内注册规则、knownSigner、UID/安装代际、权限、唯一 token、播放确认、租约、旧 callback/歌词代际均不放宽。UNKNOWN 不变为 NONE；暂不可见或真实卸载都只是没有当前运行成员，保存声明由 C01 保留，直到真实移除。无发播放/暂停命令的新增被动调用、无拉起应用、无焦点探测、无强行刷新 Settings 或后台 merge。

## 新诊断与导出

music_intent v1 复用 FollowDiagnostics 既有单 worker、16 条有界队列和 F10 writer，没有新线程或文件。固定 80 个计数/时间槽；同 event/result/selection/connection/next 的重复至少 5 秒一行，新代际可立即记录，另外全局每 10 秒最多 24 行。count/suppressed 饱和，dropped 是共享队列累计丢失数。最终 F10 沿既有两卷、每卷 10MB 上限，写入恢复后缀由 f10_contract 严格处理。缺行不能证明没有操作。

字段全为数字：`v pid mono_ms event result desired next selected selection connection card order visible suspended count suppressed dropped`。三个 source 字段允许原有负进程内 ui handle；未知 desired=0，不能据此命名包。其余字段非负，pid/count>0。event=4 不采样目录计数，order/visible/suspended 的 0 是未采样。没有曲名、歌词、包名、签名、token、账号、VIN 或异常消息正文。

| event | result | 证明范围 |
| --- | --- | --- |
| 1 merge 投影 | 0 | intent/visible/suspended 计数，合并顺序保护路径曾执行。 |
| 2 保存意图解析 | 1 无历史、2 空、3 当前可见、4 暂不可用、5 绑定不可恢复、6 声明已无该项 | 解析决定和 next，不是会话成功。4 不细分卸载与当前不可见。 |
| 3 真实提交 | 7 显式 apply 返回、8 自动 apply 返回、9 实际成员/声明不满足而拒写 | 已进入允许提交的原真实路径；7/8 不等于磁盘落盘、媒体连接或播放。 |
| 4 被动应用 | 10 同 id、11 改变 id、12 helper lease 失效 | 运行选择路径及 selection/connection；不表示身份通过或 Browser 连接成功。 |

`candidate/scripts/export_selection_intent.py` 与候选 f10_contract.py 一起集成。后者只增加 music_intent tag，其余 envelope/恢复后缀/有界读取逻辑逐字保持。新 exporter 拒绝字段缺失/重复、非规范数字、未知 event/result 配对、非法域或时间/F10 后缀，复用原 32 输入参数、16 文件、40MB、200000 物理行、4096B 单行、4096 结果和 4MB 输出预算；只写显式且不存在的 --output，partial/rejected/omitted 一并输出。

未来在主线集成、取得真实本地 F10 文件后，可执行（本 worker 未执行）：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/export_selection_intent.py' '<真实本地F10文件>' --output '<不存在的本地JSON结果>'
```

原 capture_music_monitor/offline_music_export 的双 tag 路线不会提供新 tag 的专用解析；需要取得完整现有 F10 文件，再显式运行本 exporter。本候选不改抓取脚本，也未把旧零行导出当正样本。新 tag 真实样本为 0，写入/限流/导出均只有静态合同核对，须装车后验证。通用 Owner/Browser 日志只辅助关联，不充当本意图恢复的独立证明。

## 静态验证及交付

r1 的早期静态运行摘要及其缺失原件见 R1-AUDIT.md，不能充 r2 最终证据。r2 检查器重新核验 31 个固定输入、五候选路径和精确 diff、C01 members 全方法及 membership 外部逻辑、原 add/available 和其他未列方法；SourceRuntime 精确五个方法变化，persist 只有两处真实调用，restoreSelection 无偏好写入；FollowDiagnostics 只新增 intent 方法及有限状态；候选/工具 Python 仅 ast.parse，未执行 exporter 或 app。另逐字核验 r1 现存原件/历史快照及最后写入时间。最终真实退出码/检查项以本 r2 VERIFY.json 为准。

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/coldstart-selection-intent-20261118-r2/inspect_candidate.py' --seal
```

未封存时检查器可写本 r2 VERIFY.json、RESULT.json、SCOPE.json、R1_R2_TRANSITION.json；只有显式 --seal 才以排他方式创建一次 SEAL.json。SEAL 已存在时同一命令只读核验，不更新任何文件；新增/删除/改变文件均失败。不会刷新已封存结果、更新输入 pin、改候选或重新接受变化的前像；后续修改必须新建 r3。SCOPE.json 列五文件、逐 Java 方法范围、C01 不变边界及内部 persist ABI 增量。prepare_candidate.py 保存精确文本替换函数；其构造入口拒绝覆盖已捕获目录。export_selection_intent.py 顶层文件是新增 exporter 的逐字模板，实际集成路径仍以 candidate/scripts 内文件为准。

主线应先核对五个现存/新增路径和固定前像，审阅新字段及行为选择，再应用 candidate.diff 或对应后像。SourceDirectory 前像是 r2，不能再叠加旧 C01 diff。两个 Java 类的 persist 描述符由 `(Object,int)` 改为 `(Object,int,int)`，必须一起重新生成作者 Java，不能只替换 Directory 的生成 smali；原宿主 restoredId/restoreSelection 对外描述符保持。按主线唯一入口完成生成、实际宿主 ABI/最终包回读和真实场景验收。

明确待主线审定的行为跨度：不可用历史选择运行 0；明确移除后清空而不挑第一项；新 selected_identity_v1 及保守迁移；真实空回调即使运行已空仍提交；首次无 SELECTED 仍允许原宿主 fallback，但不把它自动保存。保留旧意图意味着同签名重新可用后仍可能在真实 merge 恢复；这是主线已认可的暂停意图语义，不把卸载当隐式用户 Remove。

本轮没有 Java 编译、特性生成、smali 汇编、完整 APK/AEP 构建、单元测试、合成事件、应用模拟、exporter 运行、设备操作或网络请求。静态候选不能证明现场故障由此链造成，也不能证明功能已修复。尚需授权实车验证：自然冷启动可见/暂不可见后真实 merge、等待时新选 B/空选择、等待时严格自动跟随 B、明确移除/重加、同签名恢复/同包换签拒绝、OEM source8 真实设置变化及网易不可见时操作另一 OEM 保留声明、A→B→A 无旧词/旧 token 残留，以及新 tag 落盘与专用导出。
