# Album r2 independent Standards review

结论：P1=0、P2=0，r1 的 S1/P2 已关闭。只批准所绑定 r2 候选在 Standards 轴上的实现；真实 v9 样本仍为0，不代表新业务分支、设备行为或发布冻结已通过。

固定候选 `patches/v225-album-tie-resolution-20261115-r2`：SEAL SHA-256 `ca53b606496bdfb2d343a0067012c7bff1b6e5201efcc67679faf56858c17f9e`，RESULT SHA-256 `66ad2463a629c2519f7a9b48b2acbe1fbc76bd79fd7bf5ef8fe2c15d978df066`。独立核完519文件/32,281,031字节，无清单遗漏或哈希偏差。与r1比较385个候选项目文件，仅 `scripts/album_tie_export.py` 改变；47源、207已安装生成类、5生成脚本和生成配置的实际字节均与继承报告及r1一致。

## S1 关闭依据

`album_tie_export.py:94–142` 在新导出器内完成目录适配，不修改既有aggregate或共享读取器。保留 `mutwindown-*.log` 目录入口，路径交回 `f10_contract.export_bounded` 按解析路径去重并执行全部旧读取预算。目录不可读/异常时转交原输入，由共享读取器记录输入问题并标partial。

原始参数只取32加1哨兵；每目录最多检查4096项、最多保留33个匹配（含超限哨兵），不递归。源参数、目录项或匹配项截断均显式设置 `input_partial=true` 和对应 `input_expansion` 标志。展开后的参数上限仍由共享读取器的32加1哨兵保护；16文件、40MB、200000物理行、4096B单行、4096结果、4MB输出和输出保留区均未改变。上述超限分支为静态代码核查，未以人工构造输入执行。

用r1复现S1的同一真实目录 `.work/car1-coldstart-readonly-20261115T003012` 独立重放：两个日志12,424,734字节/29,251行。目录、两个显式文件、显式文件加目录三种入口均读到2文件，input_issues为空、input_partial=false；混合入口 duplicate_files=1。aggregate的18个既有输出与固定基线逐字节一致。另独立复核候选保存的两个显式文件和真实别名目录54个旧输出及原日志/别名字节哈希。

新album结果均0行，符合保留日志没有新v9样本的边界。目录修复证明输入不再被 `not_regular_file` 排除，不能用零行证明新的album选择、producer或parser正分支运行通过。

## 继承及边界

r1完整Java/SDK/D8/API28、host ABI及严格回读证据按字节继承，没有重跑或改写为r2新执行。继承生成报告SHA `b669ad1b4de0e6665e2407b4fbaccedbc9e95c53902f424cadd7fc235fc555dc`，验证报告SHA `029d9c087ea36f53799838cae220331f5862a8bc674ad409f0922071d1b7e632`。r1审查报告保持原样，完整匹配/logger/parser审查结论以该报告为基础，本次只增量审查脚本修复及schema。

未运行单元测试、未合成日志或诊断行、未操作设备、未写生产、未构建APK。证据为 `BOUND-INPUTS.json`、独立实际diff和 `real-replay/RESULT.json`。本审查不执行或批准release-preparation/freeze builder。
