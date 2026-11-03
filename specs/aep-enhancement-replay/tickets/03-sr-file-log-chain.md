---
wayfinder:task
Status:closed
---

# SR 落盘链重建（F1）

## 问题（Question）

在新基线上重建 SR 感知数据的文件落盘链：每帧直调入口、1Hz 节流、分卷与清理、广播总闸——并把功能链与调试链（env_log/printLog）彻底解绑。

Blocked by: 00 基线身份与接缝类核对；01 路测控制模块移植（roadtest 包）（`sSrFileLogOn` 总闸字段宿主）

## EP32 配方（经验手册 §2，证据 `evidence/methods/EnvironmentData.md`、`SrUnityHelper.md`）

- `EnvironmentData` 新增 5 方法：`sSrFrameTick()V`（实例，`.registers 4` 单类型）、`logSRFull()V`（1406 units 全量导出）、`sAppendSR(Ljava/lang/String;)V`、`sResolveLogPath()Ljava/lang/String;`、`sCleanupSR()V`。
- 接线：`SrUnityHelper.sendSRData` 在 `setEnvironmentData` 之后直调 `sSrFrameTick`（iget-object mEnvironmentData + invoke-virtual），中间不得出现 `printLog/isEnvLogEnable`。
- 节流：`sSrFrameCnt % 20 == 0 → logSRFull`；`printLanes/printDynamicObjs/printStaticObjs/printSRLineObjs` 各 +6 units 把同文本 `sAppendSR` 追加进文件。
- 参数：路径 `/sdcard/Download/sr/log/sr_full_log_YYYY-MM-DD-HHmm.txt`；>5,000,000 B 换带秒新卷；每 600 次追加触发清理 7 天（604,800,000 ms）前文件；总闸 `RoadTestReceiver.sSrFileLogOn`（`srlog_on/off` 广播控制，默认关）。

## 版本契约（不得照抄）

- 系统路径 `/sdcard/Download/sr/log/`；`print*` 四方法描述符与寄存器布局（随基线漂移，按 00 对照表重写 hook）；`IDT_ADAS_Dataproperties_Struct` 结构。

## 验收

- 静态调用链 `sendSRData→sSrFrameTick→logSRFull→print*→sAppendSR` 闭合且与调试链无交叠；
- 新方法反汇编寄存器类型单一、无 VerifyError 风险模式；
- stock DEX 中新方法名 0 命中、enhanced 逐一命中。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

调用链 sendSRData→sSrFrameTick→logSRFull→print*→sAppendSR 闭合（与参照一致）；stock 新方法 0 命中；寄存器单类型（dexdump 通过，APK 正常产出）。
