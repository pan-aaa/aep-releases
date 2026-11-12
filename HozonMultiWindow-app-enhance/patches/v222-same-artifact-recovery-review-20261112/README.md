# V222 同成品续验准备

这是仅准备的独占审查交付，当前未运行续验。最初两份草稿曾暂存 `C:/Users/W/.codex/build-cache/v222-recovery-review-staging-20261112/`，空间恢复后已完整迁入正式目录 `E:/muwindown/HozonMultiWindow-app-enhance/patches/v222-same-artifact-recovery-review-20261112/`，C盘不留重复实现。root 验收封存后向唯一 builder 发出开始授权；在正式目录外运行 driver 会被拒绝。

原完整入口只调用过一次，构建阶段退出码为 0，已生成四件成品。最终核验在 `verify_release.py:201` 反汇编历史上版 DEX 时失败；其701字节日志不完整，外层225字节 stderr 包含 ENOSPC。原审计 `entry-result.json` 和外层 `original-entry.result.json` 均缺失。原入口和原最终核验的退出码保留 null；主会话所见 session59789 终态1是外层观察，不能替代这两个退出码。

现有 `build_release.py --verify-existing-audit` 的既有合同要求原 entry-result 可读且退出码1，本次不能使用。该准备不改动 `build_release.py`、`verify_release.py`、`reverify_release.py` 或其断言，不给旧合同加例外。driver 在新的 `.work/reverify-v222-recovery-*` 直属审计中直接完整运行固定原版 `verify_release.py`，只改写新 invocation 内原 scratch 环境路径并扩充保护证据；原 build command 仅作为来源保留，不执行它。

接收必须全部满足：

1. 原 V222 冻结摘要及14679输入、11项证据、原 invocation 的14682保护值保持；实际运行原 freeze_inputs.py --check 的前后退出码都为0。
2. 原失败审计完整文件集合、大小与SHA保持，原缺失结果继续缺失；四件 V222 和四件 V221 成品大小与SHA保持；所有 out 文件集合、大小与mtime前后相同。这里对全部历史 out 使用原合同的大小/mtime保护，不冒称全部历史文件均做了SHA重放。
3. 原 verify_release.py 在新审计完整退出0，最终报告覆盖全部DEX、171生成类、5日志类、212累计许可及原身份/运行库/历史门禁；原初始静态检查与最终检查的继承解析备注多重集合相同。不得用部分报告代替完整结果。
4. 原 verifier 内的独立 AEP structure 实际退出0，header/schema为true，payload/envelope/APK signature为false；保留原 create 自检的payload/signature为true及envelope为false，不能混为full验包。
5. 另做 V222 对已接受 V221 的最终签名APK ZIP条目SHA比较：除 META-INF 签名条目外，只能 classes3.dex 变化，Manifest/资源/SO保持。V221对比不反汇编、不重复全类审查；原正式生产门禁仍比较1857累计历史基线，名称与边界不变。
6. 不创建新的 aep-build 工作目录，不重构建、不重签、不写成品/生产/Git，不执行设备或远端操作，无自动重试；新失败也完整保留。原退出码继续null，新续验退出码使用实际子进程收据。

正式迁入后，root 需在另一个获准的工程内路径写开始授权JSON，并向唯一 builder 传递其真实SHA。授权字段由 driver 明确校验：scope=`authorized-v222-same-artifact-recovery`，sourceThreadId=`01a1b16b-8c6a-7ee3-92f2-d395f939e163`，builderThreadId=`01a1b52c-b023-7ea1-a393-445e36c96569`，explicitStartAuthorized、spaceRecovered、originalBuildTerminal为true；buildId、productionFreeze、contractSha256、preparationManifestSha256与封存相同；fullBuildAuthorized、deviceOperationAuthorized、gitOperationAuthorized、remoteOperationAuthorized为false。

由唯一 builder 从工程根调用固定 Python `-X utf8 -B` 与正式 driver 绝对路径，并传 `--authorization`（工程相对POSIX路径）、`--expected-authorization-sha256`、`--expected-preparation-sha256`、`--expected-contract-sha256` 的真实值。driver 先验封和授权，要求 E 盘至少2GiB可用，创建一次性 `RECOVERY-STARTED.json` 后只允许本次尝试。

执行收据仅写正式目录的一次性 marker 和新的 .work 审计；成功结果是新审计的 `RECOVERY-RESULT.json` 及新 `entry-result.json`，另有原 verifier 的 `final-verification.json`、AEP结构输出、实际三阶段过程/终态日志和 `V221-FINAL-ZIP-COMPARISON.json`。成功仍是本地同成品静态续验，releaseAccepted与runtimeVerified保持false，由root最终接收。

旧 `release-execution-v222/collect_result.py` 要求原入口退出0和旧entry存在，不能用于本次恢复；V214旧比较工具也硬绑定旧原入口成功schema。后续交付说明若要消费恢复结果，应在新独占证据目录适配真实恢复schema，不能回填或覆盖原失败记录。
