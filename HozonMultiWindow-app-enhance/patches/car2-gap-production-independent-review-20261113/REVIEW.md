# Car2实际生产集成独立审查

2026-11-13，Asia/Shanghai。**本项生产集成接收，规范0项、规格0项；F1/P2、F2/P2关闭条件已准确落到生产。** 允许root接收、提交本项及继续后续最小融合。本结论只覆盖已固定的Car2歌词空行、过渡和暂停保留集成，不批准整版APK/AEP发行，不证明实车故障已消失。

## 固定证据与实际落点

入口为root `INTEGRATION-VERIFICATION.json`，SHA256 `440b8881947552d86611c77802a7c5e66049d46b2fd22c89fed3b006e7c30033`；其247项生产快照SHA256 `5b80996178be650193090f9369b072e274c9f147b48d5432362d9f86a611fbde`。统一生成report为 `.work/feature-generation-jp96nx70/report.json`，SHA256 `4277e91b8d70dc594d7dcea20b1f91dc45d3581d12aa5c16173d16560bbbeee4`；实际生产验证REPORT为 `1e524e50cfdf73b15691131a2076b3e0fe76ca6816b1962cf3e2d5fa8c1bfea0`。入口绑定的12份收据及候选、原审、Owner基线摘要均独立重算。

10份实际生产载荷逐项等于已接受r2候选及其MANIFEST，8份既有前像等于已接收Owner生产快照，2份新增文件在该快照中不存在；8份root实际差异原字节独立重建一致。实际合入为7 Java和3 Python，未按作者错误的capture新增行重放。

本审完整重算14711份生产输入，与已固定Owner的14706份比较：33项修改（6 Java、2脚本、25生成smali），5项新增（1 Java、1脚本、3生成smali），零删除、零意外差异。三新增类为LyricFrame、LyricFrame.Budget、OfflineMusicDiagnostics.FrameState。元数据、资源、SO、AndroidManifest及其余生产脚本保持；release-plan reviewed=false且原字节相同。

实际45份编译源摘要与已审作者45份输入逐项相等；197份class、生成smali、安装smali与验证汇编输入逐项核对。原194类完整保留，81份保留宿主未变，工具及生成脚本摘要正确，九条生成命令均退出0。验证驱动只替换已审Owner模板的生成入口绑定，未放宽SDK、宿主、汇编或读回断言。

五条实际验证命令均退出0；6270个SDK定义，SDK/实际宿主ABI errors与unresolvedInheritedMembers均为空。独立比较当前11302份宿主smali完整集合及摘要，与验证快照相同。197份实际DEX回读按当前生产严格canonical规则独立比较一致；只允许既有debug/标签/字段顺序与精确const数值拼写规范化，不丢弃指令、寄存器或range。DEX长度、SHA1、Adler32与类集合亦核对，SHA256为 `43b8177bf79dc91b880718b4c93707e570a29cc78b79c78f8c9d716fb44392f6`，等于已审作者最终DEX。

两组既存真实日志共8文件、26963795字节重核；root四条实际导出命令均退出0。两组各18份事件/v8输出及2份健康输出，共40文件的精确集合和字节摘要与封存候选相同。两组新v8记录、invalid、truncated、skipped均0，input_errors为空。旧日志兼容通过不证明新v8运行正样本。

## Standards（规范）

**0项发现。** 权威Java、统一生成、实际生产与实际DEX读回链条一致；完整基线差异仅落在本项交付及生成范围内。64组原审源码锚点在真实生产重新定位一致。

v8阶段52–56保持，原v6搜索与v7 Owner阶段和方法未改。数字字段不写歌词、候选ID、歌词hash或账号；仍复用128队列、8个health保留槽及既有轮转、退避、失败和里程碑预算。每host的普通帧事件共用1000ms两条预算并为draw留位，accepted/closed每身份一次；计数不作为全局无损证明。导出继续严格字段、原因、源映射、整数和合法封装，并限制32文件、40MB、8192行、2048字节单行。

F2关闭以固定de22 PREPARATION为条件。本次APPLICATION确实逐项使用该收据，capture前像为既有Owner版本 `f160e336a20f5642b3cb163a59244a1871239d7c5da633dd3c860f81b75914cc`，后像为 `10c9a50214916bb1a30f849ec6fd1dce4eab34769c59c393b78d1b72653fdd17`；差异只追加v8接线，Owner既有监控保留。作者原错误清单和原封存没有被改写。

## Spec（规格）

**0项发现。** 实际源码与已审r2一致：timed空行保留原始索引、时间和同文档邻句，空中心无假高亮；前奏与无效状态路径保持。frame仍使用真实document、session/Request、Track、Stamp身份；旧Request关闭和显示失效继续撤销。

F1的实际第三项暂停资格只在当前可见、未退休、同session/Track/ingress及原索引的rest文档成立。未新增历史true锁存，未放宽原sample年龄、时钟、lease或selection。Host.present rest仍返回false，唯一真实frameDrawn调用继续排除rest、空词及rest相关过渡。原暂停和会话清理路径保持，静态资格修复不替代暂停超过5秒的运行验证。

180ms过渡仍要求同身份、连续可信前进、playing及相邻递增索引；暂停、seek/回退、身份/状态/几何变化取消并定格目标。快速换行归并当前插值，不新增动画队列；32ms回调共享、可取消，隐藏、detach、clear、dispose和几何变化均处理。实际边缘连续性、首尾像素及流畅度仍待自然实车验证。

## 接收条件和未证范围

允许root按本审固定生产快照接收/提交本项，再进行已授权的最小融合；融合后仍需统一生成、实际生产验证、最终发行审查、元数据和新冻结以及唯一builder完整构建验包。当前V2.0.22/旧生成引用与reviewed=false属于准备态，不能用于直接声称下一整版已批准。旧V222成品及冻结保持。

包更新恢复核心和独立身份导出器、跨应用/OEM、车1搜索问题、NUL根因、严格原生供词和QQ权限均未因本审接收关闭。真实v8正向落盘、暂停保留、大小卡/主题/重建、request28/58是否同歌词仍未证。

本审仅写本目录，未操作生产/元数据/Git/作者或旧封存，未运行应用、单元测试、合成样本、设备/网络、编译/汇编或完整包。初次审计最后一步的旧证据路径映射错误已修正，原失败记录保留；最终判断以修正后的完整成功审计及封存为准。
