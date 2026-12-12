# 原始包与研究输入入口

哪吒 S 猎装的正式适配原件统一放在 `E:/muwindown/哪吒S猎装/原件/`，保留文件原名。2026-12-01用户明确首要任务是[原车功能与 SR 对比](E:/muwindown/哪吒S猎装/对比任务.md)，重点核对 NNP／LCC 及第三个按钮，兼顾无 NNP 的哪吒 L；色带实现与 AEP 出包为后续目标，LCC方案须用户批准后才实施。收件位置已改为上述短路径，原 `input/baselines/originals/哪吒S猎装` 空目录已迁出。通用增强源码和工具继续复用本维护工程；车型专属宿主、兼容条件、构建输入与成品须分别绑定。用户已确认上传完成；当前ZIP内单份APK清单已读取，真实应用身份及SR能力接续核对。

当前实际构建使用的原始包保持既有路径：

| 角色 | 唯一入口与边界 |
|---|---|
| 1.3.1 原厂桌面 | `E:/muwindown/HozonMultiWindow-app-enhance/input/original.apk`。当前绑定包版本 `3.10.25.1411.534eb14.P`，既有 stock SHA256 `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811`；原 builder 显式读取此路径。原工作区根文件名 `HozonMultiWindow.apk` 与本文件实核逐字节相同、均为独立NTFS文件（nlink=1）。2026-12-01 16:07（UTC+8）只删除根重复件，继续保留这份既有构建入口，没有更换131来源、没有移动或改名活动输入。实际回执：`E:/muwindown/.work/e-disk-space-audit-20261124/historical-apk-closeout-result.json`；字节相等事实：`E:/muwindown/.work/workspace-governance/ROOT-APK-COMPARISON.json`。 |
| 1.2.1 原厂桌面 | `E:/muwindown/HozonMultiWindow-app-121/com.hozonauto.multiwindow-3.08.14.1910.9231940.P-30814.apk.1`。当前 OEM decoded 与库存仍在 `.work/version-portability/decoded` 及其 `common/stock-30814-2bed85df-oem.json`，用途各异，本轮不移动。 |
| 增强前版回归基线 | `baselines/multiwindow-05.33.33-20261106-185723972.apk` 及 `../out/1.3.1/full/multiwindow-05.33.33-20261124-172914321.apk`，对应 `metadata/baselines` 小索引保持；它们是增强前版，不是 OEM 原厂。 |

本轮从历史隔离工程中提取的输入只保一套查询位置：

- `baselines/originals/1.3.1`：应用商店、媒体服务、本地广播3个设备提取样本。车机版本依据用户在2026-12-01明确确认的来源；应用包名及版本来自 AndroidManifest，不以Manifest自动推断车机版本，也未据此验证厂商签名。
- `baselines/originals/android-6.0`：Android 6.0 资源框架 APK，属于历史资源工具输入，不是车机固件。
- `third-party/{真实包名}`：仅保留网易云6.2.81、汽水1.1.35、QQ音乐3.16.0.2各一份，均为现有本地最新保留版本，未联网拉取或宣称全网最新。风火轮2版、吒友爱听（neta）3版、MyTV 1版已按用户指令删除。文件名含真实应用版本及 versionCode，不表示适配已通过。
- `baselines/originals/application-3.08.16`：根目录原始桌面包3.08.16.1340.3421671.P / versionCode30816，保留作为双版本静态对照的另一底包；目录只标应用版本，不推断车机固件V号。
- `baselines/historical-enhanced/voice-adapter-ep32-240923.274.apk`：单份历史增强语音适配输入，ZIP内APP-ENHA签名块及lib/arm64-v8a/libaep.so明确，非OEM、非当前桌面构建输入；现维护源不能重建其既有集成与签名，所以作为完整兼容回归样本冷保留15,334,758B。
- 原`unclassified`两份历史桌面均确认APP-ENHA增强包；与根旧1911/1911b一起结束生命周期。独有DEX/资源/native/Manifest/签名成员及旧record已最小去重留在`E:/muwindown/隔离/历史增强包差异.zip`，相同OEM条目引用当前original.apk，整APK已退，不再待用户判原厂。残缺广播已删，完整1.01.83样本仍在originals/1.3.1。

Manifest 中的应用版本、映射后的车机系统版本 `V1.2.1/V1.3.1`、固件号是三种不同信息；文件名不凭应用版本猜车机版本。历史工作报告原字节保留，旧路径查回依据 `.work/workspace-governance/CURRENT-COORDINATION.json` 的 `originalPackageRelocation1201` 及原迁移 CSV；涉及本轮根原包归位的四个实际查询脚本已同步现路径。仅包文件归位，作者密钥、keystore 与同父私有资料未搬动。

2026-12-01收口：3样本同卷归位，7个指定APK已实际删除（106,690,790B）。三个对应第三方空目录的非递归清退命令在进程创建前被策略拒绝，0执行、目录暂留；无权限/API绕过。当前OEM、库存、框架及增强前版的活动locator保持不变。

2026-12-01进一步收尾：根HozonMultiWindow.apk与input/original.apk不同NTFS文件但字节相同，冗余已删；旧1911b的3066个非META-INF载荷成员与1911全同，已退。30816与语音样本同卷移动后fileId/size/mtime保全见D/historical-apk-closeout-result.json及后继核。当前输入lookup已同步四脚本，历史证据正文保原路径。
