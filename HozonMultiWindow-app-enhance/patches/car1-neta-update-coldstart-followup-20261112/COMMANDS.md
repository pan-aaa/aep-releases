# 命令与验证回执

所有实际命令都在本独占目录写入；无设备命令、生产文件修改、Git、完整 APK 构建、点击、重启、代理或新聊天。

固定解释器：`E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。下列脚本均位于本目录。

1. `prepare_candidate.py`：读取当前生产并冻结 362 文件。固定 Owner r3 SHA256 为 `564d6953795821a748ef5ba74bb06d5b2fccaa729bc6502ffea47f1461734f82`；双重哈希确认复制期间前像不变。
2. `candidate/project/scripts/regenerate_features.py`：冻结原 Java 基线完整生成。首次 Windows CreateProcess 因长 argv 失败，原回执保留。
3. `repair_isolated_generator.py`：仅缩短隔离工程内 argv 的相对路径；保留 receipt 原 argv 和 executedArgv。工具、配置、SDK/宿主检查和 44 源完整生成不变。之后基线通过，194 个生成文件逐一等于冻结生产前像。
4. `implement_candidate.py`：在隔离副本落实 5 Java 改动。最终代码还增加 pending 包复核时 cardDelegated 不挂起 Owner 的短路条件，详见精确 patch。
5. `candidate/project/scripts/regenerate_features.py --install`：完整 44 源生成、SDK 编译、D8 min API 28、反汇编、类型闭包与静态检查，写入仅为 candidate/project。一次中间生成因编辑期间输入变动被防护拒绝，保留失败记录；最终一次输入不变并通过。
6. `review_candidate.py`：导出精确 patch、方法清单、Strict 调用保留与纯 read 不变等静态断言。
7. `finalize_validation.py`：核对最终 44/194、工具/配置、无占位类混入、194 文件安装读回。导出器语法解析，并对既有真实 F10 文件运行：0 新 schema 行、0 拒绝；车上 V221 尚无 music_identity v1，未虚构正样本。
8. `read_apks.py` / `extra` / `v221-oem`：使用哈希匹配的真实 V221 APK 与 original.apk，直接读 DEX 选定类。编译 reader 的一次旧 API 错误回执保留；更正为 dex.classSection 后成功。所有读回 receipt 位于 bytecode/。
9. `reference_raw_media.py`：截图与 media-session 原文只保留在权威 .work，交付只含哈希引用；不修改原始证据。
10. `analyze.py seal`、`analyze.py verify`：对本目录全部交付文件封存与复验，SEAL 与 SEAL-VERIFY 自身不递归纳入。

最终生成明细：`validation/feature-generation-report.json`。基线：`baseline/feature-generation-report.json`。所有尝试及失败原因：`validation/generation-attempts.json`。最终验收：`validation/RESULT.json`。

不运行单元测试，遵循当前授权；SDK 编译与 DEX 静态检查不等同运行/实车验证。日志分析不把 shell 辅助副本与 adb pull 原始文件重复累计，也不把 writer 时间当作观测时间。
