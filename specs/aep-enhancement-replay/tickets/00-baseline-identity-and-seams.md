---
wayfinder:task
Status:closed
---

# 基线身份与接缝类核对

## 问题（Question）

新项目给出基线 APK 后：确认其身份（包名 / versionName / versionCode / 证书 / 车型兼容属性），并核对 11 个接缝类在基线中存在、方法签名未漂移，产出基线档案与接缝对照表。这是全部后续功能域工单的解锁前提——接缝类任何签名漂移都直接改写下游工单的做法。

Blocked by: （无——本图第一张工单，等用户点名新基线 APK）

## 做法（EP32 审计还原）

1. 按 `app-enhance` SOP §0：建立 `input/`、`reference/decoded/`、`target/decoded/`、`out/`、`.work/`、`docs/`；记录 SHA-256、版本、包名。
2. 接缝类清单（EP32 增强触及的既有类，见 `evidence/methods/*.md`）：
   - SR 域：`com.hozonauto.sr.unity.data.EnvironmentData`、`com.hozonauto.sr.util.SrUnityHelper`、`com.hozonauto.sr.util.SrEnvDebugUtil`（只引用）
   - ADAS 域：`AdasToSysUIDispatcher`、`DrivingStatusHelper`、`IntelligenceDrivingManager($1)`、`AdasAccView`、`AdasCcsView`、`AdasNnpView`、`NavRoadSpeedLimitView`
   - 宿主：`com.hozonauto.multiwindow.MainActivity`、`manager.WidgetButtonManager`
3. 对每类列出本图后续工单要改的方法描述符（如 `sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V`），标注 一致 / 漂移 / 缺失 三态。

## 版本契约（不得照抄）

- 包名 `com.hozonauto.multiwindow`、OEM versionName、车型兼容属性（EP32 为 `ro.hozon.car.assembly.version=05.33.33` + `ro.hozon.car.code=5`）。
- 布局 ID（EP32：`fault_root_layout=0x7f090138`）、`ap_datatype_package` 结构体。

## 验收

- 基线档案表 + 接缝签名对照表落 `evidence/`（新项目）；
- 漂移/缺失项逐条列出，并写明对哪张下游工单构成阻塞。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

本重建项目实例化：基线 `HozonMultiWindow-app-enhance/input/original.apk`（SHA 与 V1.3.1 认证头 stockApkSha256 一致）；接缝 12 类全部一致无漂移（对照表 `HozonMultiWindow-app-enhance/docs/baseline-and-seams.md`）。验收达成。
