# V2.0.9 唯一出包交接

唯一工程 `E:/muwindown/HozonMultiWindow-app-enhance`，出包归属仍为原经验歌词试用包会话 `01a1b52c-b023-7ea1-a393-445e36c96569`。协调派发后执行，不另建工程或并行发行。

本次修复只有SmallLyricView的Overlay可见性分支和LyricDiagnostics的view_draw固定计数；原生网易搜词/时间轴和QQ原车AIDL仍走既有链路。产品V1.3.1、增强V2.0.9、VIN模式。独立可见性短审通过；生产62类重生成通过，1540基线上仅6生产文件变化。最终包与实车可见性尚未验。

所有命令从唯一工程目录执行，固定Python。先检查本目录FREEZE和输入集，再执行唯一完整入口，最后再查同一FREEZE：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/lyrics-visible-baseline-20261108/freeze_inputs.py' --check
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/build_release.py'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/lyrics-visible-baseline-20261108/freeze_inputs.py' --check
```

必须跟踪唯一入口到真实终态，保留新audit路径及entry-result、final-verification、APK/AEP路径和摘要。不要重复启动。旧1540四成品和原失败exit1、同成品续验exit0均保留；本次应使用全新build ID及发行时间。历史门禁仍以既有1857原输入对账，本次相对1540的6文件增量另由production-verification和THAW固定，未放宽门禁。

没有设备安装或播放授权包含在此交接中。成功仅表示离线检查通过；卡内view_draw/真实画面、持续供词、大小卡、暂停和切源须另由已授权验收线取证。第三方metadata-only、＋管理、严格上游和盲区告警不计入此次已修复。

新增媒体离线诊断由另一候选线处理，未接入本次最小绘制修复；如果调度要求合入，须明确解冻后重新固定输入，不能在构建期间写生产。
