# 搜词诊断导出修复独立复审

**通过：可批准“原已审四 Java＋本次修复导出器”进入主线受控集成。** Standards 0 项，Spec 0 项未关闭；原 SPEC-01 / P2 已静态闭环。

生效导出器来自 `patches/search-diagnostics-export-repair-20261109/scripts/offline_music_export.py`，SHA-256 `5d89f941dd1fcf7ef03d02eabfa51b6d2aa264f67b4f0f5012c3c7fcec1bd26b`；四 Java 继续绑定提交8250194的原候选。修复目录15文件含封印全部核对，封印 SHA-256 `682051be1e776b7980d272d3a2e484036f47ba4631604953b9310ba7b96d2d8d`。

## Standards（规范）

通过。四个 diff hunk、五项限定编辑之外没有差异，两个 validator、四 Java、旧摘要表达式和全局截断逻辑不变。没有新增单元测试、人工运行行、设备、网络或出包动作。详见 STANDARDS.md。

## Spec（规格）

通过。无效可识别 v4 只增加 search_rejected，新摘要及终端独立暴露，两个旧摘要仍只使用 rejected。原 SPEC-01 已由精确源码/AST 证据关闭。全局截断保持旧口径并明确说明。详见 SPEC.md、STATIC-RECHECK.json。

## 独立证据与范围

原审查 strict seal 在临时目录移到本同级独占目录后重新以原脚本通过；原91项payload及原封印保持，原 changes-requested 回执不改写。新回执单独绑定它的历史结论和本次闭环。初始布局过程完整保留，但过时路径描述不作为当前证据。

两真实卷独立回放1840旧记录，0旧拒收；四旧输出与修复方、原候选及前次独审的七套对应文件逐字节相同。原四 Java 和27类/140方法/739调用、0错误/未解析的静态检查及汇编回读证据保持，Python修复无需重跑Java编译/D8/汇编。

本轮真实v4记录仍为0。SPEC-01闭环是静态证据，不表示已运行无效v4或混合日志。原运行项、ART、供词可用性、匹配率和像素继续未验证；生产和最终包需其后续门禁。

REVIEW.json和OUTPUT-SHA256.json封存本组合与审查证据；生产仅作为单独有日期快照绑定，不将未来可变生产列入永久不可变artifacts。没有修改原封存、候选、生产或Git index/提交。

两轴总结：Standards 0；Spec 0未关闭，SPEC-01已关闭。
