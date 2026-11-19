# 会话歌词 r2：Standards 静态接收

2026-11-19。接受本次固定四源码及计划中的集成/生成/验证工具，P1=0、P2=0、P3=0。接收只绑定 manifest `0ce48b58cc4e9c99f016cea5583b87b78382f1974240fb004b24e324b7213558`，不批准发行、不证明安装或实车行为。r1 两项 P2 与拒绝回执原件保留；r1/r2 各自的 SOURCE-SEAL 及全部 12 项归档文件已逐项核 bytes/SHA。

r1 的新增 metadata 公开入口现已用局部 RuntimeException 捕获围护现场 token/Binding.valid 读取，失败清投影/memo 并返回本次 raw。原 Browser 合法门未扩大捕获。projectionOnly 现只在同 base 且本次/前次有合格 Identity，或有同 base 已接收 source marker 时成立；从未获得 Identity 的经验曲目恢复原 artist 变化预算/命令等待逻辑。真实 base 变化或 replay 还显式清 publication memo，普通 seek/cancel 不制造多余 metadata 对象。

已将 r2 相对 r1 的完整差分逐行核查：仅 ExternalLyrics 的上述三处改变，其余三源码逐字节相同。r1 报告的其余 18 项边界结论仍成立，包括身份头/文档分门、超长先拒绝、doc-only parser 拒绝、原 Browser raw 字段、同 publication 副本复用、无搜索的 extras 入口、旧 Request/frame 退休及网络 delivery 双 live 围栏、同 base hold 和新本地 epoch。没有增加权限、controller 选择、Owner/Follower、lease、严格 LyricProtocol transport 或网络预算。上游无 seq/revision、非原子采样与未观察到的 ABA 限制仍公开保留。

工具已静态核对：prepare 只在新集成目录固定当前基线；apply 在任一生产写入前检查固定 HEAD、空 staged、两轴同 manifest/四源码映射及全部 inputPins、完整 14734 输入库存、三份无关 dirty 保留、真实前像及精确候选路径，再按已审 delta 重建并逐文件替换。新增 helper 仅在生产路径不存在时写入。generate 在启动原生成器前重核完整基线加四源码的 14735 输入与三份 preservation，防止其他源码、脚本或配置漂移被正式生成接受；保留单次生成与失败日志门。原生成器本体与五个生成脚本 hash 已核。validate_production 只把固定真实宿主/API28 回读模板的 generation path/SHA 换成本轮正式报告；模板固定 hash，installed=true 断言及其他断言不变。reviewer 没有运行任何这些工具。

两份 14734 输入库存收据逐字节相等。三份当前生产源码仍等于真实前像，新 helper 的生产路径仍不存在。r2 候选与完整 diff 均与 manifest 吻合，独立只读 difflib 重建 diff 与封存 26621 字节结果逐字节相等。

另已只读核验作者的隔离生成证据：固定报告 d429cf896137ab711a8be88350a274bd44b84a3f27652e7cac5da89d8d71b839 为 passed/installed=false，9 个命令退出码均为 0；49 源输入与四候选/其余生产源一一对应，211 个生成 smali 的实际 hash 均吻合，无 unresolved class/static error/stubInDex。适配器可由原模板及声明的四类绑定逐字节重建，31 个 assert/require 调用条件未改；javap/D8 仅使用同 work cwd 下的等价相对 class 路径。完整 class 闭包材料也已固定 hash。这是作者生成证据的完整性接收，不是本 reviewer 执行编译或运行候选。

宿主 ABI 与严格回读仍由作者/主线另交实际结果；本回执不预先称其通过。正式生产生成及其类差异接收、累计 metadata 更新、完整 APK/AEP、安装与设备行为均不在本静态接收结论内。没有 reviewer 的生产/metadata/Git/网络/设备写入、单元测试或合成事件。
