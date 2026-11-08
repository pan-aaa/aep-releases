# 原生网易／QQ 首包集成准备

当前状态：**补丁已准备，未应用生产，未构建歌词 APK/AEP**。原 1327 采集包保持不变。第三方汽水／风火轮、统一外部供词、工单 04 均不是本首包前置。

2026-11-08 最新增量：共用层十一Java/50类已包含网易 Session 接收、身份/签名校验、条件绑定和生命周期；网易五类/四宿主七方法支持缓存重发与失效。候选编译/ABI/隔离汇编通过，源端可信状态/位置和实际选择端点仍缺，未生产注册。详见[integration合同](integration/NETEASE-SESSION-CONTRACT.md)。下述九源/35类为11月7日历史数量。

2026-11-07阶段增量见 [integration/README.md](integration/README.md) 与 [netease/README.md](netease/README.md)：当时共用35类与网易请求五类均已通过本地编译/静态/隔离汇编，源头位置/状态及授权接收未闭合。新增独立经验试用版在另一副本使用 V2.0.7；本目录“未构建”指严格主线，不覆盖其独立发行状态。下方 common/strict/historical 保留输入原字节，不含后续增量。

本目录从当前 `78a1d3f` 生产宿主逐方法构建了四类十四方法的候选接线，方法外字节和未选方法保持一致。`preparation.json` 固定 before/after SHA、方法差异、Java 组合、受控生成配置及复用的两份编译报告；没有重跑五包调查或旧封存验收。

## 可直接复用的集成内容

- `common/java/`：LyricDocument、LyricProtocol、SmallLyricView 三份权威 Java 原字节。
- `historical/java/`：McLyricEngine、LyricHost 原五源候选中的两份 Java，沿用原车匿名歌词窗口。
- `strict/java/`：原生线交付的两份严格修订，QQ 5／网易 8 仅接受带身份文档；匿名词、位置和播放态不驱动增强层。
- `host-patches/`：十四份 before/after 和 diff。真实接线包括歌词回调、元数据/源变化、进度、seek、holder 构造与更新。
- `candidate/decoded/`：基于当前生产四类应用上述方法后的审查副本，**不能整文件覆盖生产**。
- `candidate/metadata/feature-generation.json`：只追加歌词 Java 包范围，保留采集和图标范围、min API 与 DEX 分区。
- `before/`：当前四宿主的原字节输入，供逐方法合同验证；不是原厂 APK。

历史组合和严格组合各自均为五 Java。不能同时装入两种组合，也不能混用旧 Engine 与新 Host。两种组合共同使用同一份十四方法补丁。两份已通过的 javac/D8/闭包和局部汇编报告仅证明各候选，最终生产组合仍须受控生成及唯一完整发行检查。

## 交付决定的精确差异

| 路线 | 首包实际行为 | 目前不能承诺的部分 |
| --- | --- | --- |
| 历史原生路径 | 接收原车网易／QQ 行号和歌词列表，展示小卡三行、大卡测量布局、长句单程滚动；已加本地切歌/切源/seek/销毁防护 | 切到 B 后才到达的 A 旧歌词可能被当成 B；同曲旧句乱序及旧进度不能严格辨认。未实车复现，也不能保证没有 |
| 严格修订 | 拒收两源匿名输入，等待带身份文档与可靠位置 | 当前没有接入可靠原生适配器，单独装入只显示曲目信息，不能交付为可用歌词包 |

历史路径的问题来自 OEM `onLyricChanged(int,List)` 和 `onProgressChanged(int)` 缺少曲目/请求身份，并非缺 UI 实现或第三方研究。保留严格要求时，需要另外完成原生身份链；QQ 上游已有查询 ID，但桌面权限及独立进度仍未闭合；网易上游发布有重新绑定当前 ID 的缺口。只改桌面末端无法补出丢失身份。

**用户已明确选择：仍须严格防串词，补齐上游适配后再出包。** 严格主线选用 strict 及后续 integration 增量；另行授权的独立经验试用包使用 historical，并单列迟到匿名输入边界。主线负责网易与共用接线，原歌词线负责QQ候选；不再等待放宽确认，第三方不作为前置。上游适配未闭合前仍不宣称严格首包可用。

## 决定后立即执行的生产步骤

1. 再核对 `preparation.json` 中五项生产输入摘要，以及 `integration/verification.json` 对应的源码摘要。严格主线取当前 `integration/java` 十一份完整组合，再纳入实际完成并复核的端点；经验试用组合的五 Java 仅用于其独立路线。
2. 逐方法应用十四补丁，再应用 `integration/host-patches/` 的两处入口增量，仍为四宿主十四方法。核对 before、after、原 `.locals`、方法外字节与未选方法；旧匿名歌词 Runnable 替换一次，不保留重复投递。
3. 先审阅经验副本交付的 `preservedHostClasses` 工具增量，确保新增包范围不会删除原宿主；再应用生成配置并用固定 Python 运行受控 `scripts/regenerate_features.py --install`，纳入全部内部类。歌词候选的旧 DEX 不作生产发行输入。
4. 按生成报告和十四方法差异更新现有发行合同，保留历史 preimage 和不可弱化的断言；新增强修订及 build-id，沿用作者、证书、激活模式、原厂 SO 和采集功能。
5. 运行唯一 `scripts/build_release.py` 完整链并检查最终签名 APK 全 DEX 和 AEP。审查、出包及设备验收分别记状态；不覆盖 1327，不自动安装或修改播放器/权限。

目前已完成原十四方法及共用入口增量的离线准备和编译，真实端点仍未接，尚未修改 target、发行合同或版本元数据。现成 UI/解析代码和候选编译不等于原生可用首包已交付。
