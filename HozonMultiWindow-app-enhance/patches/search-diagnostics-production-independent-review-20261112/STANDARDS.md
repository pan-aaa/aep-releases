# V222 最终生产集成独审：规范轴

日期：2026-11-12（Asia/Shanghai）。范围是固定 V2.0.22 诊断集成及发行合同；生产、候选和先前封存均只读，产出仅写本目录。本轮不新增代理，规范轴与规格轴由本审查者分别核对。

结论：**硬违例 0；需要登记的启发式问题 0。**

| 核对项 | 实际证据和结果 |
| --- | --- |
| 固定审查对象 | 主线 MANIFEST/SEAL/PRODUCTION-SNAPSHOT 三个外部摘要与 573 份载荷重算一致；r2 候选 657 份、先前独审 95 份载荷亦重新核对。见 INTEGRITY.json。 |
| 生产变更边界 | 独立枚举 14679 项生产输入，与固定快照完全相等。相对已绑定的 V221 冻结恰好 16 项变化：5 份源文件、9 个生成 smali、2 份元数据；无删除，其余 14663 项保持 V221 摘要。 |
| 受控生成与候选接收 | 5 份源文件及全部 171 个生产生成类与已审 r2 逐字节相等；仅 9 个生成 owner 相对 V221 改变。真实生成报告、输入、stub、工具、class/DEX、生成输出与安装输出均绑定；没有复用未验证的旧 DEX 作为生产变更。 |
| 累计发行合同 | 实际调用现行 load_plan(ready=False)、check_changes、check_feature_generation、check_historical_hosts、verify_versions。212 项累计白名单中，旧 203 项保持原记录、7 项更新、2 项新增；逐方法差异及方法外声明校验通过。见 CONTRACTS.json、diffs/。 |
| 历史宿主保护 | 六份历史宿主合同、81 个保留类、14 项受保护历史输入通过。五个旧宿主使用已授权的累计覆盖，未由本次诊断新增放宽。 |
| 验证器连续性 | 主线生产验证器与已审 r2 源码仅有声明的三个替换：生成路径、报告 SHA、installed=true；无 ABI、严格回读或白名单门禁放宽。 |
| 版本与身份连续性 | product V1.3.1、enhancementRevision V2.0.22、package/enhancementId com.hozonauto.multiwindow、VIN 模式连续；AndroidManifest/apktool.yml 及 Android 包版本保持 V221 字节。签名与作者材料按固定摘要核对，未复制或输出私钥、激活内容。 |
| 元数据边界 | release-plan 顶层仅 reviewed、enhancementRevision、featureGeneration、allowedChanges 变化；loggingGeneration 未变。aep 仅 description 变化，V221 旧说明条目保留。当前 reviewed=false。 |
| 旧产物保护 | V221 的 APK、AEP、发行记录和 AEP sidecar 四份最终产物按大小及 SHA256 重算，均未改变。 |
| Git 归档上下文 | 检查工作区上级 .gitattributes 的窄规则及主线归档收据，16 项生产文件和生成报告工作字节吻合。commit/blob 核验归属于主线，本次未运行 Git。见 ARCHIVE-CONTEXT.json。 |

独立检查与主线历史执行分开归属。本次运行的是只读合同检查、静态 SDK/宿主 ABI 与参数字数检查、已保存汇编/DEX 的严格回读比较，以及真实旧日志离线导出；没有编译、汇编、单测、模拟事件、网络、设备或完整 APK/AEP 构建。生成与汇编的原始执行归属于主线已封存记录，不能表述为本次重新执行。

主线集成首次前像误判，以及归档阶段路径根、文档换行和生成报告换行的失败回执均已保留。这些是回执中的历史事实，本审查没有重新触发，也未通过删除失败记录取得通过。
