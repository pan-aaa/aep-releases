# SR 位置/缓存最小观察候选

候选在本独占目录实现，等待主线审查；没有集成或完整出包。它解决下一次受权现场中“只有Java生命周期、没有几何与缓存权限信息”的缺口，不修复SR，不声称取得RT事件或完整场景像素。上一份机制分析与当前V217均未修改。

新增SrSurfacePositionDiagnostics，5个宿主的7个原方法插入只读hook，8个Throwable guard helper；宿主原寄存器声明和业务指令不改，移除12个标记块可恢复固定输入。原setOverridePage字段实际应用、fling收尾、show返回与原尺寸动画结束武装，onLayout仅取当前窗口第一次结果；两次已有preDraw/单次1秒清理/detach撤销。非UI入口不读View。搜索/父链/快照均有静态上限。

读取Java几何、公开转换/裁剪、Surface有效状态，以及9个白名单SurfaceView缓存字段。每字段只探测一次访问能力，失败后不重试、不exemption、不修改私有字段/Rect/位置事务，不调用OEM重发方法、requestLayout、invalidate、resume或显隐setter。访问拒绝和缺值分别编码，顺序快照可能部分失败；RT所有权缓存与RTLast不是RT事件、frame或最终事务。

TurnDiagnostics只增begin/commit接缝、entry与两个诊断计数字段。复用原16弱槽、4/s、burst16、4096共享尝试及原64队列/writer/sink。每进程16次/每owner2次/同时1窗口、最多8×128 long固定8KiB槽；提交后pending直到writer finally释放，因此最多1个该类entry在队列/执行，不复制第二份payload。最多16次新entry入队尝试，低于设计18次上限；不给额外预算，不保证原日志保留时长。

最终build-r3实际SDK/JDK17 javac、D8 minApi28、apktool2.12.1公共API隔离汇编与原reader两次readback已通过：13生成类+5宿主=18类，所有18类text稳定；组合全164方法/1237invoke静态检查无错误或未解析本地继承成员。另以最终实际编码针对全部生成方法与宿主变更方法复核86方法/649invoke/23布尔/492wide操作，174项自核通过，25原来源未漂移。每个新DEX独立校验SHA1/Adler32，未放宽reader；framework SHA1异常不纳入绕过或新增定义路线。前两轮结果与修正保留，最终以VERIFICATION.json为准。

新增sr_position_v1独立schema与离线读取接缝，原sr_display源IO模块保持逐字节一致；新parser沿用其受限本地文件读取、输出不覆盖、异常/截断/来源hash流程，按新32KiB payload约束设置36KiB物理行上限。明确没有真实正样本，没有导出器现场运行结论。

来源由INPUTS/SUPPLEMENT逐文件绑定；INTEGRATION.json列目标分区/方法/生成家族，不能整文件覆盖并行变化。未来接收须重核当时基线、按diff合入，并重新生成完整两个Java家族及更新主线当时授权元数据；本轮不改元数据。build-r1/r2/r3的真实命令/工具摘要及探索记录保留，不能把隔离DEX覆盖应用完整DEX。PLATFORM-ABI记录实际SDK公开签名读取，仍不等同OEM运行可调用性。

边界：没有ART、隐藏API权限、现场调度/开销/清理或车机像素验收。若缓存字段全部不可用，仍只有公开几何和权限拒绝证据；RenderNode/RT事件/BLAST实际提交需平台支持。没有offset逐帧、holder或framework callback hook，也没有强制刷新。所有缺失均应保留unknown；本候选不保证预算耗尽后的下一次故障仍被记录，不阻塞当前V217发行。

只读复核（不会构建、执行目标代码或改封存）：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-position-observer-candidate-20261110/finalize.py' audit
```

manifest与receipt仅是本地完整性记录，不是外部签名、设备认证或运行通过。
