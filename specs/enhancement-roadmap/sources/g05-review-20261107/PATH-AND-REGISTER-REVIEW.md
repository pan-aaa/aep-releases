# G05候选：路径与寄存器独立审阅

范围仅为SHA固定的EnvironmentData候选。行号均来自本次新目录中的候选/原文快照：[候选](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/inputs/candidate/EnvironmentData.candidate.smali:3122)、[原文](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/g05-review/inputs/candidate/EnvironmentData.before.smali:3122)。未覆盖或重新封存父目录原调查；原155项交付文件及原manifest摘要在本次开始、结束均核对。

## 增量事实

独立复算before类SHA为`b6538af23fced583debc06be97c28259733a54af385e113a7bfd53227ec971a0`，candidate为`797d9133d5f580a594304a287a8ba2b23dcafdf7bc3699f3e39db799c486302d`。原文件152003字节、候选152084字节。before与原封存V2.0.4的EnvironmentData原字节一致，捕获时live生产V2.0.5该类也相同；候选没有被作为生产源或当前发行包。

全类31方法中只变化makeDecisionPts，其余30个方法和方法外原字节（包含字段、声明、注解、注释、空白）完全一致。从目标方法中删除以下三条新增指令及配套空白后，原方法文本逐字节/换行归一化定位一致；没有其他改动、新标签、新字段、try/catch、调用或返回。`.locals 15`不变。方法完整摘要、原/新起止行见METHOD-COMPARE.json。

```smali
# 已有 array-length v5, v4 / append(I) 之后，候选3130
if-lez v5, :cond_18

# 已有 s_type 非null分支之后，候选3146/3148
array-length v5, v4
if-lez v5, :cond_18
```

独立生成的原文差异见INDEPENDENT-DIFF.patch；主线candidate.json中的类/方法摘要与本线计算一致。主线static-checks.json只作输入，本线另行运行静态工具和离线组装，不用其“0错误”代替独立证据。

## null、空、非空路径

下表是从已抵达诊断块开始的静态路径推导，未构造或执行产品输入。前提是前面的门控、车道、动态/静态循环均正常抵达这里；不承诺任意不一致数组都能抵达诊断，也不表示G02等更早的越界风险已修好。数组引用以各iget已读入v4的局部引用为准。

| s_x | s_type | 原路径 | 候选路径与日志 | G05诊断首项读取 |
| --- | --- | --- | --- | --- |
| null | null | 已有if-eqz→cond_18 | 同原路径；不新增数字长度或首项字段，保留原sLen标签及gear尾部 | 不读；原本安全 |
| null | 空 | 同上，不检查s_type | 同原路径 | 不读；原本安全 |
| null | 非空 | 同上，不检查s_type | 同原路径 | 不读；原本安全 |
| 空 | null | append长度0后s_x[0]越界 | append sLen=0后新if-lez→cond_18；省略sx0/st0，保留原日志尾部与后续产点 | 两处均不读；G05防护有效 |
| 空 | 空 | 同上 | 同上；不为输出st0继续读取空type | 两处均不读；G05防护有效 |
| 空 | 非空 | 同上 | 同上；x为空时不额外输出type首项 | 两处均不读；G05防护有效 |
| 非空 | null | 读sx0后已有if-eqz→cond_18 | 同原路径、同原日志字段；只多一条不跳转的x长度判断 | 只读已有合法sx0 |
| 非空 | 空 | 读sx0后s_type[0]越界 | 读sx0；新array-length得到0，if-lez→cond_18，省略st0；继续原日志尾部与产点 | type首项不读；G05防护有效 |
| 非空 | 非空 | 读sx0、st0后cond_18 | 两个if-lez均不跳转；两个读之前仍有const/4 v5,0，日志内容与原路径一致 | 两处索引0均在界内 |

数组长度不可能为负，因此if-lez在已取得合法数组长度时实际只拦截0。每个array-length均在对应局部v4非null判断之后；没有新增null解引用。x的既有array-length/append与新guard使用同一个v5；StringBuilder.append接收v5作为参数，不改调用者寄存器，也没有move-result写回v5。type的array-length直接读取刚刚iget并判非null的同一个v4。其他线程可能更新对象字段或数组内容，但不能改变已取得的某个数组对象的长度；本防护不据此宣称解决并发对象混帧。

## v5定义、使用与合流

| 位置（候选行号） | v4/v5状态 | 对后续的意义 |
| --- | --- | --- |
| 3122–3130 | v4=s_x局部引用，3124判null；3126将len(s_x)写v5，3128 append(I)仅使用v5；3130按该长度跳转 | x空路径到cond_18时v5=0，未读[0]；非空路径继续。 |
| 3132–3140 | `const/4 v5,0`后aget v6,v4,v5；随后v4变为sx0字符串 | 非空x仍读相同数组索引0；新增guard不改v6或日志值。 |
| 3142–3152 | v4重新读取s_type，3144判null；3146 len写v5，3148判空；3150把v5重置0后aget-byte | type非空时索引仍为0，不会把长度误作索引。新增唯一写寄存器为临时v5。 |
| 3160 cond_18 | 3161先重写v4为gear字符串，完成append、toString；3169首次涉及v5即`const-string v5,"SR"` | 各null/空/非空路径带来的v5值在使用前被覆盖，不参与该日志调用。v4也先被覆盖，不把数组当字符串用。 |
| 3173–3186 | v14置0；hit时v5=63.0再stopD/63，无hit时v5=2.0，随后进入原goto_c | 原长度/索引或日志tag不会泄漏为几何步长；两个分支都定义v5。 |
| 原产点循环 | v1/v2/v3为C1/C2/C3；v11为stopD、v12为lat、v13为hit；v0/v6/v10等按原循环重新定义 | 新三条指令没有读写上述曲线/终点/命中寄存器，没有新增字段或数组写入，原循环后缀完全相同。 |

`cond_18`原行3154，候选行3160。它不是return或丢弃帧入口：目标后仍有gear标签、StringBuilder.toString、LogUtils.i("SR",...)，随后原64点循环、v19GridClip、ssLogDecisionPts及debugSRD。整个cond_18之后的方法后缀相同，CONTROL-FLOW-CHECK.json也核对新增分支均指向原标签且本方法所有局部分支标签可解析。新增空数组路径只是绕过没有首项可读的诊断字段，保留原必要尾部及输出机会。

## 非空等价与边界

对于抵达诊断时所读局部数组均非空的路径，新guard均不跳转；新增array-length的v5在原aget-byte之前被const0覆盖。非空日志字段/调用顺序、曲线系数、stopD/lat/hit、状态归一化、旧F1/F10接线和输出指令均未修改。其余30方法和方法外原字节一致，且没有新增任何调用，故没有引入车辆信号写入或异常吞噬。

这是静态数据流与顺序语义判断，不承诺增加几条指令后并发调度时刻完全相同，也不承诺空路径新增的继续产点必定走到函数末尾。G01—G04/G06—G09保持原状，包括正常等长静态组跳过、网格/限幅/同值写回、缓存与异步引用问题；若这些旧问题或其他坏数据在更早/更晚位置失败，本候选不负责消除。

## 规范与规格两轴结论

规范轴：未发现增量问题。最小单方法smali修改，使用原临时寄存器/标签/框架，长度检查位于null检查之后、首项读取之前；原其他字节和日志接线保持。用户明确不运行单元测试、不创建代理，本轮按同会话两轴审阅完成，没有因技能并行流程扩大授权。

规格轴：未发现增量问题。保护恰好两处诊断首项读，不引入算法/坐标/颜色/缺口策略；空组保留长度与原日志末尾，非空路径及后续状态/输出数据流保持。上述G05触发链由封存原调查支持，修复不依赖尚未知的Unity缺口协议。

静态门禁重跑：1方法、35调用、5布尔字段、8个本地成员解析，0错误、0未解析继承成员。before及candidate均用本地APKtool2.12.1公开SmaliMod API以API28离线组装成单类DEX，再反汇编；31方法及类外声明均匹配固定normalizer。此结果不等于完整ART验证、平台/JNI ABI、最终APK/AEP、进程稳定或设备画面验收。
