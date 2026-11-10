---
name: app-enhance
description: "Android APK 增强、功能注入、AEP 本地打包、作者资料与 VIN 发码，以及经授权通过 ADB 实车验收。"
---

# App Enhance

基于原 APK 完成业务增强，接入运行时注入库，再生成 AEP。本目录附带打包配置、预编译 ARM64 运行库、配套 smali 和工具，无需相邻源码仓库或此前会话上下文。分发 ZIP 不含平台公钥；缺失时请通过私下渠道提供美式显示的本车 VIN，与美式作者联系并申请签名公钥，取得 `platform-public.pem` 后放入本 skill 的 `assets/` 目录，再开始构建。此处申请的文件是打包所需的平台公钥，与开发者自行生成的作者签名密钥不同；不要自行生成替代平台公钥，不将完整 VIN 写入公开记录或分发包。

## 工作根目录与记录

为任务确定一个工作根目录 WORK_ROOT。用户指定已有工程时直接使用；只有 APK 时，在同级建立 `<APK文件名>-app-enhance`，将原件只读保存在 `input/original.apk`；只有历史线索时，先核实文件、版本和摘要。读取工程的 AGENTS、进度和构建说明，检查 Git 状态并保留无关修改。已有工程沿用原构建入口，新工程按 [首次制作](references/first-package.md) 操作。

推荐目录为 `input/`、`reference/`、`target/`、`metadata/`、`out/`、`.work/` 和 `.local/aep/`。所有发行命令都在 WORK_ROOT 执行，调用脚本时使用绝对路径。原件和 reference 保持不变，含中文或空格的路径作为一个参数传入。Windows PowerShell 可将 `python3` 换为 `py -3`；Windows 尚未完成实际构建验证。

过程记录在 `WORK_ROOT/docs/app-enhance-work-log.md`，用 `assets/work-log-template.md` 建立或追加。多 worker 任务由协调者统一写入，不并行覆盖。记录授权、基线、工具版本、关键命令、失败原因、修改、验证和未执行场景，不记录作者凭据正文、完整激活码或完整 VIN。未获授权不自动提交、推送、安装或执行设备操作。

## 按需资料

1. 任何任务先读 [SOP](references/sop.md)，确认输入、目标和授权。
2. 新作者或独立 APK 工程读 [首次制作](references/first-package.md)，准备工具和作者资料，明确选择免费或需激活模式。
3. 修改 smali、DEX、SO、Manifest 或注入入口读 [smali](references/smali.md)。先核对原注册组件，再接入预编译运行库，不以新增 Manifest 声明代替真实入口。
4. 描述、兼容条件与稳定增强身份读 [metadata](references/metadata.md)；最终 APK 签名读 [signing](references/signing.md)。
5. 完整打包、验证和发码读 [AEP 操作](references/aep.md)。新工程使用 `scripts/build_aep.py`，不自行重写一套封装流程。
6. 用户明确告知已连接实车并授权 ADB 验收时，读 [设备验证](references/device-validation.md)，按实车连接、广播导入、终态日志、挂载摘要和功能检查完成验证；本次只要求更新技能不构成设备操作授权。遇到失败读 [常见问题](references/troubleshooting.md)。

## 交付要求

- 每个发行包对应一个最终 APK、同名发行记录和 AEP。完整构建检查以最终签名 APK 为准，不用工作副本代替；生成自检、独立结构检查和设备运行分别记录结果。
- `libaep.so` 和 `RuntimeInjector.smali` 共同组成应用增强运行包必需的运行时注入库，制作免费包和需激活包都要接入。skill 附带 `arm64-v8a` 预编译文件，作者无需编译运行库；目标含其他 ABI 时暂停，不删除原库或混用架构。
- 运行库必须接入原已注册组件的早期入口。完整构建会检查最终 APK 的配套 smali、ABI、库条目、对齐和指定入口；是否覆盖全部组件与进程，仍须对照原 APK 审查。
- 作者凭据生成一次，后续构建和更新继续使用。永久激活码绑定作者公钥、稳定的 `enhancementId` 和美式提供的 VIN。普通更新保持作者公钥和增强 ID 不变；更换作者公钥或增强 ID 后需要重新发码。
- 免费包选择 `none`，需激活包选择 `vin`，每次构建都通过必填参数明确指定。发码使用 `.local/aep/author-private.pem`；`assets/platform-config.json` 是内置打包配置，保持原样。
- 作者凭据和实际激活码只留在本地受限目录，不提交、上传中心或加入 skill。公用运行库和公开发行配置可以分发。
- 源码工程 `out/` 不提交。应用中心接收 AEP 和对应索引；发布、安装、ADB、推送和远端清理分别需要授权。
- 不新增或运行单元测试，不删除失败断言或伪造设备信息。缺少运行证据时注明未验证，不把打包成功描述为功能已生效。

## 快速入口

需要 Python 3.11+、完整 JDK 17+、Android SDK build-tools 和 apktool 2.12.1 JAR；不需要 NDK 或额外 Python 依赖。先按首次制作资料准备原 APK、增强工程、真实元数据和注入入口。`<skill>` 替换为本目录的绝对路径，命令从 WORK_ROOT 执行：

~~~text
python3 <skill>/scripts/aep_keys.py author --id <stable-author-id> --name <author-name> --profile-template <skill>/assets/author-profile-template.json
python3 <skill>/scripts/install_runtime.py --decoded target/decoded --smali-dir smali --abi arm64-v8a
python3 <skill>/scripts/build_aep.py --decoded target/decoded --original-apk input/original.apk --metadata metadata/aep.json --build-id <build-id> --target <target> --activation-mode none --runtime-entry "L<原注册入口类>;->attachBaseContext(Landroid/content/Context;)V" --apktool-jar <apktool_2.12.1.jar> --abi arm64-v8a
python3 <skill>/scripts/aep.py verify "out/<AEP file>.aep" --mode structure
~~~

需要激活时将完整构建参数 `--activation-mode none` 改为 `--activation-mode vin`，使用新的 build-id 和发行时间。生成后再发码：

~~~text
python3 <skill>/scripts/aep_license.py issue --aep "out/<需激活 AEP>.aep" --vin <美式显示的VIN> --output .local/aep/licenses/<license-id>.txt
python3 <skill>/scripts/aep_license.py verify --aep "out/<需激活 AEP>.aep" --vin <美式显示的VIN> --code-file .local/aep/licenses/<license-id>.txt
~~~

`install_runtime.py` 只复制运行库文件，入口由作者手工接入。`--runtime-entry` 填写实际已接入的方法，有多个入口时重复传入。相同文件标签在同一分钟会产生重名文件，需要使用新的发行时间。普通更新继续使用原作者凭据；删除 APK 时用 `aep.py remove` 同步清理 AEP。详细操作和恢复步骤见对应资料。
