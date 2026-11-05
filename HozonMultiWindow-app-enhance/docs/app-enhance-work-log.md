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
| 2026-11-05 v2 | aep.py create/verify 报 `ModuleNotFoundError: aep_protocol` | **技能于 2026-11-05 07:39 整体更新**：AEP 格式升级 v2（schemaVersion=2），新增 aep_protocol/aep_license/aep_runtime/build_aep/check_apk/install_runtime 脚本与运行时注入库要求 | 重读更新版 SKILL.md 与 references，改走新流程 | 新流程跑通 | 已修复 |
| 2026-11-05 v2 | build_aep.py 的 aapt dump badging 报 "Illegal byte sequence"（subst X: 也无效） | aapt.exe（原生工具）内部按 UTF-8/ANSI 处理路径，中文真实路径必败；且 build_aep.py 对全部路径参数做 `Path.resolve()`，subst/junction/短路径均被还原为中文长路径 | 建 `C:\aep-build` 纯 ASCII 构建镜像（robocopy 全量 + input/metadata/.local 拷入），在镜像内跑 build_aep.py，产物回拷 | 构建通过 | 已修复 |
| 2026-11-05 v2 | build_aep apk-check 失败：RuntimeDex javac 报 Opcodes 构造器/classSection 为 private | Maven Central 的 `apktool-cli-2.12.1.jar`（32.9MB，阿里云可下）与官方 GitHub 发行版 `apktool_2.12.1.jar`（25.9MB）捆绑的 smali API 不同；技能固定要求官方发行版 | 经 ghfast.top 代理下载官方 `apktool_2.12.1.jar`，RuntimeDex 编译通过后重跑 | 全链通过 | 已修复 |
| 2026-11-05 v2 | 新 APK 证书 SHA 与前日不同（30bf7974 ≠ 7b3ed7c8） | 镜像 `.local/` 未带签名 keystore，sign_apk.py 在镜像新生成 | 旧 keystore 保留为 `.local/app-enhance-signing-v1-legacy.keystore`；新 keystore 回收为正式 `.local/app-enhance-signing.keystore`（v2 线稳定身份） | apksigner 复核 30bf7974 | 已修复 |

## 会话记录

### 2026-11-05 07:40 Asia/Shanghai - AEP v2 重新出包（VIN 模式，新技能流程）

- 触发：用户要求"V2 版本的包/重新出包"。发现 **app-enhance 技能已于 2026-11-05 07:39 更新**：AEP v2（schemaVersion=2）、运行时注入库强制接入、VIN 激活模式（`--activation-mode vin` + `aep_license.py` 发码）——用户最初"VIN 模式 AEP 产物包"目标在新技能中获得确切含义。
- 授权范围：同前（离线构建/签名/AEP/静态验证；不安装、不连车、不发码——发码需用户提供实际 VIN，私有通道）。
- 实施要点：
  1. 运行库接入：`RuntimeInjector` 经 `install_runtime` 流程进 classes.dex；入口按技能认可的 attachBaseContext 形式接入 `com.hozonauto.commonbase.base.BaseApplication;->attachBaseContext`（framework super 之后、initCommon 业务之前；App 类无自定义 attach，继承链审查见 `metadata/entrypoints.json`）；Manifest 原包已为 `extractNativeLibs=false`，零变更。
  2. 作者凭据：`aep_keys.py author --id muwindown --name muwindown`（一次性，`.local/aep/`，公钥指纹 `8c553b9f…efe2`）。
  3. 元数据：`metadata/aep.json` 重写为 v2 模板格式（enhancementId=com.hozonauto.multiwindow、activationMode=vin、产品版本 V2.0.0）；entrypoints 审查矩阵同目录。
  4. 构建：`build_aep.py`（vin 模式，apktool 官方发行版 2.12.1，arm64-v8a）——详见已处理问题表的路径缺陷与官方 jar 两条。
  5. 构建环境：`C:\aep-build` 纯 ASCII 镜像（构建后已删除镜像内重复的作者私钥）。
- 产物（`out/`）：
  - APK `multiwindow-05.33.33-20261105-0752.apk`：207,665,158 B，SHA-256 `bb1fe176…4b040`，v1/v2/v3 签名+16KB 对齐（zipalign16K），证书 SHA-256 `30bf7974…ccdb0f`（v2 线新 keystore，见已处理问题表）。
  - AEP `多窗口桌面-哪吒 L（EP32）-V2.0.0-2026-1105-0752.aep`：207,672,090 B，SHA-256 `379ab2a9…cbfc`，**formatVersion=2，activationMode=vin**，hostMinVersionCode=228（车端加载器最低版本要求），authorKeyFingerprint `8c553b9f…`。
  - 发行记录 `multiwindow-05.33.33-20261105-0752.json`（target ep32-2.0.0，不可覆盖）。
- 验证：
  - build_aep 内置全链：runtime/apktool-build/apk-sign/apk-check/aep-create/aep-check 全部"完成"；apk-check（`audit/evidence/build-v2/apk-check.log`）：allDexScanned=true、入口 BaseApplication.attachBaseContext（classes2.dex）verified、runtimeClassVerified、libaep.so ZIP_STORED+16KB、签名 verified。
  - 独立 `aep.py verify --mode structure --include-header`：headerVerified/loaderSchemaVerified=true（scope=structure-signature-only，payload 检查由 create 生成自检完成=true）；认证头解析留证 `audit/evidence/authenticated-header-v2.json`（name/description/compatibility UTF-8 无损）。
  - 重提取对账（本工程 audit/ 口径）：`check_expected.py` **24/24 PASS**（预期更新为 +RuntimeInjector（classes.dex）、+BaseApplication.attachBaseContext 修改、zip 新增仅 META-INF+lib/arm64-v8a/libaep.so）；`classify_artifacts.py` **CLEAN**（构建工具保值差异同前口径）；`native-diff`：libil2cpp.so 仍 **0 字节变化**；complete_audit 通过（20 类/81 方法 = 业务 78 + 运行库）。
- 边界：离线构建结果；未安装、未连车、未做设备导入验证（runtimeVerified=false 如实记录）；激活码已发放 2 码（见下节）。
- 关联：`metadata/entrypoints.json`（审查矩阵）；旧 v1 格式包 V1.4.0（2026-11-04）保留为历史产物（新格式加载器 hostMinVersionCode=228 起）。

### 2026-11-05 08:10 Asia/Shanghai - VIN 激活码发放（2 码）

- 交付方私有渠道提供 2 个车端身份（VIN 不入本日志，存 `.local/aep/vins-20261105.txt`，gitignored）。
- 发码：`aep_license.py issue --aep out/多窗口桌面-哪吒 L（EP32）-V2.0.0-2026-1105-0752.aep --vin <文件读取> --author-key .local/aep/author-private.pem --license-id <id> --output .local/aep/licenses/<id>.txt`；随即 `verify` 双向核验。
- 结果：`lic-20261105-01`（VIN 掩码 LUZFGBJC****547）与 `lic-20261105-02`（VIN 掩码 LUZFGBJC****558），均 ISSUE_OK + VERIFY_OK，退出码 0；码文件 491/492 B 存 `.local/aep/licenses/`（私有目录，gitignored，不入 out/ 不打印）。
- 绑定说明：码绑定作者公钥（`8c553b9f…`）+ enhancementId（`com.hozonauto.multiwindow`）+ VIN，**不绑定** releaseId/APK 摘要——同范围更新复用原码；换作者公钥/增强 ID/VIN 才需新码。
- 边界：未在设备导入/输入激活码（需 L2 设备授权）；发码机访问限制由交付方自行管控。
- 关联：构建与验证见上一节；使用说明见 `docs/spec-acceptance.md`。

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
