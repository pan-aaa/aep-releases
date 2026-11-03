# APK 增强工作记录

本文件记录工具、环境与排错过程；功能行为、发布状态和实车结论只在对应功能文档或项目进度中维护，并在此处链接。

## 工具清单

| 工具 | 命令或路径 | 版本/探测结果 | 本任务用途 | 状态 | 首次确认会话 |
| --- | --- | --- | --- | --- | --- |
| Java | `C:\Program Files\Microsoft\jdk-17.0.18.8-hotspot\bin\java.exe` | openjdk 17.0.18 LTS | apktool 回编译 / AEP / apksigner | 已使用 | 2026-11-04 rebuild |
| Python | `C:\Users\W\AppData\Local\Programs\Python\Python314\python.exe` | 3.14.5 | 摘要/AEP/静态对账脚本 | 已使用 | 2026-11-04 rebuild |
| Android build-tools | `C:\Users\W\AppData\Local\Android\Sdk\build-tools\36.1.0\` | aapt/apksigner/dexdump 36.1.0 | badging/验签/dexdump 对账 | 已使用 | 2026-11-04 rebuild |
| apktool | scoop shims（`apktool`） | 安装中（2026-11-04） | 解包/回编译 smali 与资源 | 已使用 | 2026-11-04 rebuild |
| Git Bash | PATH 需内联补 `/usr/bin`、工具目录 | 环境异常：默认 PATH 缺 /usr/bin | 全部命令 | 已使用 | 2026-11-04 rebuild |

## 已处理问题

| 日期/会话 | 现象和关键错误 | 确认原因 | 修改或处理 | 复查结果 | 状态 |
| --- | --- | --- | --- | --- | --- |
| 2026-11-04 rebuild | Git Bash `ls`/`which` 等全部 command not found | 本会话 PATH 缺 `C:\Program Files\Git\usr\bin`，也无 java/python | 每条命令内联 `export PATH="/usr/bin:..."` | 命令恢复可用 | 已修复 |
| 2026-11-04 rebuild | scoop 安装需 PowerShell | shims 调 powershell.exe 不在本会话 PATH | PATH 内联补 `/c/WINDOWS/System32/WindowsPowerShell/v1.0` | 待复查 | 已知限制 |
| 2026-11-04 rebuild | GitHub/Maven Central 直连超时（curl exit 28），scoop 卡死 | 网络环境不可达 GitHub | apktool 2.11.1 改从阿里云 Maven 镜像下载（31,750,238 B），`java -jar` 验证通过 | 2.11.1 可用 | 已修复 |
| 2026-11-04 rebuild | javac 报 GBK 不可映射字符 | 本机默认编码 GBK（延续既有经验） | javac 加 `-encoding UTF-8` | 编译通过 | 已修复 |
| 2026-11-04 rebuild | d8 报 Invalid output: logdex | d8 输出目录必须预先存在 | 先 `mkdir -p logdex` | d8 成功 | 已修复 |
| 2026-11-04 rebuild | baksmali 独立 jar 无主清单属性且缺依赖 | org.smali 瘦 jar | 改用 apktool 内置 shade：`java -cp apktool.jar com.android.tools.smali.baksmali.Main` | baksmali 成功 | 已修复 |
| 2026-11-04 rebuild | apktool b 报 aapt2 "failed to open directory"（中文路径）+ smali 语法错 | aapt2 Windows ANSI 路径无法处理 `车机项目` 中文目录；ssLogGeom 插入时误删 sCleanupSR 的 `.method` 头 | ①`subst X: E:\W桌面\车机项目` 后走 `X:\muwindown\...` 纯 ASCII 路径构建；②补回 `.method private static sCleanupSR()V` 头 | 重建中 | 已修复 |

## 会话记录

### 2026-11-04 00:30 Asia/Shanghai - EP32 增强重建（spec：specs/ep32-enhancement-rebuild/spec.md）

- 授权范围：离线读取/解包/修改 smali 与资源/回编译/签名/AEP 生成与静态验证；不安装、不连设备、不连实车（L2/L3 未授权）。
- 工作目录：`E:\W桌面\车机项目\muwindown\HozonMultiWindow-app-enhance\`（app-enhance 技能默认 WORK_ROOT；按 `input/ reference/ target/ out/ .work/ docs/` 组织）。
- 输入与基线：`input/original.apk`（拷贝自仓库根 `HozonMultiWindow.apk`），SHA-256 `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811`（与原 AEP 认证头 stockApkSha256 一致——同一 stock 基线确认）。versionName `3.10.25.1411.534eb14.P`（待 aapt 复核）。
- 参照物（只读）：`.aep-verify/enhanced-payload.apk`（原 V1.3.1 增强包解密载荷，SHA-256 `ffe17329…0af95f6a`，与认证头一致）——F1–F7 smali 移植参照；`docs/ep32-enhancement-audit/`（REPORT/EXPERIENCE/evidence）——方法级证据；`specs/aep-enhancement-replay/tickets/`——验收标准。
- Git 状态：`main` @ `49ec8d2`；本 WORK_ROOT 为新增未跟踪目录（`*.apk` 已被 .gitignore 排除）。
- 决策（spec 决策 8 / 工单 08 已关闭）：**native il2cpp 补丁本轮不复刻**——最终 APK 的 libil2cpp.so 必须与 stock 字节一致；AEP 元数据必须如实声明全部改动（含 native 未改动这一事实与原因）。
- 新实现（无原包对应）：工单 10 统一滚动日志 `/sdcard/Download/Mutwindown/`（双文件轮转、单份 10MB、全功能域埋点）。
- 任务相关工具：见工具清单。
- 调查与实施：
  - 00 基线核对：stock 解包 11095 类，与原审计一致；stock SHA-256 与原 AEP 认证头 `stockApkSha256` 一致（同一基线）；12 个接缝类全部存在且从参照增强载荷（`.aep-verify/enhanced-payload.apk`，SHA `ffe17329…`）解包对照无签名漂移——参照包与 stock 的 smali 差异恰为 12 个预期类 + 5 新类 + R$drawable，其余 41 文件差异均为 `= null/= false` 静态字段初始化器表示性伪差异（apktool 回编译丢冗余初始化，语义等价）。
  - F1–F7 移植：12 个改动类 smali + 5 个 roadtest 新类（classes2）+ 13 个新资源（9 XML + 4 PNG）+ public.xml，从参照解包整体复制；Manifest 与 stock 零差异。
  - F10 新实现：`RoadTestLog`（Java→d8→baksmali 生成，10 方法）落 classes2；12 处接线：RoadTestReceiver（onReceive/ssApplySwap/ssInit/ssNextNamingMode/ssRefreshAdasIcons/4 个 ssSave*）、SrUnityHelper.sendNnpStateOverride→ssLogGate、EnvironmentData.sAppendSR→ssLogSR、setEnvironmentData→新增 ssLogGeom()V（1Hz 节流读私有静态字段）。
  - 回编译：aapt2 中文路径问题经 subst X: 解决；apktool 2.11.1（默认 aapt2）构建成功 out/unsigned.apk。
  - 签名：`sign_apk.py` v1/v2/v3 + 16KB 对齐，`out/multiwindow-05.33.33-20261104-0104.apk` SHA `f66185a9…c61`，207,042,497 B，证书 SHA `7b3ed7c8…1f7`。
  - AEP：`new_aep_record.py`（target ep32-1.4.0）→ `aep.py create` → `多窗口桌面-哪吒 L（EP32）-V1.4.0-2026-1104-0104.aep`（SHA `cacaa37f…42a`，207,045,128 B）→ `aep.py verify` 三项全 true exit 0。
- 错误处理：见已处理问题表。
- 验证（重提取对账，audit/ 目录复用 EP32 审计口径脚本）：
  - dexdump 双包 3 DEX → `audit_package.py`：类 11095→11101（+6：5 roadtest + RoadTestLog），42+1 处既有类方法变化，字段变化与参照一致；`native-diff.json` **changed_bytes=0**（红线达标）。
  - `complete_audit.py` + `classify_artifacts.py`：资源 +13 ID、0 删除；构建工具保值差异全量机器归类（1084 颜色标签同值 + 1 attr 掩码 + 328 XML 别名/5 颜色标签 + 39 `$→ss_` 别名 + 7 个九宫格 PNG 重编码——后两者与已验收 V1.3.1 同款，PNG 层 918/918 条目与 V1.3.1 载荷字节一致）；结论 **CLEAN：零功能变化**。
  - `check_expected.py`：**24/24 PASS**（类/方法/字段/native/资源/XML/PNG/Manifest 语义/权限/zip 层级）。
  - apksigner 复验 `Verifies`，仅 v3 true；badging 包名/版本与 stock 一致。
  - 工具链考古记录：颜色类型标签 0x1d→0x1c 为 apktool 2.10/2.11 解码信息丢失（参照包由本仓不可复得的工具链变体构建），已按保值差异声明口径处理，详见 `docs/spec-acceptance.md`。
- 未完成：设备/实车验证（L2/L3）未授权未执行。
- 关联功能记录：本目录 `docs/domains.md`（功能域实现与验收）、`docs/spec-acceptance.md`（spec 逐条验收声明）、`docs/baseline-and-seams.md`（工单 00 交付物）、`audit/`（脚本与 evidence/）。
