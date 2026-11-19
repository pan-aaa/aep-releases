# 2026-11-19 真实暂停窗口：文档保留、宿主休眠隐藏
本轮只读分析 root 新取回的两份真实滚动日志及本地持久歌词日志，不连接设备、不重扫旧20份、不生成或回放事件。复用 root 的 `music-export`，另用既有 `scripts/export_lyric_health.py` 将两份新滚动日志中的真实health导出到本目录 `runtime-health`：exit0，114行，reject/truncated/over-budget均0。输入bytes/SHA见 `RUNTIME-INPUTS.json`；保留的18条frame、5条health、24条event原导出行及全部原文行号见 `RUNTIME-WINDOW.json`。
## 窗口与版本边界
观察到的身份：`process=2794-36421452530796 source=app:io.neta.music selection=2 connection=10 flow=15 request=16 document_seq=12`。原日志路径为 `.work/car1-source-readonly-20261119T185639/`，两卷共18,101,527 bytes；root已有offline exporter得到8641条event及551条v8 frame。全部event source都是外部app来源（io.neta.music或com.mytv.mymusic），没有原厂oem:netease事件。
root在19:05:21的只读安装快照将当时挂载APK识别为V223，hash `9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481`。这个后采快照不单独证明此前每一个process期间的精确安装版本，更不证明当前候选已安装或验收；本窗口日志本身为v8/v1实际记录，pause_boundary行数为0。
## 实际关键时序
以下时间由payload `wall_ms`转为Asia/Shanghai；异步writer外层时间可能略晚。所有间隔用`mono_ms`计算。`SUBMIT/DRAW`是调用采样，并不是视频像素证明。
| 时间 | mono_ms | 实际观察 |
| --- | ---: | --- |
| 18:19:58.197 | 37913711 | 同doc12仍playing，position169849，row35 |
| 18:20:00.076 | 37915583 | 同doc12暂停提交，speed0，position171711，row35，age118ms |
| 18:20:00.120 | 37915627 | 同doc12暂停DRAW，age160ms |
| 18:20:01.328 | 37916844 | 同doc12 HOST hidden，age1379ms |
| 18:44:55.909 | 39412277 | 同doc12/同trace在原position171711重新提交，仍speed0，age1496811ms |
| 18:44:55.925 | 39412293 | 同doc12在原row35重新DRAW，仍speed0 |
| 18:44:57.498 | 39413865 | 同doc12恢复playing，position173051，row36 |
| 18:45:07.631 | 39424007 | doc12最终closed，此时已playing，position182816 |

直接解释第一处hidden的health原行：

- seq55，2026-11-19T18:20:01.329+08:00，mono37916845：`lifecycle=sleep trigger=window route=external playback=paused playback_gate=ready request=document document=external display=root_hidden last_clear=none sample_age=0_to_5s`。原文：`.work\car1-source-readonly-20261119T185639\mutwindown-20261119-1807.log:8388; .work\car1-source-readonly-20261119T185639\lyric-health-1.log:387`。
- seq56，2026-11-19T18:44:55.909+08:00，mono39412277：`lifecycle=active trigger=attach route=external playback=paused playback_gate=ready request=document document=external display=lyric_submitted last_clear=none sample_age=over_120s`。原文：`.work\car1-source-readonly-20261119T185639\mutwindown-20261119-1807.log:11047; .work\car1-source-readonly-20261119T185639\lyric-health-1.log:388`。

从暂停SUBMIT到第一处HOST hidden仅1261ms；该行明确与`sleep/window/root_hidden`同步，文档仍为external、last_clear仍none。它不是五秒旧样本关Run的观测。
从暂停DRAW到相同doc12在同一position再次DRAW共1,496,666ms（24分56.666秒）；重新绘制时源样本age为1,496,811ms，没有重盖新观察时钟。记录支持这段外部暂停文档跨过五秒被保留，窗口可见性恢复后继续使用原文档。不能由此推断隐藏期间连续像素或其他未采到的暂停窗口。
18:45:07.631才记录doc12 closed，同时实际event为`external_metadata reason=metadata_changed`、原flow15/req16 `clear reason=cancelled`和`external_playback reason=playback_missing`；随后18:45:08.746新flow17/req18被接受，18:45:10.046新文档提交。这是在已恢复播放后的metadata/状态边界，不能回算为18:20暂停五秒失效，也不能把metadata_changed简化成已证明用户手动切歌（它还可能来自一致性/重播判定）。
## 对当前根因分支的含义
这是选中的外部真实MediaSession路线。当前代码中`SelectionGuard.externalSelected`与`permitsAnonymousOem`互斥；`McLyricEngine.render:632–639`遇到externalSelected直接调用`ExternalLyrics.present(host)`并return，历史OEM Run、retire和Held代码在后面。`ExternalLyrics.validState:173–183`接受合法PAUSED且不按观察age>5秒拒绝；`present:346–379`保留原Sample时间并传原position。实际health也明确route=external。
因此该窗口不能给OEM bool/metadata ingress/Track重建、五秒retirement或原厂canNewSong定时器提供验收结论；也没有支持为它修改那些分支。原厂setter确实改变原厂child UI，但本窗口首先hidden有真实root_hidden/sleep证据，不能把不同路线拼成根因。当前源码引用仅用于说明路线分离，不冒充对车上V223字节码逐方法回读。
此窗口形成了具体新结论：**原暂停文档保留，首次可见性丢失对应宿主窗口休眠/根隐藏；恢复后原文档在原位置重新提交/绘制。** 仍未捕获“根/面板持续可见、identity与确认位置不变，却约五秒清除增强歌词”的实际故障。因此新增业务缺陷未证明、无安全新candidate，事件继续开放。
