# 车2空行与过渡 r2：F1暂停保留修订

2026-11-12。新独占候选已经实施并完成新字节的静态验证，等待53de独立复核。旧候选未接收，旧SEAL和4806项载荷保持不变；本修订不覆盖旧目录，不改生产、Git、设备或发行产物。没有实车通过声明。

## F1根因和修复

审查输入为 `inputs/review/PRESEAL-FINDINGS.md`，SHA256 `ff8ad7bc1607fa5e329f95418d78b27635cccca08c674eb2fa37c6a223428e60`。F1成立：合法rest成功提交后Host.present返回false，render将providerDocumentPresented置false；nativeWindow为空时，旧pauseDocumentAvailable拒绝同一有效providerDocument；同一已确认暂停样本超过5000ms后，retireHistoricalPause失败，原Run.close→Session.close→disconnect清除providerDocument。F1-BEFORE.json固定旧封存的静态可达链；未构造样本或运行应用。

新修订保持“rest不是当前唱词”合同。Host.present仍返回false，ExternalLyrics和带身份的frameDrawn零改动。仅在pauseDocumentAvailable中增加一项独立显示保留资格：当前有效session/Track/ingress和当前Host/View仍确实持有同一timed文档的当前rest索引。Host核disposed、attached、root/panel/empty可见门槛；identity.matches固定doc、实际session、Track和当前SelectionGuard.Stamp；View核同一identity/document、未retired、timed、rest、index与当前documentPositionNow一致、原行仍为空、本地/window可见/attached、非零尺寸。查询只读，无新状态或历史true缓存。

该资格只让原暂停退休继续走其全部既有门槛。retireHistoricalPause、pausedDocumentAt、retainedPause及submit/connect/disconnect/setPosition/clearTrack/render/displayDocument/documentPositionNow共11个方法体与旧封存逐字相等；确认暂停sample、真实observation时间、序列、位置、selection、连接、session、Track、ingress、lease、holder均未放宽。HistoricalLyricProvider与LyricProtocol完全沿用固定Owner基线。退休成功继续由原PausedDisplay持有同一文档，关闭原session；其后的原retainedPause每次继续验证，未恢复取词会话或刷新旧sample时钟。

REVISION-CHANGESET.json是相对旧封存的3个Java精确差异：McLyricEngine只替换pauseDocumentAvailable；LyricHost新增retainsRestDocument；SmallLyricView新增retainsRest。verify_pause_path.py严格还原比较证明没有这三处以外的源码修改。其余4个候选Java和全部7个导出/监控脚本与旧封存字节相等。CHANGESET.json给主线相对已集成Owner生产基线的完整7 Java+3 Python前像/后像SHA及补丁。

## 新字节验证

- `verification-final/REPORT.json`：45份完整feature源码、197类；8个真实宿主签名仅供编译，未入DEX。读取当前实际宿主11299类和真实SDK 6270类，ABI/寄存器/宽参数错误0、未解析继承成员0。
- API28 D8、API28汇编，197类严格完整执行定义回读一致；保留指令/寄存器/分支/字段/异常/注解，只忽略解析器物理start_line/end_line。最终DEX SHA256 `43b8177bf79dc91b880718b4c93707e570a29cc78b79c78f8c9d716fb44392f6`。全部编译源和实际宿主输入在验证前后保持，工具SHA可复查。
- `F1-AFTER.json`：新增同身份当前rest独立资格路径成立，11个既有方法体相等，其他候选文件相等，rest调用真实当前唱词确认仍为false，无新增保留latch。这里是源码/控制流静态核对，不是暂停行为运行测试。
- `evidence-final/REPORT.json`：延续原46个关键方法体相等、原0..51诊断阶段/原因/source映射及v6/v7不变。Owner历史3个真实文件10,124,673字节/902旧行，车2自然5个真实文件16,839,122字节/6,311旧行；每组16个原输出逐字节一致，共32个比对。新v8真实行0，未验证正向落盘或新schema实际解析。
- 修订新准备脚本第一次因重复复制既存support的保守断言中止，未覆盖文件；改为仅接受完全相等字节后继续，90项输入固定成功。没有以早期成功验证最终改动，最终仅以本目录 verification-final、evidence-final、F1-AFTER 为准。

旧封存所有4806载荷文件已重新核SHA，SEAL SHA `6ceb8c1b6cee11b756696ea0d53f23e48cff396dcb750a6882e779b90726c632` 保持。新候选只写本r2目录。无单元测试、合成歌词/播放sample/应用事件、应用执行、网络、设备、Git或完整APK/AEP构建。

## 待接收与实车

请53de按新SEAL绑定源码、编译和回读重新独审F1，以及原空行/180ms过渡/有界诊断全范围。作者已获主线明确授权直接共享审查材料；共享消息不代表审查通过。主线通过后才最小串行合入、统一生成、另行冻结和出完整包。

驻车自然出现内部历史供词的合法间奏/尾部rest且nativeWindow为空时，暂停并保持超过5秒：邻句应保持、中心无假高亮、无纵向/横向续滚；确认样本/selection/session/Track/位置任一真实失效仍清除。恢复、切源、换歌、detach/rebind、窗口隐藏和几何失败仍需自然画面与日志同窗验证。原两次request28/58是否同歌词未知，未修改搜索或宣称上游根因修复。

原空行、rest回执和过渡总体设计/边界见 `inputs/prior-seal/REPORT.md` 与 `PATH-COVERAGE.md`，本报告及新RESULT对F1与新验证字节的说明优先。
