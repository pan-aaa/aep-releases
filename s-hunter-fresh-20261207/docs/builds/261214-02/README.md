# 猎装 EP41 歌词测试包 261214-02

本批构建 ID 为 `s-hunter-v1.0.0-test-261214-02`，使用套餐一的 `com.hozonauto.multiwindow.s-shootingbrake` 和 VIN 激活方式。测试版首次使用默认开启环境采集，手动设置优先。测试版和正式版分别记忆采集开关。文件名沿用套餐一的格式，请通过测试目录、时间和构建 ID 区分版本。

## 本次改动

- 第三方音乐卡片优先使用播放器自带的有效同步歌词。汽水音源增加专用查词路径，公共补查覆盖网易云、QQ 音乐、酷狗和 LRCLIB。蓝牙与原厂音源维持原有策略。
- 歌名带长附文时支持精简查询。候选继续核对艺人、版本和时长，部分同分歧义会跳过。查询等待元数据稳定，切歌后旧结果失效。遇到临时网络故障，允许仍在播放的同曲在 20 秒后补查一次。
- 搜词与取词分开记录，新增实际绘制回调的观察记录。使用在线服务时会传递匹配所需的曲目信息。未增加地图或 HUD 对接。

## 驻车复测

1. 确认桌面启动正常，旧的选源、进度和歌曲控制均可使用。先播放一首播放器自带同步词的曲目，再试汽水音乐《我们在命运的两端》十一不是一版。留意是否匹配到了其他歌手的同名版本。该曲尚无新包实车命中证据。
2. 快速切歌后确认不显示上一曲的歌词。试暂停、恢复、切回原车和重新选择汽水。小卡最多三行，大卡最多五行，检查歌词与控制区是否重叠。
3. 遇到缺词或错词时记下时间、播放器及曲目版本。驻车长按 SR 第二页的采集按钮导出诊断。测试结束可以手动关闭采集。

## 诊断定位

按 `SFeatureDiag` 的 `build`、`pid`、`session`、`operation` 和 `seq` 关联同一次请求。不同进程可能复用请求号。`geometry` 依次记录阶段、结果和细节。

| 阶段 | 含义 |
| --- | --- |
| 1 至 5 | 换曲、开始补查、命中、失败或无词、取消 |
| 6 至 8 | 等待元数据稳定、关联上次请求、安排延迟补查 |
| 10 至 12 | 进入查词、输入资格、缓存 |
| 30、31 | 词源开始及查询方式。词源编号 2 网易云、3 LRCLIB、4 汽水、5 QQ、6 酷狗。方式 1 原始、2 精简、3 可信汽水分享链接 |
| 32、33 | 搜索响应与候选。拒绝细节为类别乘 100 加数量，类别 1 至 6 分别为标题、版本、艺人、时长、评分和歧义 |
| 34、35 | 取词请求、响应及可用性。HTTP 200 也可能没有可用正文 |
| 39、19 | 每源结束和整个请求结束。阶段 39 的细节为词源编号乘 100 加原因 |
| 20 至 23 | 同步词、间奏、文字歌词、可见歌词控件的绘制回调。回调不能证明每一句在实车屏幕上正确同步 |

## 构建依据

原件 `input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.apk`，SHA-256 `b082f987a9004ec30de6f96af04e8b912612f507540b63fe3ea4d710da96a02e`。装配沿用 [261214-01 启动修复](../261214-01/README.md) 的输入，冻结文件 SHA-256 `0244a283cd76f0dea9a8f9627e3f4205dedba844e703d84be1fc208368ec6c1b`。车4缺词样本在工作区 `日志/猎装/261214-车4-HUD歌词/现场记录.md`。

本批在 `.work/build/s/261214-02`，`accepted.json` 与改前清单核对六个 Java 源文件的变化。复用已通过的 `javac`，99 个 class 摘要一致，两项既有 `Drawable.getOpacity()` 弃用警告。新增回调使 `MusicLyrics$2$1` 迁至 `MusicLyrics$3$1`，核对了旧文件和替代类摘要，保留原件并登记 `reviewed-removals.json`。沿 `task.py phase dex-prepare`、`task.py phase dex-run`、`task.py prepare` 运行。D8、适配器编译、反汇编及 30 个变化类汇编均退出 0，外层和驱动退出 0，无残留编译锁。`aep/staging-delta.json` 记录 30 个新增或变化类和一个退出的旧回调。

`task.py` SHA-256 `3deb21fd8c055de297b85f573c9413d3d85af2932190503413df98cb9c3364ad`，`aep/package-plan.json` SHA-256 `01bb7b223c0ff577872fc6e2a73bd3a28a70bb3efdfeaf0c8010350fd027d6e5`。脚本沿用既有编译器、`app-enhance` 原 `build_aep.py` 与本地签名身份。只核对本次变化的 smali，未运行单元测试。

## 成品与验收

北京时间 2026-12-14 21:09 启动，21:19:48 完成打包，21:25:18 完成签名 APK 中变化类的回读。测试成品目录为 `out/1.0.0/test-261214-02/`。保留 `release-261214-01` 正式包与独立 SR 专版。

| 文件 | 字节 | SHA-256 |
| --- | ---: | --- |
| `多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1214-2109.aep` | 191962648 | `56fc5ca5c8da54cb4c2868b1ac6a54fd5d4c7b8025083d80e126a1666492470c` |
| `s-hunter-v1.0.0-test-261214-02.apk` | 191956648 | `b13c8bcfa7a5740b4b8bfdb6597d577c00cc1e535d1be5d416fad576183f69b1` |
| `s-hunter-v1.0.0-test-261214-02.json` | 2310826 | `fe56403ad4c0158a39238cb558264260d7a5d2b84de130a6a1f3c55bdd233f6c` |
| `s-hunter-v1.0.0-test-261214-02.aep.json` | 1245 | `67eba62ef7072381f421b55056e95415c11da244b51a66e84f0ec2ce25b76d4d` |

- 预检时截断 Git 输出导致 `gitExit=-1`，完整读取状态退出 0。使用冻结 Python 在产品根执行一次 `-B .work/build/s/261214-02/task.py package-run`。`aep/build-freeze.json` SHA-256 为 `0551e24bc1e1f36b883ef49b87460c85fff45631197049dbd077ce0db81f9a26`。`aep-build.argv.json` 探针退出 0，46 项参数与冻结值逐项一致。`build_aep.py`、任务脚本、PowerShell 均退出 0。`aep-build.stdout.log` 记录六阶段完成，`aep-build.stderr.log` 为空，原始退出见 `aep-build.exit.json`。
- `aep/work/s-hunter-v1.0.0-test-261214-02-logs/apk-check.log` 的 APK 签名校验通过，证书 SHA-256 为 `3b4f7bfe23331f1d735db029bae52e95b98a8bedbf17940b87e074689748532c`。AEP 创建时验证载荷和 APK 签名，独立 `aep-check.log` 检查结构和签名。`envelopeVerified=false`，未在车机端解封或导入。
- 主线沿同一 Python 执行一次 `-B .work/build/s/261214-02/task.py final-readback`，探针、Java、任务脚本、PowerShell 均退出 0。签名 APK 与 AEP 整件 SHA-256 和发行记录一致。相对 `261214-01` 的 31 项输入差异与 `aep/staging-delta.json` 一致。30 个变化类逐项回读匹配，DEX 中无 `MusicLyrics$2$1` 旧描述符。`final-readback/receipt.json` SHA-256 为 `b5979aa1d116c2df8a5d728ded5859db85d10ebfa30c152e2cb3266bddef2dec`。`runtimeVerified=false`，本包尚待驻车验证曲目命中和显示效果，未发码或发布。
- 本批构建和回读均已结束，未见本批相关进程。`aep/work/aep-build.lock` 首字节可锁并已立即释放，保留锁文件。保留四件、冻结装配输入、改前差异、配方、各阶段日志和回执。`aep/work/tmp`、`final-readback/expected` 和 `final-readback/actual` 已无本批消费者，交原整理者按工作区规则复核。构建后 E 盘可用 9,742,970,880 字节，低于日常 12 GiB，未在本批执行清理。
