# EP32/EP40 多窗口全模块静态候选清单与场景矩阵

当前输入位置（2026-12-01）：EP32读取 `E:/muwindown/HozonMultiWindow-app-enhance/input/original.apk`；EP40 donor读取 `E:/muwindown/HozonMultiWindow-app-enhance/input/baselines/originals/application-3.08.16/com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk`。下文旧文件名、原命令和测量结论为历史事实；真实脚本已迁接这两个输入，本次只整理路径，未重跑原分析或实车验证。

现行路径（2026-11-29实际迁接）：本页列出的工作区根静态报告、paths/strings/classes和六个分析辅助脚本已移到 `E:/muwindown/排查/双版本静态对照`；报告原字节保留，下面历史测量/原命令按当时事实保留。分析脚本从自身目录定位报告、从工作区根读取原APK/既有提取目录，调用不再依赖cwd；本次未重跑分析。逐文件映射见原治理CURRENT-COORDINATION.json/staticComparisonShallowMigration1129。


> 仅离线检查 `HozonMultiWindow.apk`（EP32）与 `com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk`（EP40）。无实车/ADB；条目、类名、资源或字符串命中只能证明打包候选，不能写成运行时支持。

## 基线与证据

- APK 大小：EP32 206,714,938 B；EP40 191,450,397 B。两者均 arm64，含 3 个 DEX、Unity/IL2CPP、MMKV、PAG、ffavc、RSSupport。
- DEX 大小：EP32 6,978,400/2,016,460/5,138,488 B；EP40 6,846,536/2,000,548/5,906,972 B。两版字符串均命中 `com.hozonauto.multiwindow`、`DockCard*`、`SplitConstraintLayout`、`AdasNnpView`、`CarMediaManager`、`MMKV`、`GesturesView`。
- ZIP path 精确差异：EP32-only 1,328 条（952 XML、359 PNG）；EP40-only 1,879 条（1,483 XML、388 PNG）。EP32 有 `assets/bin/Data/sharedassets2.assets.split25`，EP40 有 `sharedassets4.assets.split0/.split1`；两版均有 ep32/36/40/41 车辆资产。
- 可复查文件：`.ep32.paths.txt`、`.ep40.paths.txt`、`.tmp_ep32.strings.txt`、`.tmp_ep40.strings.txt`、`.tmp_ep32.classes.txt`、`.tmp_ep40.classes.txt`；均由 APK 条目/`classes*.dex` 静态抽取生成。

## 模块与场景矩阵

|模块|静态候选证据|EP32/EP40 差异及迁移价值|正向场景（待实车）|异常/退出场景（待实车）|
|---|---|---|---|---|
|桌面壳/Launcher|`EP40_Launcher/UnityPlayerActivity`；`defaultcardlist.json`、`dock_ep32.json`、`dock_ep36.json`；`DockCardHelper/Animator`|两版均有 Unity 壳和 Dock；EP32-only 有 `bg_launcher_music*`、`btn_launcher_alone_*`|冷启动、卡片点击、返回桌面|Unity surface/卡片缺失、壳崩溃后降级|
|SR/驾驶模式|SR 字符串、`icon_sr_dantaban/eco/normal/sport`、`img_sr_mask`|EP32 多 night-v8；EP40 多 `comfort_night`，只是资源差异|Normal/Eco/Sport/DanTaBan 切换|车辆信号缺失、切换中断、不可用兜底|
|音乐卡片/媒体|`CarMediaManager`、`MediaSession`、USB transaction 字符串；EP32 `dock_card_button_*`、歌词/循环/展开图标；EP40 `DockCardItemMediaBigBinding`、`dock_card_media_selector_bg`、source selector|EP32 候选更偏展开/歌词控制；EP40 有 Big media/source selector 布局|BT/USB/Radio 选择、播放控制、歌词展开|无源、USB 空、会话断开、按钮禁用、关闭卡片|
|应用框/桌面窗口|`WindowManager`、`WindowInsets`、`ActivityView`；`bg_activity_window`、`bg_dialog_window*`、`ic_common_fullscreen/exit_fullscreen`、`fullscreen_mask`|两版都有全屏/窗口背景，EP32 还有多 sw1080/sw1600 land 资源|打开应用框、全屏/退出、关闭|创建失败、尺寸/旋转不匹配、焦点错误|
|布局/分屏|`splitscreenmanager`、`SplitReceiver/Util`、`SplitConstraintLayout`、`SplitGuidanceTbtFloatingView`、`SplitSkinTrafficLaneView`、`split_guidance_tbt_floating_bg*`|两版均有分屏/TBT/车道线候选，主题文件命名不同|地图+卡片、拖分割线、TBT 浮卡|广播丢失、拖动越界、地图未就绪、退化单窗|
|导航/NNP|`NavigationRenderer`、`CarNavigationInstrumentCluster`、`route_guide_*`/`public_route_*`；`AdasNnpView`、状态 runnable、`map_nnp_*`|两版均有路线/NNP/交通灯/限速资源；EP40 多 comfort_night|规划→引导→退出；NNP 待机/激活/暂停|断网/规划失败、校准失败、接管/故障弹窗、状态清理；安全提示需实车验真|
|输入/方向盘/触控|`CarInputManager`、`InputCaptureResponseEnum`、`GesturesView`、`HorizontalSeekBar`；输入框/验证码/密码布局|EP32 有 ep32/ep36 输入布局；EP40 有 comfort_night 输入背景|触控/滑动、方向盘捕获、提交/删除|捕获失败、键盘遮挡、非法输入、取消返回|
|动画/转场|EP32-only `activity_*`、`dialog_*`、`dock_card_activity_*`、`hud_*`、`toast_*`、scale/alpha animator 共 61 条；共同 `WindowInsetsAnimationCompat`|EP32 命名转场更全；EP40 新增 anim 很少，可能复用代码/主题，不能据此判删|卡片/对话框/HUD/Toast 转场|中断、快速重复点击、首帧跳变|
|持久化/恢复|共同 MMKV/native；EP40 额外 SensorsData `Persistent*`，两版有 Unity persistent surface 字符串|候选为本地状态恢复；分析 SDK 持久数据不等于业务键|热/冷启动保留卡片、媒体、主题|MMKV 损坏/迁移失败、首次默认、存储不可用|
|异常/降级|`LeftCardFullScreenErrorBinding`、ErrorDialog、`NoRouteFoundException`、`UnsatisfiedLinkError`、Car service Dead object、fallback 字符串；EP40 有 full-screen comfort_night error 背景|静态上存在错误弹窗/字体/路由/服务失败处理线索|服务正常时进入模块|Car service/Unity/地图失败、路由缺失、全屏错误后回桌面或保留导航（待验）|
|性能/可访问性|Unity/IL2CPP/PAG、`WindowOnFrameMetricsAvailableListener`、无障碍/触控类|native 大小差异仅是候选测量入口，不代表性能|分屏+地图+媒体连续操作|低内存、首帧超时、掉帧、TalkBack/触控探索|

## 待实车用例

1. 冷启动（断网/有网）；记录首屏、卡片和恢复时间。
2. Dock 新增/删除/重排，音乐展开、歌词、源切换、空 USB、会话中断。
3. 地图+媒体/车辆卡片分屏，拖分割线到边界，导航开始/结束切换。
4. 导航无路线、规划失败、开始/退出引导、断网恢复；TBT/车道线显示。
5. NNP 待机/激活/暂停/故障/接管/校准失败，验证安全提示与状态清理。
6. 触控/方向盘输入、搜索/验证码/密码框、键盘遮挡、非法输入、取消返回。
7. 来电接通/挂断与媒体焦点，返回桌面和导航并行显示。
8. 热/冷启动恢复卡片、媒体、主题；清空或破坏 MMKV 后默认值。
9. 杀 Unity、重启地图/Car service、低内存、不同分辨率，记录降级路径。
10. 连续 60 秒拖分割线/媒体切换/地图引导，采集帧率、ANR、内存和日志；执行触控探索。

## 未验证项

车辆信号与权限、真实 Activity/Service 导出、窗口层级/分屏策略、媒体源可用性、NNP 安全状态、持久化键与迁移、异常降级顺序、帧率/ANR/内存、尺寸坐标均未验证。资源同名或缺失只表示打包差异。
