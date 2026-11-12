# 验证分层

| 项目 | 状态 | 证据与限度 |
|---|---|---|
| 固定当前 r3 前像 | 完成 | baseline/INPUTS.json，362 文件复制前后 SHA 相同；44 Java，Owner 固定 SHA |
| 基线生成与当前 smali 一致 | 完成 | 44 源194类；194个输出字节摘要逐一匹配冻结生产 inventory |
| 候选真实 SDK javac | 完成 | hash pinned Android36.1 android.jar；全部44源；不是用自编 Android stub 替代 SDK |
| D8 | 完成 | 全部 class 输入，min-api28，194类；compile-only stubs 未进入 DEX |
| 配置的8个宿主 compile-only ABI | 完成 | 实际宿主 smali 哈希、类名、声明方法/字段检查；smali_static_checks 覆盖其直接引用 |
| 候选 DEX 反汇编/类型闭包/静态检查 | 完成 | RuntimeDex Opcodes(28,-1)，javac→DEX→反汇编类闭包，0 unresolved，0静态错误 |
| 隔离输出安装后读回 | 完成 | 194个 target/decoded 文件逐个 SHA 与生成报告匹配，仅候选副本 |
| StrictAppOwner 源码保留 | 完成 | StrictOwner 自身不变；5个改动文件旧调用按序精确相同；全局 read 方法体不变 |
| 独立 SDK 成员/继承层级解析专项 | **未执行** | javac成功不替代最终 smali 对真实 SDK 成员的专项核对 |
| 完整宿主/反射 ABI 专项 | **未执行** | 已声明8个宿主合同之外的反射路径不能由闭包推导已通过 |
| API28 strict readback 专项 | **未执行** | D8 min-api28 与 Opcodes28读回已做；未运行主线独立 strict readback 专项，不等同设备 verifier |
| 原车 V221/original.apk 选定类读回 | 完成 | 实际APK hash pin后直接读DEX；V22145类+OEM追加33类，original19类+追加14类 |
| music_identity 导出器 | 部分完成 | Python语法通过；真实既有F10零新schema行/零拒绝；无候选运行正样本，不声称端到端通过 |
| 单元测试 | 未运行 | 当前授权明确不做 |
| 完整APK/签名/安装/实车 | **未执行** | 未做设备命令、重启、点击或播放器控制 |
| 主线Car2融合45源197类验证 | 由root完成 | 本隔离候选只验证固定44/194；禁止拷旧metadata或整片194类覆盖主线 |

完整命令、工具哈希、源码哈希和生成报告见 baseline/feature-generation-report.json、validation/feature-generation-report.json。历史失败均保留于 validation/generation-attempts.json；最终通过时 inputsUnchanged=true。
