# 2026-11-24 源码目录整理

后续状态：2026-11-26已接收统一 full/SR/music 维护入口，详见 [package-profiles.md](package-profiles.md)。下文为11月24日源码迁移当次记录；其中“未实现 profile”仅描述当时状态。原56份维护源码仍在本文所列位置，未将包型裁剪写回 full 宿主。

本次只整理维护结构，未修改 56 份 Java 的任何字节、Java package、APK 包名、增强身份或签名资料。没有合入暂停的音乐修复，没有运行生成器、构建、发码或设备操作。当前唯一 source-layout writer 为会话 01a20d26-4d11-7953-a88d-51ea07d858d4。

维护入口为 `src/common/java`、`src/music/java`、`src/sr/java`、`src/collection/java`。原宿主 smali、资源和生成 smali 继续位于 `target/decoded`，保持本次迁移前字节。原输入、reference、发行成品、历史冻结和历史生成报告不搬动、不改写。

模块目录仅表示维护归属。公共目录目前只有两份日志 Java，并不代表所有公共底座都已独立；原厂行为、运行库与共享宿主仍需按方法审查。媒体增强切源与 SR 色带可以成为后续独立功能需求；先前保持行为或保守技术底座草案都不构成已批准的可售套餐。此次没有实现删除功能、profile 裁剪或分包授权。

`metadata/source-layout.json` 声明唯一的四个源码根。`scripts/source_layout.py` 对包路径、重复类、遗漏文件、日志与功能分组和旧目录残留做只读核对。它按原 package 路径排序，因此传给 javac 的源码顺序保持迁移前顺序。两份日志 Java 与其余 54 份 Java 继续走原有两条生成流程，不新增生成或出包入口。

必要路径闭包已接入：regenerate_features、regenerate_logging、release_contract、build_release、verify_release、reverify_release，以及当前日志来源清单、计划中的 candidateBindings。未来生成报告将记录 sourceLayout 配置摘要和解析器脚本摘要；原有工具摘要、宿主白名单、DEX 分区、静态检查与生成类校验仍保留。完整发行保护范围补齐全部维护 Java 与源码布局配置。

## 发行状态

V234 发行成品及接收凭证仍代表迁移前已通过的交付，runtimeVerified=false。本次不宣称迁移后已完整构建等效通过。

当前 `metadata/release-plan.json` 已标为 `reviewed=false`，记录迁移前计划摘要和失效原因。它仍保留原历史报告指针用于溯源；这些指针不能批准当前源码布局。即便只把 reviewed 改回 true，新的布局绑定检查也会拒绝旧生成报告。

后续发行须先明确本轮功能变更，刷新当前基线与路径；通过原两条生成流程重新生成并审查，按实际报告摘要更新新的发行计划/冻结，经独立审查后再通过原完整入口构建与验包。只读路径检查通过不代表编译或运行通过；本轮未授权执行上述发行步骤。

## 回退和音乐恢复

精确 56 项旧新路径、SHA-256、修改文件前像、迁移后的摘要及只读核对回执均在：

`E:/muwindown/.work/feature-package-planning-20261124/organization/migration/`

该目录及父规划目录为活动依赖，不能作为普通临时目录清理。`rollback.py` 先核对迁移后状态；有后续改动会拒绝覆盖。回退前先停掉后续 writer；使用保存前像恢复当前维护文件不会覆盖历史发行证据。

`E:/muwindown/.work/car1-restore-mainline-20261124` 中音乐 v1/v2 仍暂停保留。恢复音乐工作时，先按 PATH-MAP.json 将旧 target/java 路径绑定到新目录，并核对源字节；宿主、feature-generation 配置与候选补丁的基线分别核对，禁止整包覆盖或盲套旧补丁。
