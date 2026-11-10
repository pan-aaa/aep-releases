# 顺序双轴及工具覆盖

| 检查 | 证据 | 结论 / 边界 |
|---|---|---|
| Standards：隔离、可剥离、原代码保持 | EDITS、原/candidate 宿主、独立 STATIC-REVIEW | 0 findings；7 原方法寄存器帧保持，12 块可剥离 |
| Spec：最终范围和字段含义 | REPORT、PLAN、INTERFACE-NOTES、SCHEMA、READING、REVIEW-NOTES、INTEGRATION、真实 Java/smali/exporter | 1 P2 SRPOS-SPEC-001；未取得页码/状态不能以普通 -1 导出 |
| UI 与 Throwable | Java 六个入口、Window 四回调、8 宿主 helper、生成 catch 范围 | 静态门控及隔离存在；未作运行故障注入 |
| 重叠、单槽、拒收、worker finally | observe / finish / commit / entry / release 的 Java 与编码结果 | 单 pending 原 payload；拒收释放；volatile 发布；无运行并发证明 |
| 清理、detach、重入 | active 先清空，安装后代次核对，removeCallbacks/listeners，weak clear | 清理路径和回调惰性静态可达；无设备清理验收 |
| 预算、队列、原日志 | SrStore / SrSlot / State / 原 Java 剥离 | 不扩大原队列/worker，16 operations / 2 owner / 16 slots / 4/s / burst16 / attempts4096 |
| 私有缓存读取 | 9 field whitelist、cap 状态与 read、生成方法 | 一次探测，失败永久 unavailable；无运行授权可用性证明 |
| 源码和编译产物 | 固定 BUILD-SOURCES / COMMANDS / class / DEX / tools | 来源与工具摘要匹配，封存编译证据消费；不重新编译 |
| SDK 与 OEM | 实际 SDK class reader、实际 CarPropertyValue smali | 53 SDK + 5 OEM；无 stub 替代 OEM / ART 保证 |
| 实际严格 readback | 新运行 RuntimeDex，13 与 18 类输出 | 完全同字节；reader 未放宽 |
| 离线工具和原接缝 | 31 headers / 128 slots、新旧 IO 字节、9 CLI | 原 8KiB不变，新36KiB；0 新格式正样本 |
| 截断、非原子、身份和根因 | 最终文档、sample / parent / find | 公开几何/缓存可读不等于根因；RT/事务/像素/Surface代次缺失 |

没有并行代理或新聊天；Standards 与 Spec 在本会话顺序完成。Tools 范围为真实只读输入、静态检查、严格 DEX 读取和 CLI，不能扩展为运行恢复结论。
