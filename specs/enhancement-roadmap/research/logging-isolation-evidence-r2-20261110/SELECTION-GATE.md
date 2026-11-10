# 静态条件核对（不是执行场景）

以下只解释源码门控，不是运行样本、单元测试、动态复现或观察到的日志。具体finding原文及SHA见ORIGIN/review-input。

| before可用性 | r2的preexisting_volume_choice | 其他约束 |
|---|---|---|
| complete=false，即使after完整 | 缺证/未验证，不推expected | 原独立删除名/年龄、记录、异常检查继续 |
| complete=true，但capture命令缺失/失败 | 缺证/未验证 | 既有missing与可独立判定约束继续 |
| capture命令成功，但stdout/stderr缺引用/实体 | 缺证/未验证 | 已声明实体不存在/摘要错误仍Invalid拒收 |
| 任一managed_before普通文件缺完整捕获/hash | 缺证/未验证 | 非候选约束继续；字段/摘要矛盾仍Invalid |
| 仅无关非managed普通文件缺完整捕获 | 候选依据齐备时仍可比较 | 该无关材料原missing保留 |
| before完整且有效，after不完整 | 选卷推导不借用after；可独立比较 | 原后置容量/哨兵complete门控不改 |
| before足够、expected存在且selected不同 | 原比较仍可violated/exit4 | 不因为别处缺证掩盖确定违例 |
| 无足够证据且其他独立check已violated | 该选卷check保持未验证 | 原总体exit4仍保留，不能宣称所有exit4被消除 |

内部索引按显式inventory artifact id保存捕获依据，最多已有512artifact限制；不改输入schema，不往原inventory数据添加伪字段。file bytes/角色/摘要仍由既有Bundle校验，不解析原stdout声称真实性。空stdout/stderr是允许的真实命令输出，不要求捏造内容；完整文件为空也可有真实空捕获。

该修复只关闭错误的候选集推导；selection source/operation attribution仍需独审，不由完整性元数据证明writer行为通过。
