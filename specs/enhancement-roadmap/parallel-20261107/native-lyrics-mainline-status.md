# 主线原生首包状态

## 2026-11-08 最新接续

已完成网易桌面 Session 接收与同实例缓存重发的本地代码：`integration/NeteaseSessionWire`、`NeteaseNativeAdapterBinding`（十一Java/50类）及播放器 `NeteaseLyricBridge`（五类、四宿主七方法）。校验包签名、user/token选择、process/song/playback/request身份、字段类型/顺序、过期、nonce；连接销毁、超时、宿主失效及采样异常关闭。原六方法补丁保持，第七方法在原有onCommand入口加一条调用；不发送实际媒体命令。

最终共用报告 `.work/strict-lifecycle-mkw6xhgn/report.json` SHA `8b6de42415d641f2d094dc139d73233ba50781fe283e228159a0565bfa0e0863`：50类、250方法、1455调用、5命令exit0，11113项宿主ABI及四宿主十四方法隔离汇编通过。网易 `.work/netease-request-zimgeibm/report.json` SHA `64809d716236d4a245461f70eb0150dfa4b6e4d6c178aca7ea9c5e35bcbec47a`：五类、33方法、313调用、6命令exit0，四宿主七方法通过。报告原文分别归档 `evidence/20261108-session-report.json`。

四阶段：源码已实现本切片；候选检查通过；生产未集成；严格端到端未可用。仍缺实际EndpointProvider、能从源头证明同一播放/seek实例的状态/位置、QQ正常授权/选定user-token/同实例Sampler及最终实车验收。没有注册默认成功provider；不构建只剩曲目信息却声称严格可用的新包。具体接缝、播放器签名、最小合法验证动作、退化行为见[Session合同](../../../HozonMultiWindow-app-enhance/patches/native-lyrics-first/integration/NETEASE-SESSION-CONTRACT.md)。

经验165913849两份生成器diff已审阅：宿主保留方向可用，release_contract重新读取默认plan的前一发行绑定须补正；本次不改主线scripts。只延续原会话主线写入，未新建/唤醒其他会话或改dispatch的待投递事实。生产target/metadata/out、1327与经验V2.0.7保持；无应用执行、单元测试、设备操作或发布。

以下为11月7日历史状态，数量与transport缺口以本节为准。

2026-11-07。主线继续严格原生网易身份链及共用集成。用户新增独立经验试用包例外，由「原经验歌词试用包」在独立副本完成 V2.0.7；主线已核对其完整入口终态和 APK/AEP 摘要，见[交付索引](../../../HozonMultiWindow-app-enhance/docs/historical-lyrics-v207-package.md)。主线未固定新版本，后续严格发行使用不冲突修订（例如 V2.0.8）。本轮主线没有新建会话/代理或设备写入。

## 已实际完成

本轮新增可审查实现位于工程 `patches/native-lyrics-first/integration/` 和 `netease/`：共用生命周期、Session入口屏障、不可变metadata快照、QQ包装接缝及两失效hook合并，35类编译/DEX/四宿主十四方法汇编通过；网易请求源头五类/三宿主六方法补丁也通过编译、真实ABI与汇编。报告和两轴复核已落盘，未写生产、未出严格包、未执行设备写入。

已读取 native-lyrics-first.md、lyrics/native-first/RESULT.md、INTEGRATION-ORDER.md、ADAPTER-SEAM.md。复用原五Java/十四方法与两Java严格修订及通过的编译报告，没有重拉APK或重跑旧审计。

主线集成准备落在 `E:/muwindown/HozonMultiWindow-app-enhance/patches/native-lyrics-first/`：

- 四生产宿主的十四方法已在独立审查副本中完成替换；before/after摘要、方法外字节、未选方法和locals核对通过。
- common三Java、历史两Java、严格两Java分别保存；每个组合五Java，不混合。
- 已准备现有生成器的歌词包范围配置。后续使用原受控生成器及完整发行入口。
- 状态为 `prepared-not-installed-not-built`。生产target、版本、1327均未改，严格歌词 APK/AEP 尚未构建；独立经验版另记。

## 已解决的产品决定与当前实施

用户后续明确选择“仍须严格防串词，补齐上游适配后再出包”。严格主线不采用历史匿名路径，不再等待放宽确认；新增的独立经验试用包另按其已授权边界构建。主线继续网易身份链、共用引擎/宿主、受控生成和完整发行；QQ由原歌词线在 `lyrics/qq-native-adapter/` 独立准备；第三方独立研究，不是首包门槛。

网易 `vc.j.t(String)` 请求包装器已实现，并在实际loader网络/缓存起点确认请求归属；共享旧任务的订阅不被确认。`wi.j0.h0`建立播放代次、stop/reset失效，通过既有MediaSession发送独立请求结果事件。实际状态/进度尚无源头实例快照：hash+bitrate、匿名回调和分离native getter均不足以证明。补丁仅本地，未改安装播放器、权限或SO。QQ共用接缝和包装层见 `native-lyrics-common-seam.md`。

原生剩余阻塞：网易位置/状态的原始事件身份、同实例重发及合法桌面接收；QQ候选已交付，但真实调用授权、user/token选择和同实例采样仍未接。当前没有已满足严格端到端合同、可独立发行的原生源；若QQ率先闭合，可先交QQ并让网易回退曲目信息。

## 历史路径与新增试用包边界

历史路径能够接通已有三行显示/大卡布局/单程滚动与本地队列防护，但原车回调只给行号/文本和无身份进度：B已经切换后才抵达的A旧词仍可能被当作B。这是可指出的接口缺失，不是已实车复现。

严格两Java修订会拒绝网易/QQ全部匿名词；主线可靠上游适配未完成，单独装严格候选只剩曲目信息，不能称“可用歌词包”。因此不能同时把现有历史路径立即出包并承诺严格防串词。

上述范围决定已完成，不再向用户重复询问。经验试用包使用 common+historical 五 Java/十四方法，独立构建并明确迟到旧词/旧进度边界；严格主线继续原生身份链。集成说明和完整补丁见工程 patches/native-lyrics-first/README.md。
