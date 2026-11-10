# V2.0.18 唯一发行失败交回

本轮完整构建仅调用一次，buildId为 `multiwindow-05.33.33-20261110-204843727`，原审计为 `.work/release-20261110T204757016`。原工具会话77562已exit1结束。构建及AEP生成成功，原最终验包失败；本次产物不作为验收合格的发行包交付，也未推车或发布。

## 实际终态

| 阶段 | 退出码/结论 |
| --- | --- |
| 冻结前freeze_inputs --check | 0 |
| 唯一build_aep完整构建 | 0 |
| 原verify_release最终验包 | 1 |
| 完整入口build_release终态 | 1 |
| 冻结后freeze_inputs --check | 0 |
| 独立最终AEP structure补充检查 | 0，仅结构/元数据 |

14634份冻结输入前后完全相同，0项变化，FREEZE摘要仍为 `d0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018`。旧out文件及protected输入保持；没有再次生成、重跑完整构建、修改核验门禁、操作Git或设备、运行单元测试、生成作者凭据/激活码。

## 精确失败与已定位原因

原 `scripts/verify_release.py:104` 比较 `CardScrollLayout.sPositionRequest()V` 的源码与最终签名APK回读方法时失败。全文方法、原normalizer输出及最短diff分别保存在failure-methods/。原固定normalizer可稳定复现；首次差异只有源码 `const/4 v0, 1` 与回读 `const/4 v0, 0x1`。两者数值相等，原normalizer保留了立即数的进制字面写法；其余全部规范化文本，包括标签/异常范围和调用指令，完全相同。

15个新选中宿主方法的定点核对中，12个原比较相等，3个仅为以下进制表示差异：

| 方法 | 源 | 最终DEX |
| --- | --- | --- |
| CardScrollLayout.sPositionRequest()V | const/4 v0, 1 | const/4 v0, 0x1 |
| CardScrollLayout.sPositionLayout()V | const/4 v0, 3 | const/4 v0, 0x3 |
| CardScrollLayout$FlingRunnable.sPositionTerminal()V | const/4 v1, 2 | const/4 v1, 0x2 |

这说明该失败点属于进制文本规范化不一致；它不能代替尚未完成的整个最终验包。本会话没有改normalizer、删断言、实现核验修复或运行同成品续验。主线已明确把严格const/4 signed-nibble规则候选和全比较范围扫描交给53de，本会话只交证据。若主线审查通过并另行冻结核验修复，可按现有verify-existing-audit机制对同一最终成品续验；未经新授权不执行。

FAILURE-DIAGNOSIS.json的首轮分类器仅匹配v0，所以初记12相等、2项decimalConst4V0；第三项v1已在FAILURE-FOLLOWUP.json补全为3项，不覆盖原诊断记录。

## 已产生但未通过最终放行的产物

| 文件（out/） | 字节 | SHA256 |
| --- | ---: | --- |
| multiwindow-05.33.33-20261110-204843727.apk | 207284230 | 2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e |
| 多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1110-2048.aep | 207297798 | d65a3efae9c12528a6c204b7b19d7942aedb74539f3ac24569e9a98e22f8cf5a |
| multiwindow-05.33.33-20261110-204843727.json | 2164266 | 276aca9158f2dc21188c1e50ddd767162c5cede4040f51212c07600e09ae01b3 |
| multiwindow-05.33.33-20261110-204843727.aep.json | 1228 | f512a0671d842c913a74cc1a9dbcf68f1cd0c1a4a0382e586c6fd6c46a397278 |

APK签名、16KB对齐、指定运行库/入口检查及AEP生成自检通过；独立structure的payload/envelope/APK签名验证均为false，未冒充full验证。实际签包ZIP条目比较相对V217只变化classes2.dex、classes3.dex与三项签名条目；资源、Manifest、classes.dex、9个原厂SO及libaep.so均逐字节保持。三个最终DEX的已有回读owner集合完整。由于原最终门禁中止，完整源码类一致性、后续历史语义比较和最终报告未完成，不能宣称全部通过。

## 保留的边界

V218增加SR有界位置诊断，真实sr_position正样本0；SR空白未修复。只保存Surface自身和两级父层3项，已知更远父卡14baa1b不在内；完整父链、上游跨异步事件因果ID、RT/native层、最终事务、RenderNode和像素仍缺证。

车1最近基线仍V215，V218没有设备运行验收。累计音源跟随、封面顺序、暂停保词及栏布局待驻车验证；新V215截图根因未定。严格原生供词、偶发无词及长期稳定性不因本次出包关闭。VALIDATION.md为未来授权验收建议，未执行。

## 证据封存与未执行脚本

原回执、日志、失败方法及最短diff均保留。compare_v217.py、run_comparison.py、prepare_delivery.py和verify_release_receipt.py是失败前写好的成功路径准备脚本，因门禁失败未执行，不作为成功证据；本次不生成成功RELEASE-RECEIPT或DELIVERY。实际交回为FAILED-RELEASE-RECEIPT.json，status=failed，releaseAccepted=false。

封存使用SHA256.json与SEAL.json，并通过独立提供摘要运行verify_failed_receipt.py。验封只确认失败证据和成品完整性，不将失败改判为成功，不重新构建或操作设备。
