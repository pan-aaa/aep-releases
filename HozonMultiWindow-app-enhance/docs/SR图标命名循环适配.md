# SR 图标命名循环适配

日期：2026-12-02（Asia/Shanghai）

## 结果与范围

沿用现有第三按钮和单个四档记忆槽。循环标签与图标同步刷新，原待机、工作、暂停图形与颜色逻辑保留；第四按钮仍只控制 LCC 色带。没有增加车辆能力设置或实车状态探测。

| 四档索引 | Pilot/LCC 显示分支 | NNP 显示分支 |
|---:|---|---|
| 0 | LCC | NNP |
| 1 | NCA | NCA |
| 2 | NOA | NOA |
| 3 | MMP | MMP |

两组共用 roadtest_sp 中既有 naming_mode 值；保存与恢复继续使用原偏好流程。1/2/3 跨显示分支仍分别为 NCA/NOA/MMP；索引 0 按当前显示分支解析，旧 NNP 用户的既有选择和默认行为保留。

## 显示分支门禁

先经过既有整体隐藏门禁；只有原绘图路径实际选中 Pilot 图标时，命名消费者才判为 LCC 分支。静态分支对照如下：

| NNP 模式 | Pilot 模式 | 原显示路径 | 命名分支 |
|---:|---:|---|---|
| 任意整体隐藏组合 | 任意 | 整体隐藏 | 不进入 Pilot 分支，保留原隐藏行为 |
| 0 | 1、2、3 | Pilot 图标 | LCC |
| 1 或 4 | 2 或 3 | Pilot 图标 | LCC |
| 其他值或组合 | 任意 | 原 NNP、默认或隐藏路径 | 保留原行为，不强制映射成 LCC |

## 维护源、选源与消费者

1.3.1 当前正式维护接缝为 target/decoded 下的 AdasNnpView.smali、RoadTestReceiver.smali、NamingModeClickListener.smali；full/SR 从同一当前宿主路径消费。production.scope-source.json 将三项列为 project/host 的 assembly 输入，摘要与当前文件一致。

1.2.1 full 与 SR 通过 metadata/profiles/shared/legacy121/current.json 选中各自 changes.json、COMPONENTS.json 和 provider 清单。RoadTestReceiver 使用新内容寻址 provider 0e1afc0613de7c3b20ac76a797bb8cf6081a97937a2b0031bcd635170610e53a.smali；NamingModeClickListener 使用 952f171c2a00c7e11ffdf7ba6015fe95a863874a330666190de98afc4a2d84d8.smali。AdasNnpView 按既有方法补丁机制应用新修订，full/SR 的 afterSha256 均为 d844f7454034b8f473a302f0d2351b8efc8b7a7cfec67d71530864aa1e6e2fc7；新版本化内容保存在对应 provider 文件中。FACT_PINS 与 full/SR changes、COMPONENTS 选择同步更新。旧 provider、冻结前像、release-preimages 和历史记录未覆盖；V234 历史音乐比较基线未更换。

production.scope-source.json 的音乐当前摘要按已接收的 .work/feature-generation-bffsgkzs/report.json（status=passed、installed=true、inputsUnchanged=true）核对；本轮没有重跑音乐生成。音乐变更增量为 15 个类、generation/assembly 各一项，共 30 个阶段摘要：HistoricalLyricsClient 的 Cancel、Document、FetchFailure、MatchFailure、Variant；McLyricEngine 本体及 $3、$4、$5、$6、NativeMetadataPause、PausedDisplay、PendingNative、PendingState；SourceDirectory。该范围与命名宿主条目分开维护。

本次涉及的正式文件：

- target/decoded/smali_classes2/com/hozonauto/adas/view/AdasNnpView.smali
- target/decoded/smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali
- target/decoded/smali_classes2/com/hozonauto/multiwindow/roadtest/NamingModeClickListener.smali
- metadata/profiles/shared/legacy121/current.json 与新增的三个内容寻址 provider 修订
- metadata/profiles/full/legacy121/changes.json、COMPONENTS.json
- metadata/profiles/sr/legacy121/changes.json、COMPONENTS.json
- scripts/package_inputs_legacy121.py（FACT_PINS）
- metadata/isolation/production.scope-source.json
- 本报告

changes.json 与 COMPONENTS.json 经当前工作树 JSON 更新后存在较宽的格式差异；本次没有从 HEAD 重建它们，以免丢失并行已交回的音乐改动。主线复核应以语义记录、绑定和方法差异为准。

## 局部汇编与验证

复用 metadata/local-tools.json 指定的 JDK 17 与 apktool 2.12.1 JAR，并复用已验证 VerifyLayout.java 中的 brut.androlib.src.SmaliBuilder(File, 28)、DexBuilder、FileDataStore 调用方式。独占临时目录为 E:/muwindown/.work/sr-naming；其中 legacy121/target/decoded 只包含按内容摘要核过的三份映射宿主副本。

- <code>C:\Program Files\Microsoft\jdk-17.0.18.8-hotspot\bin\javac.exe -cp E:\muwindown\HozonMultiWindow-app-enhance\.tools\apktool\apktool-2.12.1.jar -d E:\muwindown\.work\sr-naming E:\muwindown\.work\sr-naming\AssembleNamedHosts.java</code>：exit 0。
- <code>java.exe -cp "E:\muwindown\.work\sr-naming;E:\muwindown\HozonMultiWindow-app-enhance\.tools\apktool\apktool-2.12.1.jar" AssembleNamedHosts E:\muwindown\.work\sr-naming\legacy121\target\decoded E:\muwindown\.work\sr-naming\legacy121-naming-hosts.dex smali/com/hozonauto/adas/view/AdasNnpView.smali smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali smali_classes2/com/hozonauto/multiwindow/roadtest/NamingModeClickListener.smali</code>：exit 0；输出 13,320 bytes，SHA-256 e7829263b49a3c069c1c5709978ebfe72664b8189d5a467e6b0199ac0b35682d。
- <code>java.exe -cp "E:\muwindown\.work\sr-naming;E:\muwindown\HozonMultiWindow-app-enhance\.tools\apktool\apktool-2.12.1.jar" AssembleNamedHosts E:\muwindown\HozonMultiWindow-app-enhance\target\decoded E:\muwindown\.work\sr-naming\current-naming-hosts.dex smali_classes2/com/hozonauto/adas/view/AdasNnpView.smali smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali smali_classes2/com/hozonauto/multiwindow/roadtest/NamingModeClickListener.smali</code>：exit 0；输出 13,672 bytes，SHA-256 cd7c381e4137aa51fd8c12b3280dda487a361309e7a33442f2aeb7b3302c65b3。
- 已有 full/SR profile 解析检查 exit 0（full 344 项/308 providers；SR 87 项/66 providers）；当前输入未变，没有重复运行。
- 已有 git diff --check exit 0；本轮未重做。

先前尝试 org.jf.smali.Main assemble 返回 exit 1；该 JAR 中对应 Main 不是可直接运行的 CLI。现已改用同一 JAR 内受验证的 SmaliBuilder API，两个版本化宿主集合均成功写出 DEX。一次 PowerShell 汇编驱动字符串解析错误在启动汇编前修正；没有改动正式源码。

## 未验证范围与临时文件交接

未做 APK/AEP 完整出包、单元测试、ADB 或设备操作；原厂 Pilot/LCC 实车表现不在本轮范围。两版局部汇编只覆盖三个命名宿主，不代表整包集成验收。

临时汇编证据位于 E:/muwindown/.work/sr-naming，后继消费者为主线统一接收与出包会话，用于复核六个映射宿主的局部 DEX 和摘要。主线确认复核完成且不再有出包或追溯消费者后再清理；在确认前保留。命名源与必要生成写窗现已释放。