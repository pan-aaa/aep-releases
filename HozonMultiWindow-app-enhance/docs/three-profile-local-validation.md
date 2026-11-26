# 三包维护流程的本地验证（2026-11-26）

唯一维护工程仍是 `E:/muwindown/HozonMultiWindow-app-enhance`。日常修改作者 Java 在 `src/{common,music,sr,collection}/java`，宿主和资源在 `target/decoded`；各包通过同一套 profile、生成、构建及验包入口选择范围，不维护三套源码。

| 包型 | 本地证据 | 结果 |
| --- | --- | --- |
| SR增强 | 原可用SR包保留；此前统一入口同成品验包于11月26日00:09结束 | 3DEX、24功能类、236排除类无引用，原签名及AEP检查通过 |
| 音乐增强 | `multiwindow-music-enhancement-05.33.33-20261126-091503145`，同成品验包10:17结束 | 3DEX共11,340类，238功能类、26排除类无引用、21公共F10类、40项decoded差异；原签名、运行库、native与AEP检查通过 |
| 完整增强＋采集 | `multiwindow-full-05.33.33-20261126-110456882`，同成品验包12:15结束 | 3DEX共11,364类，258功能类、308项canonical比较、305项允许输入差异；完整ID/VIN、签名、运行库、native与AEP检查通过 |

音乐和完整包各只完整构建一次。构建入口返回75后，对原四件成品进行独立审核及原resume验包，最终均返回0且 `builtAgain=false`。两包生成器安装的目标类均与本次装配前像相同；完整258类另与V234输入记录及维护目标逐项相同。

音乐身份为 `com.hozonauto.multiwindow.music-enhancement`，完整身份为 `com.hozonauto.multiwindow`，SR身份为 `com.hozonauto.multiwindow.sr-sample`。不同ID分别授权；本轮验证没有签发激活码、操作车机或公开发布。

静态解析保留音乐54条、完整88条外部继承成员提示，不当作完整ART/平台ABI证明。所有实例仍为 `runtimeVerified=false`，未完成本轮车辆导入、跨包替换、生命周期与真实信号验收；AEP验证限原author-create/payload与独立结构检查，不宣称full信封解密。暂停的音乐启动跟随修复未合入。

维护数据收尾仅修改音乐/SR模板的22个历史类外摘要、6个过期候选绑定，并为统一scope补齐采集报告脚本精确provider及两模板摘要。三文件于12:21安装，原历史宿主合同SR5/music6、全部有效pin、选源及拒绝未审核/待生成计划的门禁通过。无功能源码、宿主、工具算法、作者密钥、APK签名或身份变更。

接收查询：`E:/muwindown/.work/profile-validation-20261126/control/{music,full}/MAINLINE-FINAL-RECEPTION.json`；维护数据安装见同run的 `control/maintenance-data/INSTALL-RESULT.json`。两包四件成品均已登记本地产物与授权台账，原激活记录保留。当前三包成品统一放在维护工程的 `out/music`、`out/full`、`out/sr`（完整路径前缀为 `E:/muwindown/HozonMultiWindow-app-enhance/`），每包四附件；归集只变存放路径，不改文件名、内容或原验收结论。验证载荷按实际消费者解除表收尾，报告移至control保留后可查询；旧报告路径不代表已清理实例可继续运行。

2026-11-26本轮收尾完成：20项临时载荷、134,308文件已清理，逻辑4,517,056,288字节；两次卷空间净增测量合计4,804,767,744字节（同期卷变化不等于物理分配证明），最后实测可用20,562,530,304字节。两包各out四件原路径、26份27,150,050字节报告、control/handoffs及生产/原SR/暂停音乐资料保留，899项最终保护文件size/mtime不变。两个输出根仅余out，不再是第二份维护工程。

音乐四附件的归集与旧源精确清理已接收，映射见 `E:/muwindown/.work/workspace-governance/M1-MUSIC-PATH-MAP.json`。完整/SR八附件已逐件复制并回读校验，映射见同目录 `M23-PATH-MAP.json`；台账附件原生链接指向中央成品。完整/SR旧源八件已于2026-11-26 15:10精确清理，父目录与SR额外旧full基线JSON保留；八件逻辑833,669,947字节，卷可用空间净增833,683,456字节，见 e-disk-space-audit-20261124/M23-DELETE-RESULT.json。历史验收回执不回写，旧路径不代表另一套维护工程。
