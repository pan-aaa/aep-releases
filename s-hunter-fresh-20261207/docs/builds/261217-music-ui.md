# 猎装歌词主题与信息布局增量（261217）

已修改两份产品源码并通过局部 Java 编译，尚未装入 target 或任何 APK/AEP，尚无设备像素验证。12/17 联合三包及其历史记录没有加入本增量，也未被重写。

## 输入与根因

- 车主截图为白天底色，歌词当前行仍白色。有词时歌名、歌手信息不见。原图保留在当前会话附件；日志单次 curl/Python/PowerShell 均 0，ZIP 6,185,592 字节、26 成员 CRC 通过，未全量解包。
- 原 ZIP：`E:/muwindown/日志/猎装/261217-music-ui/EP41_1217-081056_all_GSn0zh.zip`，SHA256 `48A83053639F7DDCFD27BFFBDACCD01CA3FE118C912DB6DB32556E1164A8B964`。接收及最小内存观察见该目录 `receive-status.json`、`log-observation.json`。
- MusicLyrics.Document.render 将当前行写死白色，旁行写死灰色；ForegroundColorSpan 覆盖 TextView 基础色。Panel 不刷新实时 OEM 主题色；有词时主动将 media_info_layout 设为 INVISIBLE，故歌名歌手被隐藏。
- 原厂 dock_card_media_info_layout 的 tv_title/tv_album 分别引用 neutral_color_text_primary/secondary。修复采用运行时原厂 TextView 的实际颜色，避免猜测 OEM 皮肤与系统 uiMode 的对应关系。
- 日志可见 HZEP41 及 /system/res/EP41，261216-01 字符串 69 次仅说明历史日志出现。不能由字符串次数确认当前安装 APK，也不把该截图绑定到本次联合包。观察文件 metadata 四项是 MediaStore SQL 字段名，不能当作实际歌曲元数据；本次未证明截图当时具体 title/artist 实值。

## 源码行为

仅修改 MusicCardPanel.java、MusicLyrics.java；前像、最终摘要、精确差异见本批 before.json、after.json、product.patch。未修改 smali，因此没有新增 smali 静态检查。

1. Panel 每次 pre-draw 读取原厂歌名/歌手 TextView 当前颜色，分别应用于歌词当前行与旁行、紧凑歌名歌手及进度时间。宿主尚未可读时沿用当前已膨胀原厂布局的颜色。
2. MusicLyrics.palette 仅使渲染缓存失效并重新生成颜色 span；暂停时也刷新配色，继续使用原冻结进度。同步/间奏当前行使用 primary 并保留粗体，旁行使用 secondary。未改搜词、来源、打分、歌词解析或 OEM setLyric 路径。
3. 有歌词时原信息区继续让出歌词空间，另在上方音源图标右侧显示紧凑信息：上歌名、下歌手，右对齐，宽度按文字向左延伸，到源图标边界停止并以省略号收尾。空字段隐藏其对应行，不以播放状态伪装歌名。
4. 紧凑歌名采用实际原厂歌名字号的 70%，最小 3sp；歌手严格小 2sp。按实测源图标行、封面尺寸和卡片边界计算位置，不套用 L 的固定坐标。
5. 信息行高度有需要时推开封面；歌词只使用封面底到进度条之间空间，进度条与控制按钮继续保留现有间距，3/5 行按实际空间自适应。无歌词时恢复原信息区，紧凑信息隐藏。

## 诊断与车验判据

沿既有 Diagnostic.lyricTrace 与本地有界保留/导出链，不修改 Diagnostic.java。stage 54/55 按 request 与字段变化去重，不记录歌曲文本或歌词。

| stage | geometry 中 stage 后字段顺序 | 含义与边界 |
| --- | --- | --- |
| 54 | paletteSource, primaryARGB, secondaryARGB, titleChars, artistChars | paletteSource 位 1/2 分别表示原厂歌名/歌手颜色可读，0 表示沿用膨胀布局色；ARGB 是有符号 int；字段长度说明输入形状，不证明文本内容正确。 |
| 55 | metadataVisible, left, top, right, bottom, titleSp100, artistSp100, coverTop, coverBottom, lyricTop, lyricBottom, progressTop, controlsTop | 本 Panel dispatchDraw 时实际测得的局部坐标与字号；仍不是屏幕像素/无遮挡证明。字号差应为 200，封面底到歌词顶、歌词底到进度顶和进度底到控制区应保持间距。 |

既有 stage 23/24 继续报告歌词绘制路径与歌词/进度/控制间距。stage 54/55 通过现有 build/profile/session/request 关联，受既有有界日志限频控制，不承诺所有事件均落盘。

待车验：有词/无词切换；日夜主题在播放及暂停时切换；长歌名、长歌手、字段缺失；不同卡片宽度和 3/5 行；检查右上信息不与源图标/封面/歌词重叠，歌词不压进度/控制区。OEM 自带词路径及三方选源/搜词逻辑维持既有行为。

## 局部验证与失败历史

- 原入口：scripts/local_feature_build.py run，仅本批手动冻结的两源 javac recipe，未调用 prepare-java 全源入口。固定已接收 261217-joint/java-r2/classes 与 java/deps，Android 36.1/36 两原 android.jar，JDK 17.0.18.8、--release 8、UTF-8、空 sourcepath、-proc:none、-implicit:none。
- 首轮 freeze 准备 0。runner 在 pre-javac pin 比较拒绝，runner/PowerShell 均 1；原因是本批新存的 provider freeze/result 摘要小写，而原入口 sha 返回大写并直接比较。不是 provider 字节漂移，probe/javac 未启动、未取得锁；无 result.json。旧 freeze/raw/run.shell 原件保留。
- 一次定点修正：先实际核原 134 pins，确认只存在摘要字母大小写问题，新建 java-r2，规范为原大写格式。原 compiler/工具与两份产品补丁均未为此改动，未重下载/capture。
- java-r2 的原生 argv probe=0，javac=0，driver=0，PowerShell=0；18 个本批 class 输出，仅局部 staging。原 javac stderr 有两条 scaledDensity deprecation 警告，适用于 Android 11 的当前用法保留，不算编译错误；原始日志保留原编码。
- 首轮误读尚不存在的 javac stderr 产生只读 PowerShell 1，随后直接读取真实 runner stderr 完成定位；未伪造 child 结果。此前可选 ZIP 分析 JS 封装错误发生在工具前，无业务 child；已收敛为一次成功的最小内存观察，不重复下载或扩充分析框架。

主要回执：[r2 result](../../.work/build/s/261217-music-ui/java-r2/result.json)、[r2 freeze](../../.work/build/s/261217-music-ui/java-r2/freeze.json)、[最终状态](../../.work/build/s/261217-music-ui/final-status.json)。原首轮及所有原始 stderr/stdout 都在同批目录。

## 交接与限制

本批两源及证据/小记录写窗交还主线 46e40ce0；实际最终摘要、锁与本批相关进程见 final-status.json。没有 D8、目标 smali 安装、整包、AEP、签名、设备、联网搜词或外部发布。本次编译证明语法与固定 API 可用，实际主题切换和布局像素效果仍待下一测试包上车。

后继仅需将本增量纳入主线下一次冻结与必要生成/装配，不复产已完成的三包。保留本批前后像、差异、两轮 freeze/raw/回执和有效 18 class，提供者只保护 freeze 精确引用叶，不扩大冻结整个历史目录；后续集成接收后按现行治理交回可再生输出。
