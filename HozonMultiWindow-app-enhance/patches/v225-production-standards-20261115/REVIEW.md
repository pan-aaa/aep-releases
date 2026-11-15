# V225 统一生产与 metadata：独立 Standards 最终审查

结论：P1=0、P2=0，Standards 开放发现为0。正式只读审计退出0，人工审查完成，冻结 driver 已审。结论限定为以下固定输入的静态实现、来源及发布契约；不批准发行，不代表新包、装车或运行场景通过。

## 固定输入与实际审计

- FINAL-REVIEW-PINS：`patches/v225-mainline-integration-20261115/FINAL-REVIEW-PINS.json`，SHA `ee4fe4e476970008c08343e66be91bc34432fa09f6e1d2310ddc16aa8157ffe4`，54个实际pin全部重新读取核验。
- FINAL-RELEASE-INPUTS SHA `4264e252a14b67a32239b785df3f78930e0e4358564c1b5cf27f4a40dedd4147`；FINAL-PRODUCTION-SNAPSHOT SHA `b0a5291b7b0e5213cc1d4daa156e5bd5db5c5a3adf39a3fd80cab81d5a4487be`。
- 相邻固定生产基线：V224 `FREEZE.json` SHA `9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5`，14724项。正式本地成品为 `multiwindow-05.33.33-20261114-190655486`，其record、接收凭据及四份实际成品大小/摘要也重新核验；车1可证运行V223是另一证据口径。
- 本次完整生产库存14729项，前后两次fresh读取完全相等；另4767个项目内证据绑定在结束时全部重哈希。生产和额外证据并集共19210个不同路径。采用与原库存相同的decoded排除及Java/Python/metadata路径谓词，最多8读取线程；不复用mtime或旧摘要。

相对V224的实际差异精确等于应用合同、真实生成报告及两份metadata后像；零集合外变化、零删除：

| 范围 | 既有变化 | 新增 |
| --- | ---: | ---: |
| Java | 8 | 1 |
| scripts | 2 | 2 |
| decoded smali | 34 | 2 |
| metadata | 2 | 0 |
| 合计 | 46 | 5 |

四份落位schema/说明及V225/V224比较文档在生产库存之外单独按实际pin核验；未扩大原库存glob。全部17项应用合同来源及前/后像均核对，生成类来自原生产生成器，不是复制候选smali。详细差集见 `V224-DELTA.json`。

## 规范与来源连续性

适用规范为app-enhance/SOP的完整调用路径、Java权威生成、可信前像、封存和静态/运行证据边界，及code-review规范轴。定向搜索和祖先路径检查未发现适用AGENTS、CONTRIBUTING或CODING_STANDARDS。本审查不派生代理，不查阅或依赖当前Spec最终结论；最终pins中旧Spec增量证据仅按固定摘要核身份。

完整重核COMBO 1563项/53570920B、CROSS 1543项/50811853B、ALBUM-r2 519项/32281031B的实际封存载荷、清单、RESULT与SEAL。复用已封存的冷启动组合、跨源及专辑r2增量独审；本轮shipping 47源和207安装/生成类与受审r2逐项同字节，因此未重编译或重复日志回放。

跨源四编辑保留实际加入目录、包身份、唯一token、唯一PLAYING、同代次和确认门槛；公共卡片显示策略不扩大成声音焦点。冷启动组合保留代次、token、生命周期清理和迟到回调拒绝，对账复用现有周期。专辑只处理原门槛后的完整最小时长差并列集，逐行检查双字段及同ID一致性后，恰好一个不同ID精确匹配才能选择；原唯一ID及旧v6语义保留。r2目录适配的S1/P2已关闭，预算/partial规则及既有54输出实日志证据按当前shipping脚本精确摘要复用；本次没有重复回放或冒称新v9运行通过。

## 生成、ABI与原1857门禁

当前实际generation SHA `974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f`。重新核验47源、207安装类、207生成输出、classInputs、DEX、配置、生成脚本及受审候选身份；完整当前宿主映射精确等于实际验证映射，共11312定义，SDK为6270。REPORT SHA `d6512a0b3430751a73b5efdcc09f0873c9e6a6ef49693e09dc9260139e946e0f`，实际DEX SHA `5b9b5156d9e934f1aeb735f216ef496d86c8db90d4341c05854662ff277ec8e2`，ABI errors/unresolvedInheritedMembers及strict回读差异为空。原验证模板仅替换实际generation路径和摘要；五命令均0的执行证据复用，没有重新执行。

本轮亲自执行原生产只读门禁：`load_plan(ready=False)`、`check_changes(current=完整decoded映射)`、`check_feature_generation`、`check_historical_hosts`及`verify_versions`，全部通过。ready=false仅用于尚未审批的独审，原builder的reviewed=true门禁未变。1857基线SHA保持 `edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f`；累计白名单精确248项，旧246项全部保留，新2项原本不存在。39个需可信beforeFile的既有smali行均经原SHA、精确method_delta及方法外SHA门槛，六历史宿主/原日志方法快照保护通过，未放宽或刷新历史基线。

## 两份metadata与发行工具

生产metadata逐字等于独立materialized候选。plan只在V224 reviewed=false前像上改变enhancementRevision、allowedChanges、featureGeneration三个顶层字段；V225仍reviewed=false。target、产品版本、激活模式、logging及其余字段保留。AEP仅为实际新前缀加旧description尾部，尾部SHA `20fb65d90da23695b31effb920596e6efc19cb290302186df8395365dba062e0`；其他身份、作者、激活、包关联及全部字段相等。materialized清单、实际metadata备份、根binding/参数、前后完整库存、279项业务快照及应用收据精确相互绑定。

原唯一builder、OEM exporter、release_contract、verify/reverify、regenerate_features及生成配置与V224冻结字节一致。root的apply/finalize/prepare/receive助手按54 pins固定，已独立审读其生产写集合、独占输出、真实来源及前后库存约束；输入角色改用已有可执行delegate schema的修订遵守原loader合同，没有把docs塞入原库存或放松门禁。

实际freeze候选SEAL SHA `a3f3bd1a32d4d6bd471447f7401800e2c0b47a95b2c66b72205484db6a145910`，54项/629690B完整载荷核验。driver SHA `7016a93e0b1354782dba1c99f5aede7019e0e25e0d73b2d2f2c8238f2243d4e8`、loader SHA `27eed4fea20fba119abdc74f21db885e4af6df3392c5167fbdc341654d25f304`与已审代码同字节；两份原CODE快照的全部列出载荷仍吻合，11份实际origin及副本相等。完整库存、原契约、五项root最终SHA pin、独审全集、root唯一reviewed转换和freeze/check证据复核仍保留。候选准备的AST/--help证据没有升级为approve/freeze/check通过。当前无REVIEW-RECEIPT或FREEZE；本审查没有执行任何候选release mode。

## 运行证据及审查边界

新v9、music_delegate正样本仍为0。自然冷启动/静默回调、A→B→A切源、暂停35秒后恢复、车2相邻换行和rest/seek画面、吒友request/reply/metadata及最终SR回归仍按ACCEPTANCE待自然证据。既有暂停保词、滚动、控制接线属于V223，不重复计为V225新增；20份既有日志缺合格暂停/控制闭环、车2运行版本未知、SR用户已确认正常等边界在说明中保留。偶发空白独立追踪。缺行和零行不能证明行为未发生，静态数值不能证明可见像素、声音或源端非原子控制成功。

本审查写入仅限本独占目录；未写生产/metadata/Git，未执行build/approve/freeze、设备、单测、模拟输入、编译或日志回放，未生成新APK/AEP，未做全反射运行ABI验收。正式只读审计命令、原始机器结果及可复查脚本随本报告封存。
