# 旧猎装归档迁移预检（只读结论，未授权移动）

日期：2026-12-07（Asia/Shanghai）。工作目录与 `git rev-parse --show-toplevel` 均为 E:/muwindown。原方案 legacy-isolation-plan.md 不覆盖。本次唯一文件写入为本预检报告；未移动、复制、删除或递归读取旧资料，旧资料仍原位，新根仍是逻辑输入隔离。

## 归档位置修正

原建议 E:/muwindown/legacy-archive-s-hunter-20261207 是当前 Git 工作树内的子路径，虽然当前不存在，也不宜作为仓库外归档。建议供后续审核的替代根 B：**E:/muwindown-legacy-archive-s-hunter-20261207**。B 与仓库根是 E:/ 下的同级路径，位于当前 Git 工作树外；B 当前不存在，未创建。

父目录 E:/ 存在且为目录。QueryDosDeviceW('E:') 返回 25，设备为 `\Device\HarddiskVolume5`；os.stat 的 st_dev 在 E:/、E:/muwindown、旧工程根及其已列八个子目录、日志/猎装、.work/s-sr 与两个 recovery 目录均为 **15727777395619010083**；os.path.realpath 均仍解析到各自 E: 路径。以上只读元数据支持“候选根的现存父目录与候选源在同卷”，不等于已验证迁移操作、目标创建权限或内部挂载/链接；真正迁移前仍须重新核验。

Get-Volume -DriveLetter E 首次失败（无 MSFT_Volume 对象，PowerShell wrapper exit=1）；没有用它推断不存在 E:。后续仅补查映射/设备/目录元数据，未重试完整预检。subst 实际 child exit=0，输出没有 E: 映射；它不是卷身份的唯一证据。

## 确切目录、Git 清单与建议目标

下表源均以 E:/muwindown/ 为前缀，来自 EXCLUDED-LEGACY / LEGACY-PATH-INDEX 的已列路径。20 个源逐项非递归 Get-Item -Force 均存在且为目录，Attributes=Directory，LinkType/Target 为空；不据此保证内部或祖先无链接。未读旧文件内容。

Git 数据仅来自当前外层仓库索引 `git ls-files -z -- :(literal)<源>/` 与 `git check-ignore -v -z --stdin`。跟踪数为索引文件路径数，不是磁盘文件盘点；0 不表示目录空、无需保留或没有其他仓库/外部消费者。忽略检查针对确切目录路径，不代表内部所有文件都被/未被忽略；未检查嵌套 Git 仓库。

| 源相对路径（均存在/目录） | 当前索引跟踪数 | 确切目录忽略结果 | B 下建议目标/处置 |
| --- | ---: | --- | --- |
| 哪吒S猎装 | 0 | 无匹配（exit 1） | 不整体移动 |
| 哪吒S猎装/增强源码 | 0 | 无匹配（exit 1） | project/增强源码；可申请迁移审核 |
| 哪吒S猎装/target | 0 | 无匹配（exit 1） | project/target；可申请迁移审核 |
| 哪吒S猎装/metadata | 0 | 无匹配（exit 1） | project/metadata；需核对发行/发码消费者 |
| 哪吒S猎装/out | 0 | 无匹配（exit 1） | project/out；已有文档引用，先处理消费者 |
| 哪吒S猎装/.local | 0 | .gitignore:44 `.local/`（exit 0） | restricted-project/.local 仅预留映射；单独用户决定，当前保留 |
| 哪吒S猎装/记录 | 0 | 无匹配（exit 1） | project/记录；可申请迁移审核 |
| 哪吒S猎装/.work | 0 | .gitignore:45 `.work/`（exit 0） | project/.work；先明确旧构建及真实锁 |
| 哪吒S猎装/原件 | 0 | 无匹配（exit 1） | 保留原位，原包来源不随旧实现移动 |
| 日志/猎装 | 0 | 无匹配（exit 1） | logs/猎装；先明确采集/回放消费者 |
| .work/s-sr | 0 | .gitignore:45 `.work/`（exit 0） | work/s-sr；先明确构建/恢复消费者及真实锁 |
| .work/s-sr/unified-test-20261207-r1-recovery | 0 | .gitignore:45 `.work/`（exit 0） | 包含于上一行，不重复迁移 |
| .work/s-sr/unified-test-20261207-r1-recovery02 | 0 | .gitignore:45 `.work/`（exit 0） | 包含于上一行，不重复迁移 |
| docs/旧版适配 | 7 | 无匹配（exit 1） | 混合文档与接续入口保留 |
| HozonMultiWindow-app-enhance | 16266 | 无匹配（exit 1） | L 工程保留 |
| 状态栏增强 | 0 | 无匹配（exit 1） | 独立产品保留 |
| 成品 | 0 | 无匹配（exit 1） | 混合容器保留，需逐项归属决定 |
| outputs | 0 | 无匹配（exit 1） | 同上 |
| 隔离 | 0 | 无匹配（exit 1） | 同上 |
| 鍝悞S鐚庤 | 0 | 无匹配（exit 1） | 来源未知，保留，需用户辨明 |

B 下九个精确候选目标（project/增强源码、project/target、project/metadata、project/out、project/记录、project/.work、restricted-project/.local、logs/猎装、work/s-sr）逐项 exists=false；未创建任何父目录。原仓库内归档根也不存在。

docs/旧版适配 的七个跟踪清单是 AEP短文件名.patch、SR首按钮与状态栏ADAS显示.md、下一批实施.md、兼容与接缝.md、同步维护方案.md、调查结论.md、音乐增强功能对照.md；只读索引路径，未打开正文。L 的 16266 个索引路径只用于元数据计数，不作为新基线输入。

## 限定引用检查与精确命中

以 rg 对明确列出的 17 份工作区级文档/入口进行非递归内容搜索，只输出路径命中：

- 工作区根：AGENTS.md、GLOSSARY.md、.gitignore、.gitattributes。
- docs 直接文件：出包归集与暂存.md、双版本目录整理规格.md、增强工程经验.md、工作区导航.md、工作区整理现状.md、工作区规则.md、旧底包取包索引.md、界面与日志经验.md。
- 发码中心：启动发码.cmd、启动发码.vbs、使用说明.md、产品配置与联动界面方案.md、程序/launch.ps1。

所有相对路径前缀均为 E:/muwindown/。已检查正反斜线旧工程路径，以及哪吒S猎装、编码异常名称、s-sr、日志/猎装等定位词。根目录非递归文件清单中未见独立构建配置/构建入口；本次已查三份共享启动脚本。没有遍历旧工程或 L 源码来追构建引用，没有展开工作区任意子目录进行全库搜索。

| 精确引用位置 | 命中路径 | 对迁移的影响 |
| --- | --- | --- |
| E:/muwindown/docs/工作区导航.md:5 | E:/muwindown/哪吒S猎装/对比任务.md；E:/muwindown/哪吒S猎装/原件/ | 旧工程根与原件仍有导航引用，支持保留原位；未打开被引用旧文件 |
| E:/muwindown/发码中心/使用说明.md:85 | E:/muwindown/哪吒S猎装/out/1.0.0 | 移动 out 会使该原路径引用失效，不能据文档断定运行时依赖是否仍有效 |
| E:/muwindown/发码中心/产品配置与联动界面方案.md:172 | E:/muwindown/哪吒S猎装/out/1.0.0 | 同上，需发码消费者负责人确认 |

引用搜索实际 rg exit=0。其他已查文件在上述定位词下无命中，只能说明这次限定搜索未发现。新根的 EXCLUDED-LEGACY / LEGACY-PATH-INDEX 本身仍是排除引用，不能把排除清单当成运行消费者。

**消费者完备性仍未知。** 未查快捷方式目标、编辑器配置、计划任务、动态拼接路径、环境变量、未列目录、外部仓库及外部进程。为避免读取凭据/授权材料，未打开 发码中心/产品配置.json、设置.json、台账位置.json、台账.xlsx、激活码目录，未扫描发码程序其他源码；产品配置与真实发行依赖尚待另定精确安全核验范围。没有修改或推断发码产品配置。不把文档命中等同于真实在用，也不把无命中等同于无依赖。

## 退出码与未验证项

- cwd 与 git rev-parse wrapper exit=0；后者 Git child exit=0。文档/顶层有限清单读取 wrapper exit=0。
- 目录检查后 Get-Volume 失败：wrapper exit=1，无独立 builder/child；已保留前面成功的目录输出。
- 初次 git check-ignore 使用 `-v -z -- <path>`，每项 child exit=128（fatal: -z only makes sense with --stdin）；其 Python child / PowerShell wrapper 为 0，不能掩盖内部 Git 失败。仅修正该项为 `-v -z --stdin` 后逐项重查；实际 exit 0=匹配，1=无匹配，未再有 128。
- git ls-files 各项 child exit=0；首次含 L 的索引路径输出过大被工具截断，后以有界计数复核；未读取任何 L/旧源码内容。两次 rg child exit=0。补查 Git/卷元数据、修正忽略检查及引用搜索、有界复核的 Python child / PowerShell wrapper 均为 0。
- 先前 Get-PSDrive 的 Provider 对象 JSON 输出因深度被截断（命令 exit=0）；未采用截断的对象推断卷，用独立 os.stat / realpath / QueryDosDeviceW 证据。
- 本文件写入及独立读回/SHA 的真实 child/wrapper 退出码、文件 SHA 由执行会话交件另报；原方案 SHA 将在同次独立读回中核对。

进程、文件句柄、构建锁、外部写入者均**未检查**；不能声称闲置或无锁，也不能由目录可读推断可移动。内部硬链接/junction/符号链接、ACL/ADS、源内容大小/摘要、目标权限/容量及嵌套仓库状态未验证。本次未做递归哈希、内容盘点或全盘扫描。

## 具体下一步建议

1. 可向主线申请下一阶段迁移审核的精确项：增强源码、target、记录；它们目前仅通过“路径存在、当前索引无跟踪、限定范围未发现引用”检查，仍需消费者确认、句柄/真实锁及链接核验，不是可立即移动结论。metadata 应先核对发码/发行引用。
2. out 先由发码中心负责人确认上述两处路径的真实消费者和替代方案；两个 .work 及日志/猎装 先明确构建/恢复/采集消费者及对应真实锁。通过后再申请向 B 的逐项同卷可逆迁移。禁止创建兼容 junction 作为未经审核的绕行。
3. .local 凭据、旧工程根级文件、编码异常目录，以及成品/outputs/隔离中的混合内容需用户单独决定范围；当前保留。原件、L 工程、独立状态栏工程、两份 L 通用经验原文及新根冻结原 APK/ZIP 和 L 经验副本保留，不作为此次迁移项。混合旧版适配文档及接续入口保留。新根冻结输入本次未重新哈希。
4. 先审批仓库外 B 及逐项范围，再冻结迁移清单和回滚清单。保持原方案不变，后续如被批准，迁移配方应明确采用 B。此预检不授权迁移，不创建 B，不改正式 source/target/map/CURRENT/台账，不构建/出包/ADB/安装/车辆操作。

本任务没有后台构建进程或持有构建锁；全局状态未知。交件后释放本文件写窗，停止于预检，等待主线审核。原始命令和输出保留于本执行聊天工具记录，未另建日志文件。
