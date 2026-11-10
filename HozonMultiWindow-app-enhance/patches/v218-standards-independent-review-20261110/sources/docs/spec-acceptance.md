# spec 验收声明 — EP32 增强重建 V2.0.0（specs/ep32-enhancement-rebuild/spec.md）

> **2026-11-05 更新**：app-enhance 技能当日 07:39 更新为 AEP v2 流程（运行时注入库 + VIN 激活模式）。按新流程重新出包为 **V2.0.0（AEP formatVersion=2，activationMode=vin）**；本文件以下已按 V2.0.0 更新，V1.4.0（AEP v1 格式，2026-11-04）保留为历史产物。

- 构建记录：`multiwindow-05.33.33-20261105-0752`（target `ep32-2.0.0`，产品版本 V2.0.0，构建镜像 `C:\aep-build` 纯 ASCII 路径——aapt/zipalign 原生工具的中文路径缺陷规避，见工作日志）
- 已签名 APK：`HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261105-0752.apk`
  SHA-256 `bb1fe176424ea8af47702a49a03214f62acd2310d5b5437a69e9720dbe14b040`，207,665,158 B，
  apksigner v1/v2/v3 全签 + 16KB 对齐，证书 SHA-256 `30bf7974…ccdb0f`（v2 线 keystore，2026-11-05 起）
- AEP 产物包（**VIN 模式 = 需激活包**）：`HozonMultiWindow-app-enhance/out/多窗口桌面-哪吒 L（EP32）-V2.0.0-2026-1105-0752.aep`
  SHA-256 `379ab2a973c7040a251ea5ff1c60602feda02da960d0ee30f475b346c441cbfc`，207,672,090 B，
  `formatVersion=2`、`activationMode=vin`、`enhancementId=com.hozonauto.multiwindow`、`authorKeyFingerprint=8c553b9f…efe2`、`hostMinVersionCode=228`（车端加载器最低版本）
  验证：build_aep 生成自检（payloadVerified=true、apkSignatureVerified=true）+ 独立 `aep.py verify --mode structure`（headerVerified/loaderSchemaVerified=true）；认证头留证 `audit/evidence/authenticated-header-v2.json`
- **激活码状态：已发放 2 码**（2026-11-05）：`lic-20261105-01`（VIN 掩码 LUZFGBJC****547）、`lic-20261105-02`（VIN 掩码 LUZFGBJC****558），均经 `aep_license.py issue` 签发并 `verify` 核验通过；码文件存 `.local/aep/licenses/` 私有目录（gitignored，不入日志/不入 out）。绑定：作者公钥 + enhancementId + VIN（不绑定 releaseId/APK 摘要），同范围更新可复用原码；设备端实际输入/导入验证待 L2 授权。
- **运行时注入（新增交付要件）**：`libaep.so`（arm64-v8a，ZIP_STORED + 16KB 对齐）+ `RuntimeInjector`（classes.dex）+ 入口接线 `BaseApplication;->attachBaseContext`（framework super 后、业务前，技能认可形式）；组件/进程/继承链审查矩阵 `metadata/entrypoints.json`；build_aep apk-check 全项通过（`audit/evidence/build-v2/`）。

## 用户故事逐条对照（24 条）

| # | 故事 | 证据 | 结论 |
|---|---|---|---|
| 1 | 桌面 ADAS 常开开关图标点击切换 | MainActivity.initRightFaultView 注入 + AdasToggleClickListener（method-diff changes 与参照一致） | 静态接线成立 |
| 2 | 换边按钮（setBounds 广播） | **修正（2026-11-04 原型核验）**：桌面无换边按钮；换边仅广播 `cmd=swap`（ssApplySwap）。桌面第 2 按钮类名 `SwapClickListener` 实为 NNP 暂停态色带开关（翻转 nnp_icon_on）——spec 故事 2 表述与 V1.3.1 实现不符，待用户决策 A（改文档）/B（新增按钮） | 事实修正，见 docs/domains.md F5 节与 docs/prototype-roadtest-buttons.html |
| 3 | 命名模式按钮四套循环 | NamingModeClickListener + ssNextNamingMode + ssModeIcon 4×3 | 静态接线成立 |
| 4 | LCC 车道带开关 | LccBandClickListener + sLccBandOn 状态源 | 静态接线成立 |
| 5 | adb 广播 8 命令 | onReceive 8 命令字逐一可达（反汇编走查） | 静态接线成立 |
| 6 | 状态重启保持（SP） | ssInit 读 + ssSave* 写 `roadtest_sp`，键名与配方一致 | 静态接线成立 |
| 7 | 状态收敛 RoadTestReceiver 静态字段 | 8 个 public static 字段全类唯一源（smali 头部） | 成立 |
| 8 | srlog 后 SR 全量约 1Hz 落盘 `/sdcard/Download/sr/log/` | sSrFrameTick（20 帧节流）→logSRFull→print*→sAppendSR 链闭合 | 静态接线成立；实际增长待 L2 |
| 9 | 5MB 分卷 + 7 天清理 | sResolveLogPath（5,000,000 B）+ sCleanupSR（604,800,000 ms） | 静态接线成立 |
| 10 | env_log 关闭不影响落盘 | sendSRData 直调 sSrFrameTick，与 printLog/isEnvLogEnable 无交叠 | 成立 |
| 11 | NNP 行车/四规则满足时蓝束显示 | sendSRData 尾四规则→sendNnpStateOverride（0x21400844/ADAS_SIGNAL） | 静态接线成立；Unity 渲染属 L2/L3 |
| 12 | 信号未接通按开关强制显示 | 四规则 ②③④（开关组合） | 静态接线成立 |
| 13 | 变道/避让几何保留/裁剪 | makeDecisionPts/computeBand*/v19GridClip（参照一致） | 静态接线成立 |
| 14 | 不显示原因可自证 | debugSRD（1/20 节流 + sDiN 门控，hide 分支 2 处） | 静态接线成立 |
| 15 | ADAS 常开强制显示图标链 | AdasToSysUIDispatcher 头部门控 5 处 + 无条件 mapFullScreenOperation | 静态接线成立 |
| 16 | 关闭全隐 + 显式 off | ssRefreshAdasIcons 7 类隐藏 + acc_off/cc_off 显式上报 | 静态接线成立 |
| 17 | NNP 三态图标随命名切换 | AdasNnpView.ssModeIcon(II) + ssRefresh | 静态接线成立 |
| 18 | 自包含配方与决策地图 | docs/ep32-enhancement-audit/ + specs/aep-enhancement-replay/ 随仓库 | 交付 |
| 19 | 每目标静态检查零非预期变化 | `audit/check_expected.py` **24/24 PASS**（本次重建） | 成立（见"口径"节） |
| 20 | AEP 元数据如实声明全部改动 | metadata/aep.json description 含【改动声明】（native 未改动决策 + 资源 +13 + Manifest 无组件变更 + 广播安全观察） | 成立 |
| 21 | 上车即启用滚动日志 | RoadTestLog 静态接缝，ssInit 即写 init 行 | 静态接线成立；实际写出待 L2 |
| 22 | 每功能域带关键参数日志行 | 12 处接线（见 domains.md 表）；开关前后状态沿时间线成对可读 | 静态接线成立 |
| 23 | 时间戳 + 功能域标签 | 行格式 `ts \| tag \| params \| output`（ssLog 实现） | 成立 |
| 24 | 两份轮转/单份 10MB/滚动清除 | 固定 mutwindown_1/2.log，MAX_BYTES=10,000,000，全满覆盖较旧者，目录内只留两份（反汇编闭合） | 静态接线成立 |

## 实现决策对照（11 项）

1-7、9-11 全部落地（决策 9 交付链：sign_apk.py→new_aep_record→aep.py create/verify→重提取对账；决策 11 单一日志接缝=RoadTestLog，F1 sr/log 通道保持不变，Mutwindown 目录名为单处常量）。
决策 8（native 补丁）：**本轮不复刻**——`native-diff.json` changed_bytes=0、libil2cpp.so SHA 与 stock 一致，AEP description 已声明该决策（EP32 版缺口已按 spec 要求补正）。

## 每目标静态检查口径（对账 19 的"零非预期变化"）

以 `audit/check_expected.py` 24 项为准（全 PASS），其中构建工具序列化差异按 `audit/classify_artifacts.py` 机器归类为保值差异（`evidence/build-tool-artifacts.json`）：

- **颜色类型标签 0x1d(RGB8)→0x1c(ARGB8)**：1084 处资源值 + 5 处 XML 属性，32 位色值逐一相同；根因是 apktool 2.11.1 解码将 RGB8 渲染为 8 位十六进制文本、重编译即规范为 ARGB8。已实测 apktool 2.10.0 同样如此；已验收 V1.3.1 参照包保留 0x1d 说明其工具链为本仓不可复得的变体。运行时取色等价。
- **1 处 attr 格式掩码**（colorOnBackground 0x0000ffff→0x000000ff）：构建期校验提示位，无运行时行为。
- **39 处 `$xxx→ss_xxx` 文件/arsc 名转义**：同 ID 同内容（apktool 对 `$` 前缀资源的转义，与 V1.3.1 完全同款）。
- **7 个 .9.png 九宫格重编码**：与已验收 V1.3.1 的差异清单完全相同，且本次重建 PNG 层 918/918 条目与 V1.3.1 载荷字节一致（`full_png_layer_vs_V131`）。
- **Manifest 301 行 diff 噪音**：uses-sdk/组件 line 号丢失 + 权限表重排——语义比较（组件集合/权限集合/application 属性/无 process）与 V1.3.1 先例同口径，全部一致。

除上述四类外：DEX 符号级变化 = 预期清单（5+1 新类、42+1 处方法变化、字段变化与参照一致）；`lib/` 零字节变化；badging 包名/版本不变。

## 边界声明（L0 上限）

全部结论为静态证据（GLOSSARY L0）。未安装、未连接设备/实车；运行时行为——Unity 对 ADAS_SIGNAL 的消费与蓝束渲染、SystemUI 跨进程图标可见性、SR 落盘文件实际增长、滚动日志实际写出、开关持久化实际生效——属 L2/L3，待设备/实车授权后通过读取 `Mutwindown` 滚动日志逐域核对（spec 测试决策"日志即 L2/L3 证据通道"）。
安全观察继承 EP32 审计：ROADTEST 广播动态注册无权限保护、F10 日志无关闭开关（按 spec 决策 11 设计）——量产前必须评估加固。
