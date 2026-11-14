# V224 本地新包交付

唯一默认完整入口于 2026-11-14 19:05:37.874+08 启动，session34351、原入口 PID15532。buildId 为 `multiwindow-05.33.33-20261114-190655486`，原入口审计为 `.work/release-20261114T190538159`。打包于19:17:26.583结束，最终入口于19:31:15.926结束；build／finalVerification／entry均0，完整入口仅1次，没有续验、第二次构建或重签。

冻结前检 session24435 final7916ec exit0；同一冻结后检 session1641 finald13d06 exit0。均为14724输入，FREEZE摘要 `9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5`，inputSet `d38046e6b060119dcb93a70467996e75b5f092cd5bafd6a27f5342790fba5b51`。生产源commit `b51464bf0523eef29e211b54719451cd658f9d3d`，启动时HEAD为保存冻结记录的 `8f9a6deef014cc0474726b9cb141155cdb477e68`。

finalize_receipt.py 实际执行exit0（ec7a9c），再次读取四件真实字节并核大小和SHA，原最终报告／build报告／root独立接收一致；两份record与sidecar、同buildId和AEP创建字段一致。205个最终功能类、246累计允许项与原冻结一致，最终三DEX均由原核验器提取检查。所有发行和身份门禁保持。

| 产物 | 大小bytes | SHA256 |
| --- | --- | --- |
| APK | 207415302 | `97743cbe5bb540e9d262e9bcef90d2e07a4c5f2730bdeefab55982b41c83811e` |
| AEP | 207435497 | `bc032043ccd60e94d2f8da30b4e9626001c78f66c19f94e25b1384b763a523d4` |
| 发行记录 | 2176014 | `d4898d4e2d4f1e3d7b6eb0fbc5f748608a5b2901dcebf7f904ddcbd8d1deee6b` |
| AEP sidecar | 1228 | `9151f9769b8c309e1cdcc412c130e91a615bb51df9dc29894ea1805802c551fa` |

完整绝对路径与全部命令、时间和绑定证据见 FINAL-RECEIPT.json。AEP文件名为 `多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1114-1906.aep`，APK、记录、sidecar使用上述buildId。

紧邻比较沿V223 `multiwindow-05.33.33-20261113-034027526`。复用主会话实际session34333/final85890a exit0的逐ZIP内容SHA证据 `patches/v224-final-reception-root-20261114/ARTIFACT-HASHES.json`，已由本收据绑定并核对四件：仅classes3.dex和三个签名条目变化，无增删；Manifest、资源和全部SO保持。准备过的adjacent-v223/compare_v223.py未运行，不重复ZIP比较或反汇编旧包。V223原0/1/1构建／终验／入口及后续同成品恢复记录均未修改。

AEP生成自检确认payload与APK签名，未验证envelope；独立structure exit0确认header和loader schema，其payload／envelope／APK签名标志均false。未执行AEP full信封解密。作者身份、增强ID、VIN激活、兼容条件与签名证书沿用。

本轮未改生产、Git、冻结或门禁，未清理／迁移缓存、未杀进程，未安装上车或远端发布。真实车辆／ART／所有组件行为未验，跨独立播放器自动跟随仍open；本版增加诊断和已审堆环境参数，吒友循环收藏已有V223能力，不作为新增融合。
