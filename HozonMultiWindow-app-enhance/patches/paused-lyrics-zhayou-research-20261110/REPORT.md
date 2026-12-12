# 暂停歌词及吒友爱听只读研究

2026-11-10。暂停保词为既有契约；五秒过期的静态冲突已定位，详见ROOT-CAUSE.md。新隔离保词候选另置paused-lyrics-retain-20261110-r2，不改本研究输入与生产。尚无本次暂停到清词的完整运行事件链。

## 吒友爱听的实际身份与入口

车1用户0安装件已用pm path、只读pull、aapt2 badging及Manifest逐字核对：应用标签**吒友爱听**，包名`io.neta.music`，versionName`0.0.4`、versionCode`4`，APK SHA256=`6f384090c2f9d9177a912088db1c80fbc6b98d3fb5a66c45cc87201134d86891`，启动Activity为`io.neta.music.MainActivity`。邻近可疑包com.mytv.mymusic也已核对，其标签不同，不能用名称猜映射。原始包详情仅在.local/忽略目录，公开只留命令摘要。

该安装件公开`io.neta.music.playback.PlaybackService`，exported=true，声明`androidx.media3.session.MediaSessionService`，未声明旧MediaBrowserService/MediaLibraryService action。当前宿主SourceDiscovery会从Media3声明或已授权系统会话发现它；源码明确不把Media3服务直接当成旧MediaBrowser端点。SourceCatalog无该包对应OEM sourceId，按app:io.neta.music注册的通用外部入口进入；不得猜为QQ/网易等原厂路线。真实已加入成员与当前选择仍以桌面列表/公开诊断为准，未读取私有偏好。

## 按钮与控制能力

| 项目 | 第一手证据 | 可确认与限制 |
|---|---|---|
| 桌面循环/收藏图标消失 | SourceCard.external直接隐藏dock_card_btn_loop/list；BrowserSession.command无循环/收藏分支 | 吒友经通用外部路线时同样适用，消失由当前桌面策略造成，不能解释为该App不支持 |
| 当前系统会话 | 12:51 io.neta.music active=true，STATE_PAUSED，actions=7340029(0x6ffffd)，custom actions=[]，rating type=0 | 当前声明含SET_REPEAT_MODE、SET_SHUFFLE_MODE、SET_RATING；声明不是执行回执，rating type0也不能证明收藏语义 |
| 服务实现 | 实际安装件PlaybackService继承MediaSessionService，使用自有包装播放器/Media3会话；DEX静态提取保留 | 当前能建立会话，但本轮不发控制，不证明桌面有权绑定或控制成功 |
| 收藏业务线索 | 安装件有FavoriteCallback、favorites业务和legacy onSetRating桥接索引 | 仍缺从真实会话rating/custom command到当前曲目收藏及状态反馈的闭合证据，不能把标准rating直接当收藏 |
| 循环/随机 | 会话声明能力存在，混淆播放器与Media3桥接有方法索引 | 尚未核实具体模式值映射、当前状态读取与修改后反馈，不下“已可适配”结论 |

汽水/风火轮既有结论见music-control-capability-20261110/REPORT.md；本次新增吒友，不实施任何第三方按钮、控制或状态模型。三款不能按一套假状态处理；具体权限、同曲/切歌、旧token、应用替换与多会话场景仍须逐个闭合。

## 取证与边界

DEVICE-COMMANDS.json、DETAIL-COMMANDS.json、DEX-COMMANDS.json记录实际命令终态及摘要。原始媒体文本、APK/DEX和整库反汇编仅置.local/并由.gitignore排除；公开只保留必要静态方法与摘要，无媒体原文。未控制播放、安装、重启、清日志、授予权限、读取私有偏好或联网取词，未修改旧发行或生产。

SDK直接baksmali Main尝试失败（该JAR该类无Java main）；随后改用已装SDK dexdump只读提取成功，不改任何检查要求、不完整构建APK。DEX方法等价不替代实车运行、像素或事件时序证据。

## 主线现场补采纠错

13:00 的 car1-paused-netease-20261110T130052/ 中 pid/path 实际查询 com.hozonauto.netahome（原厂桌面），不能当作多窗口 PID 证据；旧记录保留。13:48:54 新只读目录 car1-paused-multiwindow-20261110T134854/ 查询真实 com.hozonauto.multiwindow，PID 前后为 27122，挂载摘要仍为 V215 的 7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65。inputs-corrected-car1/RESULT.json 是主线原始结果副本，SUPPLEMENTAL-EVIDENCE.json 固定结果与命令清单摘要。13:00 日志只有缓冲头；后续 PID 过滤日志也未据缺行认定根因。本研究未重新读取无新增内容的日志。完整暂停→样本拒绝→断开→清词的运行因果仍未验证；不再等待或重复索取现场。
