# APK baseline: EP32 target and EP40 donor

当前输入位置（2026-12-01）：EP32读取 `E:/muwindown/HozonMultiWindow-app-enhance/input/original.apk`；EP40 donor读取 `E:/muwindown/HozonMultiWindow-app-enhance/input/baselines/originals/application-3.08.16/com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk`。下文旧文件名、原命令和测量结论为历史事实；真实脚本已迁接这两个输入，本次只整理路径，未重跑原分析或实车验证。

现行路径（2026-11-29实际迁接）：本页列出的工作区根静态报告、paths/strings/classes和六个分析辅助脚本已移到 `E:/muwindown/排查/双版本静态对照`；报告原字节保留，下面历史测量/原命令按当时事实保留。分析脚本从自身目录定位报告、从工作区根读取原APK，提取目录已实际迁为同级EP32提取/EP40提取，调用不再依赖cwd；本次未重跑分析。 六个现行源码名为APK静态分析.py、DEX文本提取.py、DEX类名提取.py、路径差异.py、特征摘要.py、功能线索筛选.py；均同目录唯一原件，历史.tmp脚本名按原治理迁移映射查。逐文件映射见原治理CURRENT-COORDINATION.json/staticComparisonShallowMigration1129。 原根临时名$a/$b内各五份APK资产配置现分别实际迁为[EP32配置](../../../排查/双版本静态对照/EP32配置)与[EP40配置](../../../排查/双版本静态对照/EP40配置)；十份原字节均与本报告既有assets条目SHA一致，原根已不存在。

日期：2026-11-02  

范围：只读静态核验。未安装、未连接 ADB、未推送、未修改 APK。

## 身份与摘要

| 人工映射 | 文件 | 大小 | SHA-256 | 包名 | versionName / versionCode |

|---|---|---:|---|---|---|

| EP32 target（用户已确认） | `E:\W桌面\车机项目\muwindown\HozonMultiWindow.apk` | 206,714,938 | `28F517575A421F21753A8F26ACD103CBFFD86BE9DC2FA1B2B9D038AA8E3E3811` | `com.hozonauto.multiwindow` | `3.10.25.1411.534eb14.P` / `31025` |

| EP40 donor（用户已确认） | `E:\W桌面\车机项目\muwindown\com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk` | 191,450,397 | `07D5CB9B6D9F6BDB6369B449F941A2F14261D54F138B9036A64624008EE95386` | `com.hozonauto.multiwindow` | `3.08.16.1340.3421671.P` / `30816` |

两个 APK 的包名相同、签名相同，但版本号分别为 3.10.25 和 3.08.16。版本号顺序不能反推车型归属；本报告按用户确认的 EP32/EP40 映射使用。

## 签名

`apksigner verify --print-certs` 对两包均报告同一 signer：

* DN：`EMAILADDRESS=cockpitSoftware@hozonauto.com, CN=CockpitSoftware, OU=IntelligentInstitute, O=HozonAuto, L=ShangHai, ST=ShangHai, C=CN`

* SHA-256：`3a125d88fdefe160d3a3486530e6959dea1f02c4d7f0e824080e030cf5448139`

* SHA-1：`634dab89fdd0de97f803f1752c6cbd8443f645b0`

* MD5：`b0165482977f83c650eb9f2ee5e6ccab`

这证明两包属于同一签名身份/发布链；不能证明它们可在目标车辆互换安装。

## Manifest 入口与组件

两包均为 `compileSdk/targetSdk 30`，最低 SDK 28，`arm64-v8a`，使用库 `com.hozonauto.cdcs.swc.navi`。共同入口/组件为：

* Application：`com.hozonauto.multiwindow.App`

* Launcher Activity：`com.hozonauto.multiwindow.MainActivity`，`MAIN` + `LAUNCHER`，`launchMode=3`

* Services：`com.hozonauto.multiwindow.ListenDiedService`、`com.hozonauto.multiwindow.service.MultiWindowService`

* MultiWindow service action：`com.hozonauto.multiwindow.action.multiwindow`

* Activities：`com.hozonauto.netahome.dockcard.test.DockCardTestActivity`、`com.unity3d.player.UnityPlayerActivity`

* Providers：`com.hozonauto.maplibs.navi.NavContentProvider`、`androidx.lifecycle.ProcessLifecycleOwnerInitializer`

关键 Manifest 差异：EP40 多出 `com.sensorsdata.analytics.android.sdk.data.SensorsDataContentProvider` 及 `MainProcessName`/`version` 元数据（6.0.2-tv）；两包 Unity `build-id` 不同（EP32 `660da307-4126-4625-8a0b-949e741aa2f8`，EP40 `d9681162-bdb1-4c56-be7d-c29cb8e4adea`），Activity theme/resource ID 也不同。权限集合和主要组件名称在 aapt 输出中一致，不能据此判定车型开关。

## DEX、原生库与资源

| 类别 | EP32 | EP40 | 观察 |

|---|---:|---:|---|

| ZIP 条目 | 3,097 | 3,648 | 资源集合不同 |

| DEX | 3 个，14,133,348 bytes | 3 个，14,754,056 bytes | `classes*.dex` 三个均 hash 不同 |

| `lib/arm64-v8a` | 9 个，68,104,232 bytes | 9 个，68,356,712 bytes | `libRSSupport/libffavc/libmain/libmmkv/librsjni/librsjni_androidx` 相同；`libil2cpp/libpag/libunity` 不同 |

| `res/` | 2,661 个，14,264,326 bytes | 3,220 个，17,122,634 bytes | EP40 多出 559 个资源条目 |

| `assets/` | 247 个，172,806,707 bytes | 239 个，152,413,482 bytes | 两包均含 Unity/车型资产 |

| `resources.arsc` | 2,295,136 bytes | 2,040,952 bytes | hash 不同 |

| `AndroidManifest.xml` | 15,676 bytes | 16,492 bytes | hash 不同，差异含 SensorsData provider/Unity build-id |

精确逐条比较：EP32 独有 1,327 条，EP40 独有 1,878 条，共同路径中 862 条 hash 改变。完整清单、大小、CRC、SHA-256 在 `apk-static-analysis.json`，集合差异在 `apk-static-diff.json`。

原生库的关键 hash/大小详见分析 JSON；其中 `libil2cpp.so` EP32 44,298,576 bytes、EP40 44,501,504 bytes，`libpag.so` EP32 3,082,744、EP40 2,804,488，`libunity.so` EP32 16,912,984、EP40 17,240,792。

## 车型/功能开关线索（仅静态证据）

两包都含 EP32、EP36、EP40、EP41 文字/资源线索以及 NNP、ADAS、音乐、导航、全景（`com.hozonauto.panoramic`）相关符号。按 ZIP 路径计数：

| token | EP32 APK | EP40 APK | 代表性证据 |

|---|---:|---:|---|

| `ep32` | 75 | 367 | `assets/ep32_normal_chundian`、`ownvehicle_ep32_zengcheng`、`belt/ICU` 资源 |

| `ep36` | 42 | 149 | `assets/ep36_normal*`、`belt_car_model_ep36*` |

| `ep40` | 10 | 10 | `assets/ep40_drivemode`、`ep40_normal_siqu/zengcheng/wingspan` 及 manifest |

| `ep41` | 8 | 12 | `assets/ep41_normal`、`ownvehicle_ep41`、EP41 ICU 图标 |

EP32 target 的资源更集中于 Unity/车型资产（总 assets 较大），EP40 donor 的 `res/` 包含更多带主题后缀的 UI 资源（例如 `*_comfort_night`、EP32/36/41 large car icons）。这些只是编译进包的候选资源；未发现足以证明运行时选择哪一车型的单一开关，不能把文件名或字符串直接当作车型归属。

## 工具与证据路径

* 7-Zip 25.01 (`C:\Users\W\scoop\shims\7z.exe`)，`7z l -slt`：ZIP 条目、大小、CRC。

* Android SDK Build Tools 36.1.0：`C:\Users\W\AppData\Local\Android\Sdk\build-tools\36.1.0\aapt.exe`（`aapt dump badging/xmltree`）和 `apksigner.bat`（`verify --print-certs`）。

* Python 3.14.5 (`C:\Users\W\AppData\Local\Programs\Python\Python314\python.exe`)：`analyze_apks.py`，生成 `apk-static-analysis.json`/`apk-static-diff.json`。

* Java 17.0.18 可用；未使用反编译器。`apktool`、`aapt`、`apkanalyzer` 不在 PATH；aapt/apksigner 通过 SDK 绝对路径替代。未安装工具、未联网下载。

* Manifest/元数据/证书原始可复核输出：`ep32-manifest.txt`、`ep40-manifest.txt`、`ep32-badging.txt`、`ep40-badging.txt`、`ep32-cert.txt`、`ep40-cert.txt`。

## 未知/需实车或用户补充

1. 未知：EP32/EP40 运行时真正读取的车型开关、系统属性、远端配置和资源选择路径；需实车日志/系统属性或用户提供配置。

2. 未知：两包在 EP32 目标车上的安装兼容性、签名权限授予、系统分区要求和 NNP/SR/音乐/应用框实际行为；需实车验证。

3. 未知：同名资源在不同 RRO/系统资源包覆盖后的最终外观；静态 APK 不能确认。

