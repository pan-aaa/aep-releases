# 候选不唯一：V221后诊断接续

当前：r2完整增量独审已封存并由root实际验95载荷通过；RESULT `6d81e19f27640f14450bfe4d4df2534b6cb90be07ad481addbbfb2919170e9d0`，允许仅诊断增量集成。root已串行合入5源文件并重新统一生产生成171类，全部生成字节与已审r2一致；新报告`.work/feature-generation-75bf27gz/report.json` SHA `aefe7cc43476b05f893a69fa9b3c0a8e278b8cd323505750b3c83da42b7bab76`。当前11276生产定义+SDK ABI/API28汇编/严格回读实际通过，生产导出实日志12旧输出相同。V222元数据/212覆盖项未批准；主线封存573载荷、14679生产输入、相对V221恰16变化，见`patches/search-diagnostics-mainline-20261112/`；原b023最终生产独审已派。尚未新冻结/构建/部署；诊断不是消歧修复，新增v6实样仍0。下文为历史检查点。

最新接续：原候选独审规范0项、规格2项P2，要求修订，mainMayIntegrate=false。F1为finally首次类初始化及失败计数回报的异常逃逸；F2为完整65537字符v6行会错误多读、吞掉下一条旧日志。root实际验独审65载荷通过，RESULT `52151ec05f9faf116e6ea27ffa1317117629184057322971d8463e0347ad937d`；原封存不改。

新独占 `patches/search-candidate-diagnostics-r2-20261112/` 已最小修订F1/F2。真实SDK编译/D8、171类实际宿主/SDK ABI/API28汇编严格回读通过；实际DEX `4fc52fcf388e02bd02e536f74784b4c62ccd4ab70513ad5d767cb594cb89689b`。生成smali逐方法确认两个record调用及一个captureFailure调用位于Throwable/catchall保护范围。F2修后重放12旧导出逐字节一致（`offline-validation-after-f2`）；旧重放另留不覆盖。验证工具先因方法间标签重名、D8 catchall等价编码识别、整文件匹配了两处合法排空循环而失败，修正检查定位后重跑，未改业务或放宽业务门槛。r2 MANIFEST `c77c18e9d3cf982e07f1dc4322054b8e4191bfefa95ca435211476fbd46a5c54`、SEAL `e1278b92abc7e587a5eff3a5de9608c8ea45bdc9646ee6ddb3f48e8942bb22e9`、RESULT `e9b227c97010076744924fe4d7b87e553b38d956c3cff262e9a97d9c984dabe9`，657固定文件；已派原b023在独立r2目录复审。尚未批准合入/新出包，v6运行样本仍0，匹配行为仍未修复。下文首版状态为历史检查点。

车2request72搜索3项中2项通过且最小时长差并列，失败在取LRC之前；候选具体专辑/版本仍缺证。原证据 `patches/search-ambiguity-root-receipt-20261112/`，不通过新搜索伪造旧响应。

主线已在独占 `patches/search-candidate-diagnostics-20261112/` 实施诊断候选：每次真实搜索最多前三项的请求内ID分组、标题/歌手/有效字段布尔、候选时长和差、专辑关系。没有原始目录ID、曲名、歌手、专辑名或歌词内容；分组不能跨请求认歌。专辑关系不参与接受或拒绝，匹配源码移除唯一诊断钩子后与V221前像完全一致。诊断仍使用现有writer队列128、健康预留8、原有事件token预算和四受管歌词卷，不增加网络请求或开放接口。

真实SDK编译/D8通过，171生成类；实际11274宿主和SDK ABI检查、API28汇编及严格回读通过，DEX `c7d003ddae8efae2b48f677fe44c052288be3e0b54d1290ae6199ff261e04a16`。原车2event/health实日志重放12旧输出逐字节一致，新增v6实车样本0。初次javap Win206长路径失败保留，后缩短临时目录重新通过；首次export准备锚点断言失败也保留，未修改门禁或运行模拟/单测。

固定MANIFEST `2e994a95f01bbeedfb3c59fa057945d652445fc0958e4b095b3ea90c127817a2`，SEAL `da46355afdbe65de6048a452a8ec2fb9c9c31b8968379c5732cdb122408d1c54`，RESULT `e6ef60f30450b7e8b27d8b211b0d2d4cab39eec6dee4c03f513418603338d486`。原b023已接续独审，独占 `patches/search-candidate-diagnostics-independent-review-20261112/`；尚未通过独审、未合入、未新出包，不能称歧义已修复。

完成候选后root再次实际核V221 freeze_inputs.py --check退出0，14675生产输入及冻结SHA不变。V221已接收成品保持。下一步按独审反馈修订、复验并串行集成新修订，待授权实车真实新日志再判定具体候选差异和消歧规则。

整体目标不缩为音乐急修：原“主流音乐严格供词接缝落地”会话已派续接V221，独占 `patches/strict-app-owner-followup-20261112-v221/`；先检查持续观察新接口相对旧V220预检变化，再核真实token用户归属和同步撤销，不猜源端原子合同。其是否有效运行以工具状态为准，不把派发当完成。几何/Unity/广播等工单原缺失合同和运行验收继续开放。
