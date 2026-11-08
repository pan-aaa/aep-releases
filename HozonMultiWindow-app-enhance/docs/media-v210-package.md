# V2.0.10 当前已实现完整功能包

2026-11-08 18:55:55 +08:00，唯一正式发行完成。产品V1.3.1／增强V2.0.10，build ID `multiwindow-05.33.33-20261108-184140876`，VIN激活。当前包尚未实车验收或由本线安装。

| 交付 | 大小（字节） | SHA256 |
| --- | ---: | --- |
| [AEP](../out/多窗口桌面-哪吒%20L（EP32）-V1.3.1-2026-1108-1841.aep) | 207194696 | `6913dc7914162994ce7a95c3597c52f4af0b9229e3be1cafbd7b9cb67fdb945e` |
| [APK](../out/multiwindow-05.33.33-20261108-184140876.apk) | 207185926 | `3df95623075f4a962a91ebd3ac15f841cfacaa6ed09ef1dfcc561efb8685f8e4` |
| [发行记录](../out/multiwindow-05.33.33-20261108-184140876.json) | 2156242 | `a193ebdfc4e49a1374cd9d9ec924d6f93185a1a7744b13cdd134f7af5ef569ed` |
| [AEP索引](../out/multiwindow-05.33.33-20261108-184140876.aep.json) | 1228 | `539cab6ffcb41cf2299bed33c051eb8f5471feff1def7080e8a04b31045a71d9` |

## 本次范围

- 原音源栏末尾＋，发现当前用户已装音源、显示已加入状态、添加/移除、持久保存及原厂方式切换。
- 四层能力：启动入口、真实媒体连接、公开控制能力、经验歌词状态。失败显示原因，添加不等于播放或有词。
- 有界持久音乐诊断与离线导出，进程/包/选择/连接/请求关联；31 stage、26 reason，额外最多64个动态音源键，超限有计数。不记录曲名、歌词正文、token或凭据。
- Browser失败后的条件兼容连接：宿主已有MEDIA_CONTENT_CONTROL授权时，仅接受选中应用的唯一系统MediaSession token。
- 真实选中会话元数据→既有经验搜词客户端→现有卡内歌词视图；保留请求取消、切歌/切源/重连/seek/detach失效及PlaybackState原始时钟。原生网易经验链、QQ原车窗口和V2.0.9绘制修复保留。
- 原九采集/图标类保持；原厂九个SO、作者/增强身份、证书与兼容条件保持。没有新SDK或官方接入调研候选混入。

## 完整发行证据

唯一builder：`01a1b52c-b023-7ea1-a393-445e36c96569`（原经验歌词试用包）。入口PID4776，18:41:24.200启动、18:55:50.225结束；同次前后冻结检查均0。没有第二次完整发行入口。

- [入口终态](../.work/release-20261108T184124351/entry-result.json)：buildExitCode=0、finalVerificationExitCode=0、exitCode=0，runtimeVerified=false。
- [最终成品检查](../.work/release-20261108T184124351/final-verification.json)：三份DEX、88功能类、五日志类、允许的方法/资源差异、九原厂SO、身份/兼容、运行库和AEP检查均通过；报告SHA256 `70ef341b2fbf4c90ff5be5340ad49095425d84daad8a0a590af48a287c208239`。
- [builder终态收据](../../specs/enhancement-roadmap/parallel-20261107/lyrics-incident-20261108/historical-owner/supply-candidate-20261108/V210/RESULT.json)：fullOfflineReleasePassed=true；四产物存在且摘要匹配。
- [源码冻结](../patches/mainline-media-next-20261108/FREEZE.json)：14572输入，SHA256 `5cc401348415b4ffab523f158480625d3c7bc3d2b94370e70d2d94e644d23274`；inputSet `3e7abc5b84c9fe8421eb40c49d55033f230276674a395d683116bc92744628db`。
- 源码提交 `31c694124fb138cc8f62359f5e0b8b115795cc78`，冻结提交 `2f8d0631c5ddc944ab71e6d46418743a2b9e9219`。完整范围是88功能类、5日志类和2宿主的95类ABI/隔离汇编；旧plus-only审批已撤销留档，没有先发旧范围包。

## 尚未完成

严格源端整词身份/时钟合同、统一外部传输及各应用官方接入仍未完成。经验搜词不等于播放器原生供词，同名录音的不同版本仍可能匹配。汽水当前宿主授权、唯一active token与拒连是否实际改善，风火轮/汽水卡内像素、控制回执和长期稳定性都需同包实车验证。

盲区LCA分支静态条件可达，但自然转弯当时的订阅/事件/门控、侧视画面、声音与Unity实际消费仍缺证。几何/LCC、换边消费者、完整动态UI等开放地图需求没有借本次合包关闭。没有新增/运行单元测试、ART或设备验收、full信封解密、远端推送或发布。

同包验收顺序与缺能力回退见[ACCEPTANCE](../patches/mainline-media-next-20261108/ACCEPTANCE.md)。后续官方接入调研独立推进，不阻塞已完成发行；网易首次空白缺早期日志，按用户要求等待再次复现再查。
