# EP32 增强重建 V1.4.0 — 功能域实现与验收记录

## 2026-11-21 F10 当前融合合同（superseding）

正式融合后，F10目录为 `/storage/emulated/0/Download/zq-log/Mutwindown/`，创建时分钟命名并处理冲突（`mutwindown-日期-分钟[-冲突号].log`），最多3份新格式受管卷、每卷10,000,000B，新建前淘汰最旧受管卷。旧固定名文件保留且不纳入预算、不重命名或删除，目录总量可高于30,000,000B，实际留存时间由写入量决定。

本节仅supersede下列历史F10域行与路径行中的两卷、固定文件名及旧目录合同，不改写2026-11-04实现/验收事实，也不声称三卷融合已构建或实车通过；F1独立合同不在本次修改范围。

## 原发行记录（2026-11-04）

- 依据：`specs/ep32-enhancement-rebuild/spec.md`（决策与验收）+ `specs/aep-enhancement-replay/tickets/`（10 工单验收标准）
- 参照：EP32 AEP V1.3.1（`multiwindow-05.33.33-20261014-1911`，解密载荷 SHA-256 `ffe17329…0af95f6a`）的 F1–F7 逐类 smali 移植
- 本版构建：`multiwindow-05.33.33-20261104-0104`，target `ep32-1.4.0`，产品版本 V1.4.0
- 验收上限：L0 静态（GLOSSARY 证据等级）。运行时行为（Unity 消费 ADAS_SIGNAL、SystemUI 跨进程可见性、落盘文件实际增长、滚动日志实际写出）属 L2/L3，全部表述为"静态接线成立"，不写"已生效"。未安装、未连设备、未连实车。

## 域清单与实现方式

| 域 | 内容 | 实现方式 | 静态验收 |
|---|---|---|---|
| F1 | SR 感知数据落盘 | 参照移植：`EnvironmentData` 新增 `sSrFrameTick/logSRFull/sAppendSR/sResolveLogPath/sCleanupSR` + `print*` 四方法追加钩子；`SrUnityHelper.sendSRData` 每帧直调，与 env_log 解绑 | 调用链闭合见 `audit/evidence/method-diff.json`；stock 0 命中 |
| F2 | SR 四规则门控 + NNP 状态覆写 | 参照移植：`sendSRData` 尾部四规则（nnpState==2；pilotState==2∧lccBand；nnpState==4∧nnpIcon；pilotState==3∧lccBand∧nnpIcon）→ `sendNnpStateOverride("2"/"0")`（propertyId `0x21400844`，ADAS_SIGNAL→Unity "SR"）；`DrivingStatusHelper.updateNnpState/updatePilotState` 状态镜像 | 四规则真值表走查 = 参照包逐指令一致（changed-methods.diff 对照） |
| F3 | SR 避让保留/网格裁剪/诊断 | 参照移植：`makeDecisionPts/computeBandC0AndStore/computeBandC123AndStore/interpDiY/v19GridClip/debugSRD` + 21 静态字段 + hide 分支 2 处 invoke-direct | 与参照包一致；`setEnvironmentData→makeDecisionPts` 闭合 |
| F4 | 路测广播命令中心 | 参照移植：`roadtest` 包 5 类（RoadTestReceiver + 4 ClickListener），不进 Manifest，`MainActivity.onCreate→ssInit` 动态注册，SP `roadtest_sp`，8 命令字 | 8 命令字静态可达（onReceive 反汇编）；Manifest receiver 数 0（manifest.diff 空） |
| F5 | 桌面开关 UI 注入 | 参照移植：`MainActivity.initRightFaultView` 程序化 4 个 50×50 图标按钮 + `WidgetButtonManager` 联动 | 与参照包一致 |

### F5 按钮事实修正（2026-11-04 原型核验，`docs/prototype-roadtest-buttons.html`）

- 4 个按钮位于 **SR 卡片第二页（故障卡页 `fault_root_layout`，与"忽略后排提醒"同页）**，`topMargin=560px`、`leftMargin=90/210/330/450px`——SR 卡默认显示第一页（Unity 车前视图），**需左滑卡片才可见**；SR 卡收起时不可见。
- 第 2 个按钮类名 `SwapClickListener` 有误导：其 `onClick` 实际翻转 **`nnp_icon_on`**（NNP 暂停态色带开关：off=仅 NNP 激活态出色带（蓝）/ on=暂停态也出色带（橙）），图标用 `adas_icon_nnp_active`（蓝，矢量）/`adas_icon_nnp_suspend`（橙，PNG），点击弹对应 Toast；**onClick 内无 setBounds 调用**。
- "换边"（`sSwapSide` 翻转 + `hozon.intent.action.setBounds` level=3）唯一触发点是广播命令 `cmd=swap`（`ssApplySwap` 全仓唯一调用点在 `onReceive`）——**桌面无换边按钮**。spec 用户故事 2"点击换边按钮"与实现不符，继承自 V1.3.1 类名；是否新增真换边按钮待用户决策（A 维持现状改文档 / B 新增按钮重走交付链）。
- 图标实样：①`ss_acc_on/off`（蓝/灰 ACC 圆圈 PNG）②NNP 方向盘蓝/橙 ③`adas_icon_nnp_{nca,noa,mmp}_active`（矢量）④`lcc_band_on/off`（蓝/灰 LCC 圆圈 PNG）。
| F6 | SystemUI 图标强制门控 | 参照移植：`AdasToSysUIDispatcher` 头部门控（isDisable/setIcon* 5 处）、`IntelligenceDrivingManager($1)` 无条件 `mapFullScreenOperation(true)`、`AdasAccView/AdasCcsView/NavRoadSpeedLimitView` 显式 off 上报 | 与参照包一致；关闭路径 7 类图标 + 容器隐藏 |
| F7 | NNP 图标命名模式 | 参照移植：`AdasNnpView`（sInstance + ssModeIcon 4×3 + ssRefresh）+ 13 新资源 ID（9 adas_icon_nnp_* + ss_acc_on/off + lcc_band_on/off） | `resource-semantic-diff.json`：+13 ID、0 值变化；ssModeIcon 12 组合与参照一致 |
| F10 | 统一滚动日志（本版新增实现） | 新写 `RoadTestLog`（`/sdcard/Download/Mutwindown/`，固定两份 `mutwindown_1.log`/`mutwindown_2.log`，单份上限 10,000,000 B，两份全满覆盖较旧者，目录内只保留两份，行格式 = 时间戳 \| 功能域标签 \| 参数键值 \| 实际输出，日志头写入轮转参数）；12 处接线见下表 | 调用图静态可达（method-diff + landing-callers）；F1 `/sdcard/Download/sr/log/` 通道行为不变 |
| native | **未修改**（工单 08 决策 2026-11-04：本轮不复刻 il2cpp 补丁） | libil2cpp.so 与 stock 字节一致 | `native-diff.json`：changed_bytes=0，SHA 一致 |

## F10 接线点（12 处）

| # | 类.方法 | 调用 | 日志内容 | 节流 |
|---|---|---|---|---|
| 1 | RoadTestReceiver.onReceive | ssLogBroadcast | cmd=\<命令字\> | 事件即记 |
| 2 | RoadTestReceiver.ssApplySwap | ssLogSwap | side=\<翻转后\> + action + level=3 | 事件即记 |
| 3 | RoadTestReceiver.ssInit | ssLog("init") | 初始化全状态（lcc_band/nnp_icon/swapSide/nnpState） | 上电一次 |
| 4 | RoadTestReceiver.ssNextNamingMode | ssLogNaming | mode=\<0-3\> name=\<NNP/NCA/NOA/MMP\> | 事件即记 |
| 5 | RoadTestReceiver.ssRefreshAdasIcons | ssLogIcons | adasAlwaysOn + hide7types + container | 事件即记 |
| 6-9 | RoadTestReceiver.ssSaveState/ssSaveLccBand/ssSaveNnpIcon/ssSaveNamingMode | ssLogSwitch(Int) | 键=\<新值\> sp=applied（前后状态沿时间线成对可读） | 事件即记 |
| 10 | SrUnityHelper.sendNnpStateOverride 入口 | ssLogGate | pilot/lcc/nnp/nnpIcon 四输入 + 命中规则 r1-r4/none + override 输出 | 变化即记 + 每 20 次调用 1Hz |
| 11 | EnvironmentData.sAppendSR 尾 | ssLogSR | 路径/字节/卷状态（换卷事件即记；每 20 次追加记 path/bytes/gate） | 换卷即记 + ~5s |
| 12 | EnvironmentData.setEnvironmentData→ssLogGeom()V（新增私有静态方法） | ssLog("geom") | bandC0-C3/laneC0/gridLo/gridHi/diN/holdCnt/sobHit | sSrFrameCnt%20（1Hz） |

## 版本契约（本版实际值）

- 包名 `com.hozonauto.multiwindow`；versionName `3.10.25.1411.534eb14.P`、versionCode 31025（badging 对账）
- 兼容属性 `ro.hozon.car.assembly.version=05.33.33` + `ro.hozon.car.code=5`（AEP 认证头）
- propertyId `0x21400844`；状态枚举 2/3/4；action `com.hozonauto.multiwindow.ROADTEST` / `hozon.intent.action.setBounds`（level=3）
- SP `roadtest_sp`：`adas_always_on`（默认 true）/`naming_mode`/`lcc_band`/`nnp_icon_on`
- SystemUI 图标类型串 type_acc/type_accarrow/type_speedlimit/type_cc/type_pilot/type_nnp/type_adas；状态串 acc_off/cc_off
- 路径：`/sdcard/Download/sr/log/`（F1，5MB 分卷 7 天清理）与 `/sdcard/Download/Mutwindown/`（F10，10MB 双文件轮转）——`Mutwindown` 拼写按需求原文，单处常量
- 资源 ID：+13（`adas_icon_nnp_{nca,noa,mmp}_{active,standby,suspend}`、`ss_acc_on/off`、`lcc_band_on/off`）

## 安全面观察（继承 EP32 审计，量产前必须评估）

- `ROADTEST` 广播动态注册、两参 `registerReceiver`、无权限/包名限制——同设备任意应用可切 ADAS 常显/换边/开关日志；加固选型（权限级/签名级/仅 adb）留作实车验证/量产前事宜（spec 范围外声明）。
- F10 滚动日志与 F1 落盘均写 `/sdcard/Download/` 下目录；总开关均为广播控制（srlog_on/off 控 F1；F10 上车即启用、无关闭开关，按 spec 决策 11）。
