# 接缝核对与实现收敛

现有固定 TurnDiagnostics Java SHA256 `d7f7fbe35a670bb0286903d231026f9e40978b78b1ba39f439666f6625891109` 与 V217 接收摘要一致。原 writer、SR slot、credit/attempts 都是私有成员；不能在新类另起队列绕过它们。候选将对该 Java 加独立 begin/commit seam，沿用同一 SrStore lock/16弱槽/4每秒/突发16/4096 attempts 与原 writer。原 sr_display 方法和其 schema 保留原文。

原合同的“单固定 ring + 不可变排队 entry”若直接复制 ring，会突破单槽含义。实现收敛为：固定一个128×8 long槽（8KiB，低于原16KiB上限）；提交后保持 pending，writer 在 finally 释放前不再武装新操作或改该槽。最多一个新entry排队/执行，拒绝立即释放；因此不需要第二份payload或独立线程。每次仍最多8快照，所有catch/detach/超时清理路径均须验证。

应用侧不生产 RT 事件，原合同中的两个可选 RT/事务阶段留空。字段能力会随每条position记录以固定枚举带出，不另造capability/预算伪运行行，因此新入队尝试最多16，低于原18上限。pending时只计丢弃，不读View；不改既有sr_display导出器8KiB行上限，新增 sr_position_v1 专用离线读取接缝接受有严格32KiB上限的新格式，原schema不放宽。

待实际核验：SDK编译/生成指令API、宿主可见性、读一次权限探测、两次preDraw/单次清理及弱引用释放。缓存拒绝将是正常unavailable，平台RT callback内层缺失仍不绕过；不承诺下一次一定取得私有缓存，公开几何与拒绝事实也必须能落盘。
