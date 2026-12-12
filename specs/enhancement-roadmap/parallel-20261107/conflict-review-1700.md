# 并行工作交叉与冲突检查

检查时间：2026-11-07 16:58—17:00，北京时间。依据实际文件、Git 状态及各会话快照，结论仅覆盖本次观察。

结论：目前未发现经验出包副本写入主线目录或覆盖主线生产文件；存在两处明确的后续集成交叉，已交唯一主线处理，尚未宣称合并完成。

## 目录与构建隔离

- 严格主线：`E:/muwindown/HozonMultiWindow-app-enhance`；经验试用：`E:/muwindown-builds/native-lyrics-historical-20261107`。
- 遍历副本 14,939 个文件，未发现 reparse point、符号链接或多链接文件；错误数 0。副本不含共享 Git index。
- common 三份及 historical 两份 Java 的副本摘要分别与源候选一致。主线新增共用代码位于 `patches/native-lyrics-first/integration/`，五份原候选保持独立。
- 主线 `build_release.py`、`regenerate_features.py`、`release_contract.py`、`local-tools.json` 仍与 `78a1d3f` 基线一致；副本只对后两项构建逻辑作已记录的工具增量。主工作区 Git 状态未显示 target/metadata/scripts 的生产变更。
- 实际发行调用已出现：`multiwindow-05.33.33-20261107-165913849`，审计目录 `.work/release-20261107T165857747/`。读取其 `invocation.json` 确认 cwd、out、work、临时目录和 Java home 均在经验副本。decoded/metadata 是相对于该 cwd 的路径。
- 副本历史 build-baseline 仍保存原主线 out/work 绝对路径，但唯一入口运行时已经覆盖为副本路径。旧历史字段不等于实际写入目的地，禁止绕过唯一入口复用旧命令。
- JDK、SDK、Python 可执行文件共用；项目工具、作者签名材料、缓存、输出是副本。此检查不证明设备运行或整包构建完成。

## 已发现的交叉

1. **严格 QQ 接口不一致，合并前必须对齐。** 主线 NativeLyricAdapter 为 `start(Context, Track)/stop()`；QQ 候选 QqNativeLyricAdapter 实现的是 QqLyricWire.Listener，构造要求 Selection/Sampler，没有实现上述主线接口。需由主线建立明确包装或工厂接缝，并保留真实授权/身份采样尚未接通的边界，不能用空实现标完成。
2. **共用引擎两方法都有增量。** QQ 候选和主线 integration 都修改 `McLyricEngine.onNativeIngress` 与 `clearTrack`。QQ 的失效钩子和主线的生命周期/入口屏障必须按方法语义合并；禁止整文件覆盖，合并后的实际源码需重新编译/DEX核对。
3. **出包工具存在待回收增量。** 经验副本为同包中的 58 个 OEM 宿主新增 `preservedHostClasses` 精确摘要合同，改动在 regenerate_features.py 和 release_contract.py。已要求该线交付独立 diff、前后摘要及验证，主线单独审查复用，不复制历史引擎或目标 DEX。主线目前未被这些修改覆盖。

## 版本、安装身份与资源

- 经验副本实际元数据为 V2.0.7（原经验歌词试用）；主线生产仍为 V2.0.6，主线状态明确后续严格发行使用不冲突修订，例如 V2.0.8。两个 out 目录分开。
- 两者沿用稳定 enhancementId `com.hozonauto.multiwindow` 和 VIN 模式。交付应作为同增强身份的替换版本，不将经验版与严格版说明为两份可叠加增强。暂无自动安装授权或执行。
- QQ 候选和第三方研究均正常完成/idle；当前执行的是严格主线和经验出包。第四路仅是任务调度例外，不能豁免平台实际并发/限流或本机资源竞争。

## 已采取的协调动作

已向严格主线发送接口与两方法重叠的具体位置，要求其统一接入；向经验出包会话要求封存工具差异和实际写入路径。两线继续各自任务，不唤醒已完成会话，也不另开工作线。协调者仅修改调度记录，未修改任一生产实现。接口对齐和工具回收仍待主线实施、核验。

随后实际快照确认：主线已回复认可 QQ 构造/接口差异，正在准备绑定适配及两失效钩子合并后重编译；经验会话已接受工具差异独立交付、实际写入路径核对及同增强身份替换说明。两线均 active/inProgress、error=null。此为接手确认，不代表修复核验已完成。
