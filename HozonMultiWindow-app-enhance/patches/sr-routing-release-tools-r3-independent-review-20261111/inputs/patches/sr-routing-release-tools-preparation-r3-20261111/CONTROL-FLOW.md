# r3 名称与真实源码控制流检查

本记录仅阅读实际候选及其固定来源，不执行生产入口。AST成功只能确认语法；此次额外使用标准库symtable构建符号表，并逐个阅读生产入口的分支和写入边界。

## SR-TOOLS-002的实际解析

r2的finalize_production.main在24行执行 `relative(RUN / 'verification.json')`，同一函数53行赋值 `relative = path.removeprefix(...)`。符号表在函数范围把relative标为local/assigned/referenced，不是global/parameter/imported；该调用之前不存在局部赋值。只有正常通过environment、reception和check_generation等前检才到24行，随后必在进入53行循环之前读局部。未用故意触发异常的动态调用作证明。

r3历史循环改名relative_path。24行原调用保持，其relative为global/reference且没有Store；模块8行原from common import relative保持，实际common源中确有relative函数。新局部relative_path在53行赋值，后续同一循环所有读取只引用该值。反向替换六处名称后整文件原字节等于r2，证明未改表达式、分支或报告/写入顺序。

## 全入口核对

validation/SYMBOL-INVENTORY-FINAL.json记录12份Python文件及rendered adapter共89作用域、全部导入和local/global/free/imported/assigned/parameter/referenced。17个真实provider源码包括候选各模块、support/platform_abi及5份固定工程库；已知provider缺项0，导入名/局部绑定冲突0，未解析全局引用0。rendered adapter的RUN/received/extra_watched等不是凭空忽略；它们来自verify_combined真实namespace=dict(...)关键字，盘点显式记录这些注入名。该checker只生成符号表与数据报告，不执行目标函数。

| 入口 | 实际源码顺序与保留边界 |
| --- | --- |
| apply_reviewed.main | 明确--apply/候选摘要→候选/来源/基线前检→原release_contract检查→准备字节与历史前像→排他新建execution回执/快照→写前库存重核→八目标/两元数据→作用域和回执；与r2逐字同 |
| verify_combined.main | 环境→固定reception→实际完整生成→descriptor扫描→固定SurfaceView→渲染固定适配文本→构造明确namespace→执行原组合验证。文本中的定义/导入与已知注入名均做符号盘点，实际exec/编译/汇编未执行；与r2逐字同 |
| finalize_production.main | 环境→固定reception/真实生成→两报告与pointer固定引用→共享组合核验→descriptor/库存/作用域→历史plan和allowlist循环→原contract检查→再次固定链核验→库存不变→写plan→精确变化与production回执。仅循环局部改名 |
| freeze_inputs.main | --check先验固定冻结/evidence但不提前return；三模式共走production_core_artifacts、check_generation与原contract；approve另验证非空完整最终独审并写批准；freeze/check重核实际固定独审/批准核心；check覆盖与冲突核验后返回，freeze冲突拒绝合并后写冻结。r2完整原字节保持 |
| inspect_candidate/verify_delivery | 只读来源/基线、AST与适配文本解析；不运行apply/finalize/freeze入口；与r2逐字同 |

单独的symtable检查不能自动证明所有if/循环/异常路径都已赋值，也不能证明导入副作用、未来真实报告或Android运行。这里的正常路径证明来自具体函数行序、原语句边界、符号表和实际provider源码。最终整套独审仍必要，原001链不得因本次命名修订自行关闭。

未运行生产/apply/generation/finalize/批准/冻结/--check、Android编译、设备、Git或单元测试；不构造合成成功对象。旧r2错误及审查保持原身份。
