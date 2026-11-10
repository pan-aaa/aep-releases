# SR 位置观察候选独立审查

**结论：暂不合入本观察候选。** Standards 无发现；Spec 有 1 个 P2（SRPOS-SPEC-001，未取得的页码/状态被编码成数值 -1）；Tools 在本次静态、严格读回和实际 CLI 范围内通过。封存完整性通过不代表语义审查通过。本结论不影响主会话已出包的 V217。

固定候选 `sr-position-observer-candidate-20261110`，SHA256.json 为 `34161ba0a45cb61d910d9f30739fdfd2257531bf6f20d4443d9b634ada47c922`。候选、生产、metadata 和原始日志均未修改。本审查没有设备操作、网络、Git、单元测试、重新编译、完整出包或伪造运行记录。

## 阻断项

`SrSurfacePositionDiagnostics.java:129` 将调用方给的页码/override/moving/finished 直接写入 scalar 3..6。show、尺寸动画结束和两次 preDraw 没有取得这些字段，却在 :44/:48/:277 传入 -1；无 mFlingRunnable 的 Card helper 也把 finished 设为 -1。导出器 :97 只把 Long.MIN_VALUE 转为 null，所以这些未取得值以普通数值 -1 导出。这与 SCHEMA:168–169、READING:11 的唯一缺失值约定不符。

应保留真实 Card 的有符号页值（包括合法 -1），同时让未取得字段按缺失协议编码，或明确字段可用性并一致归一导出。不能全局把所有 -1 变为 null。该发现来自真实源码、生成 smali 和导出器的数据流审查；没有制造新格式日志或声称动态复现。完整证据在 FINDINGS.json / FINDING-TRACE.json；发现已先交主会话。

## 已核对范围

- 449 个已列 payload（6,073,303 字节）完整一致，25 个来源快照与固定摘要、实际来源一致。固定副本的作者 finalize.py audit 实际退出 0，174 项自核通过。
- 独立静态检查 706 项通过；5 宿主、7 原方法、8 新 guard helper、12 可剥离块；剥离后原宿主和原 Java writer 恢复一致，原方法寄存器帧保持。
- 13 生成类、18 组合类；全类范围 164 方法 / 1237 invokes；新增家族及变更方法范围 86 方法 / 649 invokes / 23 boolean field operands / 492 wide operands。这里的静态工具不提供 ART 数据流证明。
- 实际 SDK jar 的 class 声明独立解析并沿继承链核对 53 个公开调用；SDK 缺失的 CarPropertyValue 五个方法另按真实 OEM smali 公共实例 ABI 核对。实际工具摘要一致；不以 stub 冒充 OEM 运行支持。
- 3 个封存 DEX 的文件长度、类数量、SHA1、Adler32 通过；使用未放宽的既有 reader，对实际 generated DEX 和 combined DEX 分别独立读回 13 / 18 类，与封存 smali 逐字节一致。未重新编译或汇编。
- UI 入口先拒绝非主线程；Card helper 在读取字段与 isMoving 前也有门控，isMoving 原方法仅读 moveDirection。回调捕获 Throwable，preDraw 返回 true；先解除 active 代次再做清理，撤销单次任务、preDraw 和 attach listener，并清除 weak owner/target/scope/observer。
- 单 8 KiB scalar 槽；pending 为 volatile，拒收入队时释放，原 worker finally 才释放已接受 payload；无第二份 payload 复制。最多 16 次武装、2/owner、同刻一个窗口，共用原 16 weak owner 槽、4/s、burst16、4096 attempts 和 64 队列。后台格式化和 sink 调用继续位于原 worker。
- 两次已有 preDraw 和一次 1000 ms 清理；无自重投递。9 个白名单私有缓存字段每个仅做一次访问探测，拒绝/缺失/类型不符/读取异常后关闭；不写 Field/Rect，不启用 exemption，不提交事务，不重发、不强刷。
- 新 31 headers / 128 scalar 格式与 writer 顺序一致；旧 sr_display IO 源逐字节保留，原 8192 字节物理行限制保持。新 payload 最大 32768 字节，独立新导出器物理行限制为 36864 字节；共享读取、行数、输出和来源摘要边界沿用受限 IO。

## 实际离线验收与失败记录

9 次实际 CLI 均符合预期：无参数、相对路径、重复输入、已有输出、输入输出别名被拒绝；缺失输入和目录输入报告部分扫描；一份已归档的真实 6008 字节旧 logcat 分别由新、旧工具读取，均完整扫描、0 观察，来源摘要保持。已有输出及原日志未变。旧日志被忽略只验证 CLI/IO 接缝，**不验证新 parser 的正样本或运行字段值**。

共有 15 个已录制命令记录（包括嵌套 CLI）：14 个符合当时预期，1 个初次 reviewer 副本执行失败。失败原因是作者 seal 的全局 basename 排除规则未直接列入 `inputs/mechanism/SEAL-RECEIPT.json`，初次只按列出的 449 payload 复制而缺少这个依赖。该文件由已封存 SUPPLEMENT.json 的精确摘要传递绑定；补充同字节依赖后固定工具退出 0。初次失败 stdout/stderr 和命令原样保留，未修改候选或其工具，不计为候选语义缺陷。15 个记录不包含最后封存命令本身。

## 能力缺口与合入边界

真实 sr_position 正样本为 **0**。没有运行验证 ART、隐藏 API 权限、UI 线程开销、实际 listener 清理、故障路径或像素。仅一次顺序读取，不具原子性；RTLast/ownership 是缓存，不是 RT callback、frame 或最终事务。end_ns 存在仅表示读取过程正常结束，不能表示所有字段可用。

候选未提供 offset 累计、holder callback、RT hook、完整父链、RenderNode animationMatrix 或 Surface/native layer 代次；最多搜索 64 View / 深度 8，计数 12 层、保存自身及两层父节点并显式 truncated。不能将 Java 坐标直接与其他坐标域缓存相减来定位根因，不能把各阶段认定为同代 native Surface，不能推断实际渲染。

早期 PLAN/机制设计中的较大 payload 和更广 hook 已由最终 INTERFACE-NOTES / SCHEMA / REPORT 明确收缩，本审查不把已声明缺失能力当作实现完成。早期正常事件可以耗尽 16 次预算，缺日志不表示没有事件；没有可靠补报或保留保证。

SRPOS-SPEC-001 处理并由主会话接收前，建议保持观察候选隔离。未来合入仍需复核届时生产前像，只按方法 diff 和完整 Java 家族生成，不得将隔离 DEX 覆盖完整应用 DEX。本候选始终是诊断能力，不能作为救机修复或 SR 恢复验收。
