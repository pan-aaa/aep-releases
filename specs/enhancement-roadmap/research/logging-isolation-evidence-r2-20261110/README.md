# B-SPEC-001：前置候选集不完整时保持未验证

r2仅修独审固定的B-SPEC-001。原53文件候选、独审目录、SR观察候选、V217与工单04均只读；04保持open。finding与工具前像、原seal已固定在review-input/和before/，ORIGIN给出绝对来源/字节数/SHA256。原六来源、CASES/schema/静态包逐字节复制，不改变运行证据合同。

原工具会把before.complete=false列为missing，却仍从该部分清单计算expected并报preexisting_volume_choice违例，可能将缺证误报exit4。r2在inventory内单独记住用于选卷的捕获依据：complete、对应capture命令确实存在且exit0、其stdout/stderr角色正确且实体存在，以及每个受管普通文件均有匹配的完整捕获/摘要/大小。artifact的实际字节仍受原入口/每次使用/最终重核约束；摘要只证明接收字节一致，不证明真实运行。

preexisting_volume_choice仅在上述**before**依据齐备时推导。若written且record_bytes存在但before不足，新增明确missing：“preexisting volume choice unverified: complete valid before candidate inventory/capture missing”，不生成该check的satisfied或violated；之后仍按原规则汇总unverified/exit3（structure-only可exit0），其他可独立证实的违例仍可exit4。**after.complete不替代before**，也不阻断已由有效before可独立判定的选卷比较。非受管条目的完整字节缺失仍保留原missing，但不会被用来阻断已可确定的受管候选集。

选卷模型本身逐指令保持：F10从新到旧找可容纳卷，空卷加header；F1只考虑最新卷，先排除过期/超大再裁数量。来源是固定inputs/f10_java.java行165–205与inputs/f1_java.java行95–131；两者的owned检查排除非普通/非规范子项，因此不能因一个无关非受管文件缺字节就关闭确定的受管候选比较。这是原真实源码合同，不是新推测。complete/canonical_child/mtime、捕获归属和单次追加仍是待独审声明。

容量、哨兵、删除名/严格年龄、记录UTF-8/边界、冲突尝试、宿主异常、计时、路径、摘要和Invalid拒收逻辑未改。缺材料不等于通过；structure valid、定义检查成功或exit0结构模式均不代表行为或性能通过。所有自动behavior passed路径依旧不存在。

具体改动见verify_logging_evidence.py.diff。SELECTION-GATE.md列静态条件与检查保留；没有执行该条件的运行分支，也没有伪造isolation_run、故障日志或计时。实际验证仅：内存语法/AST、定义、既有真实静态包与无效控制元数据CLI。CLI-ACCEPTANCE保留真实argv、起止/退出、原stdout/stderr及摘要；其中not_run静态包不会进入analyze_inventories，不能宣称B-SPEC-001已动态复现。

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-r2-20261110/verify_logging_evidence.py' --check-definition
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-r2-20261110/verify_logging_evidence.py' --root 'E:/muwindown/specs/enhancement-roadmap/research/logging-isolation-evidence-r2-20261110' --manifest 'static-reference.evidence.json'
```

普通静态证据模式预期exit3；结构模式预期exit0且behavior仍unverified。输入无效仍exit2；可独立观测违例仍exit4。不得拿结构有效当发布/性能通过。没有设备、网络、单测、writer执行、生产/metadata/Git或完整出包。

候选待主线再次独审；仅提交本工具精确diff，不能覆盖并行文件或把本README当工单完成。其他独审finding不会在本轮自行扩大处理。
