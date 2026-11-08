# V2.0.10 主线接收与双轴复核

基点 `fef4692`，当前 main 的本次工作区增量。依用户既有不新建代理/聊天的调度要求，主线串行完成 code-review 的规范轴和规格轴，不称独立双代理终审。规格来源为 enhancement-roadmap/spec.md、SOURCE-PICKER-REQUIREMENTS.md、MEDIA-OFFLINE-DIAGNOSTICS-20261108.md 和 THIRD-PARTY-NEXT-SCOPE-20261108.md，以及最新“目前已实现全部功能合一包”的用户授权。旧plus-only阶段的检查与审批保留pre-third-party，不能用旧审批发完整包。

## 规范轴

- 原交付2261文件摘要通过；仅按共同before合并 SourceAvailability、SourceRuntime。原宿主仅两个类四个完整方法，方法外不变；Java权威源重新生成，未复制旧候选DEX。
- 日志首轮生成语义对比仅 RoadTestLog.ssLog 成功创建卷的计数与新 ssDiagnosticCounters；StateObservation仅行号变化，F1与两个标记类保持。第二轮五类同字节复验全部命令0。F10仍2×10MB；后台单worker、128队列，不在draw/UI调用文件写入。
- 修复候选删除 externalSelected 早返回的差异；匿名OEM准入表达式、5秒真实样本、请求取消、V2.0.9 drawableNow及主卡边界保持。原厂SO、身份、签名、VIN模式不变。
- 三方最终DELIVERY的9改2新Java逐一核生产before、候选、diff与全部编译输入；原始closure只作验证，没有覆盖主线依赖。新增ExternalLyrics七类、SourceCapabilities两类、BrowserSession一个回调类，完整生成88类；未增加宿主/布局/Manifest/权限改动。
- 当前组合95类626方法、4319 invoke、290 boolean字段、1672 wide操作数检查为0错误、0未解析继承成员；隔离汇编退出0。原九采集/图标类摘要不变。新编译report n8whspmm和组合report mbpplu2l绑定实际生产。
- 导出器遗漏三方新增stage/reason会拒收新日志，已同步修正；生产Java与导出脚本31 stage/26 reason逐项同序一致，旧编号不变。Python仅作语法与静态字段对账，没有新增或运行单测。

规范轴：当前指定变更无未解决发行阻塞。数字stage/reason的可读性和生成收据的历史复杂度属于维护改善项，本阶段不重构、不弱化检查。

## 规格轴

- 展开栏末尾＋、已装音源发现、已加入/未加入、增删与保存、原厂切换入口及当前项移除回退已接实际宿主。发现不自动加入；只有加入操作不发送播放指令。窗口随detach/主题变化释放。
- 弹窗分别呈现启动、当前媒体连接、会话公开ACTION和经验歌词状态；真实绘制入口回执后才标卡内显示。ACTION不是控制回执，view_draw不是像素验收，失败回退仍有媒体信息和原因。
- Browser优先，失败后仅在已有MEDIA_CONTENT_CONTROL授权下选中包唯一系统token；安装/UID/签名继续核对，没有改权限或冒充身份。缺授权、多token和未建会话保留明确等待/失败。汽水现场拒连根因未知，不能把条件备选实现说成已修。
- ExternalLyrics捕获selection、connection、实际token、不可变metadata及本地Track/Request；结果交付再次读取会话，切歌/回播/切源/重连/seek命令/detach取消旧请求。进度计算用PlaybackState原始更新时间与speed，未拿getter/网络完成时间冒充原始观测。双读元数据不构成源端原子身份合同；经验同名录音匹配局限保留，不消费匿名LYRIC/LYRICS正文。
- 外部绘制使用现有卡内LyricHost/SmallLyricView，不新建系统浮窗；外部大卡不恢复旧OEM圆盘，原生布局保持。
- 复核修正动态源空服务的发现早返回：可从同一应用公开服务发现补齐空能力，保留已钉住签名。没有猜服务或允许跨应用会话。
- 音乐诊断记录发生wall/mono、进程、源、selection、connection、flow、request以及队列/I/O/轮转计数。主线补充host失败及provider开始/资格的track关联；不同重连导出分组不再混合。动态源从已注册PackageManager目录取得包名，最多额外64个稳定键，超限显式记录；不记录词、曲名、歌手、VIN或凭据。
- 新增兼容连接、元数据/时钟准入、匹配/歧义/网络/取消的固定诊断。诊断仍是有限观测：服务端拒绝具体理由、细分网络故障、部分发现动作、真正持久写入/轮转/存储异常及新增弹窗实车交互仍未验。

规格轴：按最新“目前已实现全部功能”的合包范围无未解决发行阻塞；已包含三方条件连接和经验歌词。严格上游合同、官方接入新调研、各软件实际运行和全地图目标仍开放。网易首次延迟保留缺证，后续复现再查。

## 证据

- `preflight.json`：475诊断、1095 picker、691父交付文件通过；共同before一致。
- `logger-installation.json`：日志语义范围。
- `verification.json`：实际生产组合ABI与汇编收据。
- `EXTENSION.json`、`third-party-delivery/`：精确11Java接收与三方编译证据；原主线诊断和＋增量全部保留。
- `production-verification.json`：相对1718的完整精确输入变化及既有输入保持；无删除。
- `git diff --check`（生产target、scripts及metadata）退出0。未运行单元测试、ART、ADB或新整包；最终签名APK/AEP与实车仍由后续阶段验收。
