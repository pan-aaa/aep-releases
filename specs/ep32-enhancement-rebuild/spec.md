Status: ready-for-agent

# EP32 多窗口桌面增强重建：四路测开关 + SR 车前导航线（蓝束）显示 + 全域增强

> 配套文档：实现配方 `docs/ep32-enhancement-audit/EXPERIENCE.md`（各域做了什么/怎么做的/契约/静态验证）；决策导航地图 `specs/aep-enhancement-replay/`（wayfinder，含阻塞边）；方法级证据 `docs/ep32-enhancement-audit/evidence/`。本 spec 只写决策与验收，配方细节不在此重复。

## 问题陈述（Problem Statement）

路测团队在 EP32 车机的多窗口桌面上面临：

1. **SR 车前导航线（蓝束）不可控**：智驾（NNP）激活时，SR 场景中车前应出现蓝色光束/色带/导航线（见效果图 `NNP效果图.jpg`），但 EP32 车端信号链未完全接通，蓝束时有时无，且"没显示"无法自证原因（是没行车数据，还是被隐藏）。
2. **开关依赖重打包**：ADAS 常显、显示状态等行为没有外部开关，每次调整都要重打包装车。
3. **无落盘取证**：SR 感知数据（车道/障碍物/决策点）无法在车端留文件，路测问题带不回来。
4. **ADAS 图标受显示条件限制**：地图全屏/连接状态不满足时图标链整体不显示，路测看不到状态。
5. **NNP 图标命名不满足展示需求**：需要 NNP/NCA/NOA/MMP 多套命名可切换。

## 解决方案（Solution）

在 stock 基线 APK（EP32 `HozonMultiWindow.apk`，versionName `3.10.25.1411.534eb14.P`，车机系统 05.33.33）上，按 app-enhance 技能做**无源码离线 smali/native 增强**，交付已签名 APK + AEP：

- 一个**路测控制模块**（广播命令中心 + 桌面 4 个自加开关图标 + 既有部件按钮联动 + SharedPreferences 持久化），免重打包控制全部增强行为；
- 一条 **SR 数据落盘链**（每帧直调、1Hz 节流、5MB 分卷、7 天清理、广播总闸）；
- 一套**几何门控与显示策略**：四规则 NNP 状态覆写（智驾激活时强制导航线显示）+ 车道带几何计算/避让保留/网格裁剪 + 可自证诊断；
- 一套 **SystemUI ADAS 图标强制门控**与显式状态上报；
- **NNP 图标四套命名**三态切换与配套资源；
- **统一滚动日志**（上车即启用）：全部功能域向 `/storage/emulated/0/Download/zq-log/Mutwindown/` 输出带关键参数的运行日志；2026-11-21诊断融合合同规定最多3份新格式受管卷、每卷上限10,000,000B，创建时分钟命名并处理同分钟冲突，新建前淘汰最旧受管卷。旧固定名不纳入预算、不重命名或删除，目录总量可高于30,000,000B。该合同在正式融合后生效，历史两卷发行事实保留。作为后续实车验证（L2/L3）核对实际输出与参数的证据通道。
- **native 配合补丁：本轮不复刻（2026-11-04 决策）**，留作后续实车验证事宜；若届时复刻，必须写入 AEP 元数据（EP32 版缺口）。

蓝束的**渲染体复用 stock 内置 Unity 场景**（stock 已含 UnityPlayerActivity/libil2cpp/SR 资产）；增强层只负责喂几何数据（`ENVIRONMENT_DATA`）、覆写显示状态（`ADAS_SIGNAL`）与落盘取证。

## 用户故事（User Stories）

**桌面四开关（自加）**

1. 作为路测工程师，我想要在桌面右侧看到 ADAS 常开开关图标并点击切换，以便不重打包就控制 ADAS 图标链常显/恢复原逻辑。
2. 作为路测工程师，我想要点击换边按钮让分屏内容换边（广播 setBounds），以便快速对比左右屏显示效果。
3. 作为路测工程师，我想要点击命名模式按钮在 NNP/NCA/NOA/MMP 四套命名间循环，以便匹配不同展示口径。
4. 作为路测工程师，我想要点击 LCC 车道带开关控制光束/色带的显示参与，以便按测试项开关导航线相关显示。

**广播命令中心**

5. 作为路测工程师，我想要通过 adb 广播（swap/adas_on/adas_off/lcc_on/lcc_off/srlog_on/srlog_off/naming_next）远程控制全部开关，以便在车内不动屏完成状态切换。
6. 作为路测工程师，我想要所有开关状态重启后保持（SharedPreferences），以便路测跨天不用重新设置。
7. 作为增强实施者，我想要开关状态收敛到一个接收器的公开静态字段，以便所有功能域读写同一状态源、互不重复。

**SR 落盘取证**

8. 作为数据分析人员，我想要打开 srlog 后 SR 全量数据按约 1Hz 写入 `/sdcard/Download/sr/log/`，以便离线分析蓝束不显示时的感知输入。
9. 作为数据分析人员，我想要日志自动分卷（5MB）与 7 天自动清理，以便长路测不撑爆存储。
10. 作为数据分析人员，我想要关掉 env_log 调试日志后落盘不受影响，以便修卡顿时不断取证。

**SR 导航线（蓝束）显示**

11. 作为路测工程师，我想要 NNP 行车状态（或四规则组合满足）时 SR 车前蓝束稳定显示，以便效果图效果可复现。
12. 作为路测工程师，我想要车端 NNP 信号未接通时也能按开关组合（第 2/第 4 开关）强制蓝束显示，以便在信号未打通的车上做演示与路测。
13. 作为路测工程师，我想要变道/避让场景中蓝束几何按车道感知末端步长保留/裁剪，以便显示贴合真实车道带。
14. 作为数据分析人员，我想要"没行车 vs 行车但隐藏"两种不显示原因可从日志区分，以便蓝束问题可自证。

**SystemUI 图标与命名**

15. 作为路测工程师，我想要 ADAS 常开时 ACC/限速/CCC/NNP 等图标无视全屏条件强制显示，以便全程可观测智驾状态。
16. 作为路测工程师，我想要关闭常开时图标全部隐藏且 SystemUI 收到明确 off 状态，以便不留残留显示。
17. 作为路测工程师，我想要 NNP 状态图标随命名模式切换三态图标（active/standby/suspend），以便与展示口径一致。

**交付与实施**

18. 作为增强实施者，我想要一份自包含的配方文档与决策地图，以便从 stock APK 零开始重建全部增强。
19. 作为增强实施者，我想要每目标静态检查（DEX diff/资源 diff/Manifest diff/native diff/AEP verify）零非预期变化，以便交付可审计。
20. 作为接收方，我想要 AEP 元数据如实声明包括 native 修改在内的全部改动，以便交付物与描述一致。

**统一滚动日志（实车验证证据）**

21. 作为路测工程师，我想要增强产物上车后自动在下载目录 `Mutwindown` 下记录运行日志，以便实车问题带得回来。
22. 作为数据分析人员，我想要每个功能域都输出带关键参数的日志行（开关切换前后状态、门控判定与命中规则、几何关键参数、落盘路径与卷状态），以便通过日志核对实际输出和参数。
23. 作为数据分析人员，我想要日志每行带时间戳与功能域标签，以便按时间线对齐多域行为。
24. 作为路测工程师，我想要最多保留3份新格式受管日志卷、每卷最大10,000,000B、写满后新建前淘汰最旧受管卷，以便限制新卷占用；旧固定名和其他文件额外占空间，实际留存时间由写入量决定。

## 实现决策（Implementation Decisions）

**测试与实施所走的接缝（seams，优先复用既有）**

- 中央状态接缝：`RoadTestReceiver` 公开静态字段（sAdasAlwaysOn / sNamingMode / sLccBandOn / sNnpIconOn / sSrFileLogOn / sNnpState / sPilotState / sSwapSide）——全部功能域的唯一状态源；
- 每帧数据接缝：`SrUnityHelper.sendSRData` → `EnvironmentData`（落盘、几何、门控的统一挂点）；
- Unity 桥接缝：`MultiWindowDataManager.sendData2Unity("SR", …)`，action `ENVIRONMENT_DATA`（几何数据）/ `ADAS_SIGNAL`（状态覆写）；
- SystemUI 接缝：`AdasToSysUIDispatcher`（isDisable / setIconVisible / setIconStatusAndVisible）；
- UI 注入接缝：`MainActivity.initRightFaultView` 在 `fault_root_layout` 程序化注入（不改 XML）；
- 持久化接缝：SharedPreferences `roadtest_sp`；
- native 接缝（可选）：`libil2cpp.so` 两处状态比较（见决策 8）。

**决策清单（配方细节 → EXPERIENCE.md；实施顺序与阻塞边 → 决策地图）**

1. 新增 `com.hozonauto.multiwindow.roadtest` 包 5 类（BroadcastReceiver + 4 个 ClickListener）；**不进 Manifest**，由 MainActivity 动态注册；SP 键：adas_always_on（默认 true）/ naming_mode / lcc_band / nnp_icon_on。
2. MainActivity 注入 4 个 50×50 图标按钮（ADAS 常开/换边/命名/LCC 带）+ WidgetButtonManager 既有按钮联动同一状态源。
3. EnvironmentData 落盘链 5 新方法 + print* 四方法追加钩子；参数：20 帧节流、5,000,000 B 分卷、7 天清理、路径 `/sdcard/Download/sr/log/`；与 env_log 调试链解绑。
4. sendSRData 尾部四规则门控（nnpState==2；pilotState==2∧lccBand；nnpState==4∧nnpIcon；pilotState==3∧lccBand∧nnpIcon）→ `sendNnpStateOverride("2"/"0")`；propertyId `0x21400844`；DrivingStatusHelper 写状态镜像。
5. EnvironmentData 几何：makeDecisionPts 主干 + 车道带计算（C0–C3）+ 插值 + 网格裁剪（步长随车道感知末端）+ hide 分支自证诊断（1/20 节流 + 数据量门控）。
6. AdasToSysUIDispatcher.isDisable 头部门控短路 + setIcon* 同门控；IntelligenceDrivingManager 连接/SR 卡片回调无条件 `mapFullScreenOperation(true)`；Acc/Ccs 隐藏分支显式上报 `acc_off`/`cc_off`。
7. AdasNnpView 单例 + `ssModeIcon(namingMode,status)` 选择器 + 刷新入口；新增 13 资源 ID（9 个 `adas_icon_nnp_{nca,noa,mmp}_{active,standby,suspend}` + 4 个开关 PNG）。
8. native 补丁（已决策，2026-11-04）：**本轮不复刻** il2cpp 两处状态判断强开（语义与决策 4 的"2=显示"配合），留作后续实车验证事宜——若 L2/L3 阶段蓝束显示不成立再议；届时若复刻必须同步写入 AEP 描述与工作日志（EP32 版遗漏），归因路径：带符号 il2cpp + global-metadata.dat。
9. 交付链：sign_apk.py（16KB 对齐 + v3 公开用途证书）→ 构建记录 → aep.py create/verify → 最终 APK 重提取逐项对账（类数/方法/资源/Manifest/native）零非预期变化。
10. 版本契约红线：包名、OEM 版本、兼容属性（05.33.33/car.code=5）、propertyId、广播 action 串、SP 键、SystemUI 图标类型串、资源 ID、方法描述符、系统路径——换基线时逐项重核，不批量同步。
11. 统一滚动日志：**单一日志接缝**（把 F1 `sAppendSR` 的静态追加模式推广为一处公共实现，各功能域调用，不逐域复制逻辑）；输出目录 `/storage/emulated/0/Download/zq-log/Mutwindown/`（目录名按需求原文）；最多3份新格式受管卷，每卷上限10,000,000B，创建时分钟命名并处理冲突，新建前淘汰最旧受管卷；旧固定名不纳入预算、不重命名或删除，不保证固定留存分钟数；日志行格式 = 时间戳 + 功能域标签 + 参数键值 + 实际输出/命中分支；事件型功能（开关切换、广播命令、命名切换、门控判定、图标刷新、换边）即时记录，帧型数据沿用既有 1Hz 节流、不新增每帧日志；F1 既有 `/sdcard/Download/sr/log/` 通道保持不变，两者平行。

## 测试决策（Testing Decisions）

- **好测试 = 静态可复核证据，不测实现内部**：以"最终签名 APK 重提取后与预期清单逐项对账"为准绳，不依赖反编译比对源码。
- **每目标静态检查**（复用 EP32 审计先例脚本 `audit_package.py` / `complete_audit.py` 口径）：DEX 符号级 diff（预期类/方法清单外的变化必须为 0）、资源语义 diff（+13 ID、0 值变化）、Manifest diff（receiver 数 0、无 process 属性、权限表仅重排）、native 字节 diff（仅声明过的补丁组）、`aep.py verify` 三项 true、`apksigner` 仅 v3、badging 版本身份不变。
- **各域行为验收**：直接采用决策地图 10 张工单的"验收"小节（如落盘链静态调用链闭合、四规则真值表走查、ssModeIcon 12 组合全覆盖）。
- **验证等级上限 L0**（GLOSSARY 证据等级）：运行时行为（Unity 对 ADAS_SIGNAL 的消费、SystemUI 跨进程可见性、落盘文件实际增长）属 L2/L3，验收声明必须写"静态接线成立"，不得写"已生效"。
- **日志即 L2/L3 证据通道**：实车验证阶段通过读取 `Mutwindown` 滚动日志，逐功能核对实际输出与参数（对照本 spec 决策清单的预期值：四规则命中的分支、开关前后状态、落盘路径与卷状态等）；静态阶段则验证每个功能域到日志接缝的调用图静态可达。

## 范围外（Out of Scope）

- Unity 渲染体内部（C# 逻辑/shader/美术资产）——蓝束渲染复用 stock 内置，本 spec 不重做渲染；
- 实车/实机安装与验收（L2/L3，需用户另行授权）；
- OEM 签名匹配（AEP 离线加载只要求有效签名）；
- EP40 donor 功能迁移（归 `specs/ep32-multiwindow-migration/`）；
- native il2cpp 补丁的复刻（2026-11-04 决策：本轮不做，留作实车验证事宜——见实现决策 8）；
- ROADTEST 广播加固的**实施**（权限级/签名级/仅 adb 的选型留作实车验证/量产前事宜，本 spec 先按 EP32 现状复刻并保留安全观察）；
- 多车型/多目标批量同步。

## 其他备注（Further Notes）

- **效果图对应关系**：图中车前蓝束 = 词汇表"导航线" = SR 车道带在 Unity 场景中的渲染；本 spec 的决策 3（数据）、4（显示门控）、5（几何）、8（native 配合）共同保证其按图稳定显示。词汇表"导航线所有权/数据源必须链路研究确认"一项，已由 `REPORT.md` F2/F3 审计补齐证据。
- **已决策（2026-11-04）**：native 补丁本轮不复刻、ROADTEST 广播加固留量产前——两项均归入"后续实车验证事宜"；悬而未决仅剩 7 域全量 vs 子集实施。
- **目录名拼写**：日志目录 `Mutwindown` 按需求原文记录（与仓库名 `muwindown` 差一字母）；实施时为一处常量，如需统一改一处即可。
- **安全观察**（继承 EP32 审计）：ROADTEST 广播动态注册无权限保护，同设备任意应用可控；量产前必须走决策地图收口工单评估。
- 实施时把 `docs/ep32-enhancement-audit/`（REPORT/EXPERIENCE/evidence）与 `specs/aep-enhancement-replay/` 随本 spec 一起拷入目标工作区。
