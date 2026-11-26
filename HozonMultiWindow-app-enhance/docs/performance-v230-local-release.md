# V2.0.30 本地性能修补包

状态：本地签名APK、AEP、独立最终验包及正式接收均通过；尚未实车验证。

用户授权：按建议推进日志阻塞修补、有限诊断和本地打包。本次不安装、不导入、不执行 ADB 或车机控制、不重启、不跑单元测试，不提交、推送或发布。

## 本版处理的问题

复用既有 V2.0.29 审计及人工拷回 trace 的分析，没有重复大规模扫描。原 trace 实际覆盖 2026-11-21 12:26:04.546–12:31:45.789，存在约3.44MiB覆盖丢失；TTL 600s 不等于完整600秒证据。12:30:24 附近 RoadTestLog 公共类锁让 ADAS 线程等待834.466ms、主线程等待623.541ms，这是已确认的阻塞贡献因素。既有分析见 `E:/muwindown/.work/full-performance-diagnosis-20261121/complete-trace-analysis/REPORT-123024.md`。

将路径检查、跨进程文件锁、轮转和追加写入移至一个后台 RoadLogWriter，业务日志入口只尝试有界入队。生产者不等待队列锁，不回退到调用线程写盘；短内存状态锁保留。队列最多128项、字符串保守计费预算1MiB，每进程每秒最多接收256项；忙、满、超速和错误分别计数。异步返回不承诺落盘，退出可丢尾部。

保留原路径防护、跨进程tryLock、最多两卷/每卷10,000,000B、旧卷白名单和结构化日志格式。新增 `perf_health` 约每5秒尝试记录日志入口、写线程、SR回调/worker/桥调用、NNP/Pilot状态通知边界，以及丢失/截断/失败信息。没有新增可点击的诊断开关。

这是日志锁阻塞修补与后续诊断包，尚未证明全部 SR/Unity 卡顿或图标迟滞已解决。桥调用返回不是 Unity 消费或上屏确认。诊断本身开销、慢盘/多进程/轮转/生命周期、现场卡顿改善和实际帧表现均待验证。

## 本地成品

增强修订 V2.0.30，产品标签仍为 V1.3.1；适用哪吒 L（EP32）、系统05.33.33。构建 ID：`multiwindow-05.33.33-20261121-150920717`。作者、增强身份、VIN激活模式与兼容条件延续原版。

| 成品 | 字节 | SHA-256 |
| --- | ---: | --- |
| [AEP](<E:/muwindown/HozonMultiWindow-app-enhance/out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1121-1509.aep>) | 207508776 | `7f66ae3c98c1aea653608b81d033cff909193d1249da77aa6cde082f100f691f` |
| [APK](E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261121-150920717.apk) | 207480838 | `998cbcfb511d38f2986598f82a3c25b3e4e978e8d9fa01c253a312a4cf2bc1b8` |

AEP 路径为 `E:/muwindown/HozonMultiWindow-app-enhance/out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1121-1509.aep`。

## 验证与后续

源码与实际集成已独立审查，无剩余P1/P2；嵌套worker计时和最终四产物摘要绑定的审查问题已修正。日志5类二次生成全部逐字节一致；功能52源/229类、九条命令退出0，编译桩未进入DEX，静态引用错误为空。相对V2.0.29的decoded输入只改8项：日志3类、NavCollector2类、宿主3类；累计历史基线及其原像保留。

唯一完整入口 `scripts/build_release.py` 本轮只调用一次，build/final/entry退出码均为0，冻结输入前后相同。最终APK重新提取通过，229功能类、5日志类及静态引用检查通过；签名、16KiB对齐、运行库、原厂SO、AEP创建自检与独立structure检查通过。未做AEP full信封解密或设备运行验收。

与紧邻V2.0.29比较，3111个ZIP条目无增删，3106项内容相同；只改变classes2.dex、classes3.dex与三项签名。Manifest、资源、assets、原厂SO和运行库内容保持。四件实际成品的摘要/大小均与构建和最终验包记录逐项一致。[正式接收记录](E:/muwindown/HozonMultiWindow-app-enhance/patches/performance-v230-20261121/FINAL-RECEPTION.json) 绑定构建、最终验证、冻结输入和相邻版对照。审计目录为 `.work/release-20261121T150843075`。

下一步按 [实车复验说明](E:/muwindown/HozonMultiWindow-app-enhance/docs/performance-v230-vehicle-acceptance.md) 记录异常的准确时间，并回收 `/storage/emulated/0/Download/zq-log/Mutwindown/` 整个目录。若仍有可见卡顿，需要同一时段线程/I/O/GC/帧证据继续定位，缺失指标保持未测。

## 留存清理结果

2026-11-21 16:09:44 完成精确清理，进程退出0：69个目标、51,307个文件，逻辑大小12,382,455,220字节；34个保护文件摘要不变，V2.0.27–V2.0.30四批16件正式输出均保留并核对。活动Nov6基线、24件明确保留材料、日志/功能活动生成依赖、源码前像及当前故障trace继续保留。

E盘可用空间从17,653,293,056增至21,652,418,560字节，观察净增3,999,125,504字节（约4.00GB）。196件大文件/二进制的NTFS标识与链接已登记，其中40件有多个链接；逻辑字节不能当作物理回收量，卷空间变化也可能受其他活动影响。详见 [清理回执](E:/muwindown/HozonMultiWindow-app-enhance/patches/performance-v230-20261121/RETENTION-RESULT.json) 和同目录RETENTION-PLAN.json、RETENTION-HARDLINKS.json。

主体清理结束后，一次性cleanup.ps1的补充删除命令被自动审批以“blocked by policy”拒绝，未执行；该小型脚本及清理日志仍保留，其他清理结果已完成。
