# APK 对比分析工作记录

## 本次会话目标

为 EP32 多窗口桌面跨车型功能平移建立只读基线和决策地图；本阶段不修改、签名、安装或推送 APK。

## 授权边界

- 已授权：读取项目根目录两份 APK，计算摘要，进行静态/离线分析，生成项目内研究文档。
- 尚未授权：向任何设备安装/推送 APK、连接或控制实车、绕过签名/权限、生成可发布替换包。

## 输入基线（2026-11-02）

| 文件 | 绝对路径 | SHA-256 | 备注 |
|---|---|---|---|
| `HozonMultiWindow.apk` | `E:\W桌面\车机项目\muwindown\HozonMultiWindow.apk` | `28F517575A421F21753A8F26ACD103CBFFD86BE9DC2FA1B2B9D038AA8E3E3811` | 用户确认：EP32 车机提取包；包内身份待核验 |
| `com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk` | `E:\W桌面\车机项目\muwindown\com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk` | `07D5CB9B6D9F6BDB6369B449F941A2F14261D54F138B9036A64624008EE95386` | 用户确认：EP40 车机提取包；包内身份待核验 |

## 已执行检查

- 使用 PowerShell `Get-FileHash -Algorithm SHA256` 计算摘要。
- 使用 `7z l -slt` 查看 APK 条目；确认两包均包含 `ep32`、`ep36`、`ep40`、`ep41` 等多车型资源。
- 可用工具初检：`adb.exe`、`java.exe`、`py.exe`、`7z.exe`；`apktool`/`aapt`/`apkanalyzer` 未在 PATH 中发现。

## 待处理

- 由“**双 APK 身份、版本与车型基线核验**”补齐 Manifest、版本、证书、DEX/SO/资源差异和工具版本。
- 在目标设备/实车授权前，不把任何静态命中写成运行时支持或验收通过。

## 2026-11-02 — 01-baseline-identity-and-static-diff
- 目标：只读核验用户确认的 EP32 target 与 EP40 donor，未安装/推送/修改 APK。
- 工具：7-Zip 25.01；Android SDK Build Tools 36.1.0 `aapt`/`apksigner`（绝对路径）；Python 3.14.5；Java 17.0.18 可用。apktool/apkanalyzer 不在 PATH。
- 结果：完成 SHA-256、包名/version、证书、Manifest、DEX/SO/资源和车型 token 差异；证据写入 `specs/ep32-multiwindow-migration/research/01-apk-baseline.md` 及根目录 JSON/Manifest 输出。

## 2026-11-03 — EP32 AEP 增强产物全量静态审计（开始记录）

- 会话目标：按应用、目标、功能核实当前 AEP 中增强实际进入的类、方法、进程边界和资源，生成经验文档及临时目录交接文档。Prompt Refiner 用于展开审计需求，不用于创建新应用。
- WORK_ROOT：当前仓库根目录；延续本文件作为工具/错误权威日志。此次开头未及时追加，本节据已执行命令补记，不伪造执行顺序。
- 授权：离线读取、AEP 认证/解密、对比与文档写入；不修改输入 APK/AEP，不构建或发布替换包，不连接设备、安装、推送、实车测试。
- 起始 Git：`main`，HEAD `49ec8d2`；仅 EP32 AEP 未跟踪。已有 `seam/` 是独立 Python 模型，不能当作 AEP 中 Android 增强代码。
- 输入：`多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1014-1245.aep`；基线 `HozonMultiWindow.apk` SHA-256 `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811`。AEP 认证头明确引用该 stock SHA，EP40 仅属既有迁移研究，不用于归因本次增强。
- 工具：PowerShell、Git、Python 3.14.5、7-Zip 25.01、JDK 17；Android build-tools 36.1.0 的 `aapt`、`apksigner`、`dexdump`（均通过 SDK 安装路径）。不安装新工具。
- 工具错误：技能参考路径首次误指 `.codex/skills/app-enhance`，已按已读取 skill 的 `.agents/skills/app-enhance` 目录修正；普通 ZIP 读取 AEP 失败，确认应使用技能 AEP 认证/解密入口。
- AEP 校验初次失败：指定 work-dir 尚不存在；创建目录后 javac 默认 GBK 编译 UTF-8 Java 失败。以进程级 `JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8` 重跑官方 `aep.py verify`，退出 0，`loaderSchemaVerified/headerVerified/payloadVerified` 均 true。未改技能脚本、未更换密码算法。
- 使用相同技能 `parse_package` 与原配 `AepCrypto.java` 解密到 `.aep-verify/enhanced-payload.apk`；APK 大小 207042497，SHA-256 `ffe173290ed6f9aedc0e8741f05e515f87370a6a2548c9b767aed50a0af95f6a`，与认证头一致。临时明文及反汇编位于 `.aep-verify/`。
- 验签：增强 APK `apksigner verify --verbose --print-certs` 成功，只有 v3 为 true，证书为公开 App Enhance Signing；与 OEM 证书不同。AEP 完整性/有效签名不等于系统安装接受或运行时授权成立。
- 方法比较中曾因 dexdump 类头前导空格正则漏读，输出 0/0；该无效结果不作为证据，修正后为 stock 11095 类、enhanced 11100 类，新增 5、删除 0。正在形成可复核审计脚本和证据文件。

## 2026-11-03（会话二）— AEP 审计独立复核与报告交付

- 目标：对同日早前审计证据做独立复核，按应用/目标/功能汇总成交付报告；补 Prompt Refiner 需求解读与 handoff 交接文档。
- 复核执行（全部通过）：① 重跑官方 `aep.py verify`（work-dir `.aep-verify/work-verify2`，同样需 `JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8`），loaderSchema/header/payload 全 true、exit 0；② `apksigner verify --verbose --print-certs` 复验载荷 APK：仅 v3 true，CN=App Enhance Signing（RSA-4096）；③ 抽查 dexdump：5 个 roadtest 新类 stock 0 / enhanced 命中，`sSrFrameTick` 仅 enhanced classes3；④ 核实 `MainActivity.onCreate → RoadTestReceiver.ssInit` + 两参 `registerReceiver` 动态注册（stock/enhanced Manifest `receiver` 数均为 0，无 `android:process`）；⑤ 从 `changed-methods.diff` 逐方法定性小改动（AdasAcc/Ccs 隐藏分支显式上报 off、IntelligenceDrivingManager 无条件 `mapFullScreenOperation(true)` 等）。
- 新发现（升级为未决项）：`libil2cpp.so` 5 字节、2 组 ARM64 补丁语义已按指令解读（0x28→0x38 字段偏移 + 状态比较统一为 2 + 一处分支改无条件），但无符号不能归因到函数，且 **AEP 认证头 description 未声明该 native 修改**。
- 交付：`docs/ep32-enhancement-audit/REPORT.md`（按应用→目标→功能组织，含证据索引）；本节日志。handoff 文档写至系统临时目录（不入仓）。
- 边界维持：只读静态审计；未安装/未连车，运行时行为与 native 归因待 L2/L3 授权。
