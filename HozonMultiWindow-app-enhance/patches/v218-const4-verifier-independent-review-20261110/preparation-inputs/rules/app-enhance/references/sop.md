# Android APK 增强 SOP

本 SOP 适用于已有工程、原 APK 和历史线索三种输入。交付时保留工程与产物的来源记录，分别说明构建、AEP 检查、挂载和实际运行结果。首次制作读 [从原 APK 生成首个 AEP](first-package.md)，无需相邻源码仓库。

## 0. 确认输入和工作根目录

读取或用 `assets/work-log-template.md` 建立 `WORK_ROOT/docs/app-enhance-work-log.md`，记录输入路径、来源、SHA-256、包名、versionName、versionCode、目标系统、车型、ABI 和本次授权。已有 Git 工程先检查分支、未提交改动和已发布基线，保留无关修改。多人并行处理时，由协调者维护这份记录。

工具要求为 Python 3.11+、完整 JDK 17+、Android SDK build-tools 和 apktool 2.12.1。skill 提供 arm64-v8a 预编译运行库，无需 NDK。记录实际工具版本、完整路径、用途和可用状态，以及关键命令、失败原因、处理方式和复查结果，不记录私钥、实际激活码或完整 VIN。

```text
input/original.apk   原始输入，只读
reference/decoded/   未修改原APK的一次性解包，日常不重新生成
target/decoded/      当前可维护增强工程
metadata/            非秘密资料与兼容条件
out/                 最终APK、构建记录、AEP及结果
.work/               临时工作副本、最终重提取与日志
.local/aep/          本作者凭据与激活码
```

将解包工具版本、原 APK 摘要和命令写入 `reference/SOURCE.md`。原输入、reference、当前 target 和上次发布 APK 分别代表不同基线，保留各自内容。缺少原厂基线时明确说明，不将当前增强 APK 当作原件。

## 1. 建立双重基线

比较 OEM reference、target 和上次发布 APK，核对原类、资源、行为，以及当前增强、生成类、接线和必须保留的内容。版本和摘要以包内实际内容为准。target 与发布 APK 有冲突时，先确认交付基线，不自行覆盖。目标不是 ARM64，或原件含其他 ABI 时暂停，不删除原库改变支持范围。

## 2. 分析并实施

写清触发条件、预期变化、适用范围和需要保留的行为。追踪入口、状态读写、OEM 与 SDK 调用、UI 消费、退出和错误路径。按最小范围修改，检查共享方法的全部调用方，以及初始化、恢复、销毁和缓存行为。

作者编写的 Java 是其生成 smali 的源代码，修改 Java 后重新生成；原宿主 smali 按方法维护，不用历史整文件覆盖。运行时注入库的预编译文件保持原样，在实际入口手工调用 `RuntimeInjector.initialize(Context)`，详见 [smali 修改与审查](smali.md)。ROOT 仅挂载 APK 不会刷新 PackageManager 缓存，新增 ApplicationName 或 LAUNCHER 声明不能代替接线。

## 3. 每目标静态与构建检查

已有工程执行唯一完整构建入口；独立工程用 `scripts/build_aep.py`，真实参数见首包教程。禁止新增/运行单元测试，不修改检查条件掩盖问题。

- 宿主 smali 和作者新增类汇编成功，类、方法描述符和调用链位于正确 DEX；
- 原包名、版本和摘要与 metadata 一致，模板占位内容已替换；
- 运行库为 ARM64，JNI、ELF、ZIP_STORED、ZIP 与 ELF 的 16 KB 对齐、预编译文件摘要均检查通过；
- 最终 APK 对齐、签名和验签后，重新提取全部 DEX、入口、资源和 Manifest，不用构建目录替代；
- 指定 runtime-entry 位于业务初始化之前，不被分支跳过或宿主异常处理吞掉；对照原包审查全部组件和进程覆盖，工具不能自动证明矩阵完整；
- 与 OEM 和上次发布 APK 比较，解释非预期的类、资源和 SO 变化；
- 按改动列出启动、保存恢复、无效数据、生命周期、释放和错误路径的运行场景；未运行时明确标注，不以构建代替。

Windows路径用单参数和PowerShell `&`，不假设bash/grep/sed存在。脚本支持Windows不代表本次Windows实际运行验证通过。

## 4. AEP 离线交付

每个 AEP 来自一个最终签名 APK、同次构建记录和稳定增强资料。完整入口一次完成运行库安装、回编译、签名、最终检查、记录和 AEP 打包，无需另跑手工流程。已有签名 APK 的分步集成先执行 `check_apk.py`。

作者凭据生成一次，后续签包和发码继续使用。APK 签名 keystore 与作者凭据独立，公开打包配置由 skill 提供并保持原样。每次用必填参数指定 `none` 或 `vin`，决定 activationMode；普通更新保持 enhancementId 稳定，不以发行时间、文件名或摘要生成新 ID。

分别记录 create 生成自检和 structure 独立检查结果，后者不检查 APK 载荷。生成或检查失败时保留排错材料，不交付未完成的包，具体操作见 [AEP 本地操作](aep.md)。out 不混入源码；发布需另获授权，只交 AEP 和 schemaVersion=2 的索引，不自动删除远端历史文件。

## 5. 发布元数据和交付记录

元数据见 [发布元数据与车型映射](metadata.md)。只新增或替换授权目标，工程重命名不改变原包名、车型、原厂兼容条件和历史描述。

| 证据 | 可确认 | 不能确认 |
| --- | --- | --- |
| 源码/smali diff | 修改与静态接线 | 能安装/实际运行 |
| 回编译、对齐、签名 | 组装和签名有效 | 系统接受/业务正确 |
| 最终APK检查 | 交付包真实类、入口、运行库及内容 | 全部设备行为与人工入口范围完整 |
| AEP create / structure | 分别为生成自检/独立结构验证 | native实际导入、挂载或实车结果 |
| 设备终态/摘要/目标日志/记录 | 已执行场景中的结果 | 未覆盖车型和环境 |

交付前更新工作记录，列出 target、build-id、APK 与 AEP 各自的 SHA-256 和大小、工作区状态、命令退出码、未验证场景和恢复结果。获授权的设备操作按 [设备验证](device-validation.md) 执行，失败时查 [排错](troubleshooting.md)。没有运行证据时只报告构建结果；提交和推送按对应授权执行。
