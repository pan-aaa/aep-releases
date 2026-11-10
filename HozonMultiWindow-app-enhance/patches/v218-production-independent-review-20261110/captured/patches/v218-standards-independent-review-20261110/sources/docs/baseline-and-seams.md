# 基线档案与接缝对照表（工单 00 交付物）

## 基线身份（input/original.apk）

| 项 | 值 |
|---|---|
| 文件 | `HozonMultiWindow.apk`（仓库根，拷贝为 `input/original.apk`） |
| SHA-256 | `28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811` |
| 与原 V1.3.1 AEP 认证头 `stockApkSha256` | **一致**（同一 stock 基线，可直接逐类移植） |
| 包名 / versionName / versionCode | `com.hozonauto.multiwindow` / `3.10.25.1411.534eb14.P` / 31025（badging 对账一致） |
| 兼容属性 | `ro.hozon.car.assembly.version=05.33.33` + `ro.hozon.car.code=5` |
| DEX 结构 | classes.dex / classes2.dex / classes3.dex；smali 类数 11095（与原审计一致） |
| 参照物 | `.aep-verify/enhanced-payload.apk`（V1.3.1 载荷，SHA `ffe17329…0af95f6a`） |

## 接缝签名对照（stock 解包 vs 参照解包 diff 实证）

| 接缝类 | DEX | 方法描述符核对 | 结论 |
|---|---|---|---|
| `com.hozonauto.sr.unity.data.EnvironmentData` | classes3 | `setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V`、`printLanes/printDynamicObjs/printStaticObjs/printSRLineObjs(ZZ)V` | 一致（参照 diff 命中） |
| `com.hozonauto.sr.util.SrUnityHelper` | classes3 | `sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V`、`sendCarPropertyValue(Landroid/car/hardware/CarPropertyValue;)V` | 一致 |
| `com.hozonauto.adas.AdasToSysUIDispatcher` | classes2 | `isDisable()Z`、`setIconVisible/setIconStatusAndVisible/setIconSpeed` | 一致 |
| `com.hozonauto.adas.DrivingStatusHelper` | classes2 | `updateNnpState(I)V` / `updatePilotState(I)V` | 一致 |
| `com.hozonauto.adas.IntelligenceDrivingManager` / `$1` | classes2 | `onSRCarCardShow(Z)V` / `onConnectCallback(Z)V` | 一致 |
| `com.hozonauto.adas.view.AdasAccView` / `AdasCcsView` | classes2 | `updateStatus()V` | 一致 |
| `com.hozonauto.adas.view.AdasNnpView` | classes2 | `initView/on nnpOnState/nnpStandbyState/nnpSuspendState/setCurrentStatus(II)` | 一致 |
| `com.hozonauto.adas.view.NavRoadSpeedLimitView` | classes2 | `setRoadLimitSpeed(Ljava/lang/String;)V` | 一致 |
| `com.hozonauto.multiwindow.MainActivity` | classes2 | `onCreate(Landroid/os/Bundle;)V`、`initRightFaultView()V`；`fault_root_layout=0x7f090138` | 一致 |
| `com.hozonauto.multiwindow.manager.WidgetButtonManager` | classes2 | `init/refreshStatus/lambda$addListener$4$WidgetButtonManager` | 一致 |
| 新增（roadtest 包 5 类 + F10 RoadTestLog） | classes2 | 见 `evidence/method-diff.json` added_classes/added_class_methods | stock 0 命中 |

漂移/缺失项：**无**（同一 stock 基线 + 参照 diff 实证 41 文件仅静态字段初始化器表示差异）。下游工单无阻塞。

## 本版构建产物身份

| 产物 | SHA-256 | 大小 |
|---|---|---|
| `out/multiwindow-05.33.33-20261104-0104.apk`（已签名） | `f66185a9ab42a3771593d2bdaec2e06882c6d530fcb1615a770cfd0e74c4cc61` | 207,042,497 B |
| `out/多窗口桌面-哪吒 L（EP32）-V1.4.0-2026-1104-0104.aep` | `cacaa37f6c8e72fcb089d0e0c08067a0d634809f2994187e7a2cceeccbdc542a` | 207,045,128 B |
| 证书 | `CN=App Enhance Signing`，SHA-256 `7b3ed7c8e28a3fab8dd157c1c3bab6aa93b6c5e962a3d51c8b9b4f59825951f7`（keystore 在 `.local/`，不入库） |
