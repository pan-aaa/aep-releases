# APK 增强工作记录

## 当前任务

2026-12-07 Asia/Shanghai：猎装适配从原 APK 重新建立。旧猎装功能、源码、候选、生成物、日志和凭据不作为本轮输入；保留两份 L 工程经验文档作参考。旧资料原位封存，未删除、未移动。

## 工具清单

| 工具 | 命令或路径 | 版本/探测结果 | 用途 | 状态 |
| --- | --- | --- | --- | --- |
| Python | C:/Users/W/scoop/shims/python3.exe | Python 3.11.9 | 后续工具 | 可用未使用 |
| Java/Javac | C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin | 17.0.18 | 后续 DEX/构建 | 可用未使用 |
| Android build-tools | C:\Users\W\AppData\Local\Android\Sdk\build-tools\36.1.0 | 36.1.0 | badging、签名核验 | 已使用 |
| apktool 2.12.1 | E:/muwindown/s-hunter-fresh-20261207/.tools/apktool_2.12.1.jar | 2.12.1；独立 reference 解包 childExit=0 | 原 APK 一次性 reference 解包 | 已完成；见 reference/decode-freeze.json、reference/decode-exit.json 与 .work/reference-decode.*.raw.log |

## 当前基线

- 工作根：E:/muwindown/s-hunter-fresh-20261207
- 原 APK：input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.apk
- 原 APK SHA-256：b082f987a9004ec30de6f96af04e8b912612f507540b63fe3ea4d710da96a02e；191450509 bytes。
- 原 ZIP SHA-256：1dadb59ddad78d3d0a91914bfc1f115260a5b6f605937d54aef7d1fbed0060ef；191486311 bytes；单一成员与 APK SHA 相同。
- 包名/版本：com.hozonauto.multiwindow / 3.08.26.1810.f333e2a.P / 30826。
- min/target/compile SDK：28/30/30；ABI：arm64-v8a；原证书 SHA-256：3a125d88fdefe160d3a3486530e6959dea1f02c4d7f0e824080e030cf5448139。
- aapt badging：exit 0，原始输出 .work/original-badging.txt。
- apksigner verify：exit 0，原始输出 .work/original-signature.txt。

## 已完成

- 建立纯 ASCII 新工作根和空的 input/reference/target/metadata/out/.work/.local/aep/docs 目录。
- 复制并锁定原 APK/ZIP 与两份 L 经验文档；ZIP 单成员全量读取后与 APK SHA 相等。
- 记录允许输入、旧猎装排除清单及路径级索引；新根 AGENTS.md 载明后续 agent 的输入和操作边界。
- 使用单独冻结的 apktool 2.12.1 从本根原 APK 生成 reference/decoded，childExit=0；完整 argv、probe 和工具摘要见 reference/decode-freeze.json / reference/decode-exit.json。此为一次性只读原包基线。

## 首版未完成（2026-12-07历史快照，当前状态见下节）

target/decoded 递归复制及逐文件核验已完成；回执 evidence/target-copy-audit/summary-20261207T120708683Z.json 记录 reference/target 的 15406 个文件、347442581 bytes，路径、长度和 SHA-256 全匹配。功能规格、作者身份、签名配置、实现、编译/构建、AEP、ADB、安装和实车验证均未执行。未复制任何作者私钥、签名 keystore、enhancement ID 或旧猎装 metadata。当前旧资料仍在原路径，逻辑隔离，不声称已物理搬迁或清除。

## 2026-12-08 功能实施接续

用户后续明确授权实现 specs/l-feature-adaptation/spec.md。本会话为唯一产品写入，主线01a233ef-7539-72f3-abcc-913539563662/local监督；新根与排除边界继续有效。已实现SR双分支独立记忆、卡片命名/字幕与有界结构化logcat，以及真实音乐卡共同面板的管理入口、后台候选发现、成员集合增删、签名快照连续性、持久化回执/失败显式重试和租约拒旧。音乐选择/自动播放/标准控制/会话恢复/歌词与产品身份仍待各自决策，没有据本机签名快照授予控制权。

详细输入pin、精确改动/34类生成族、36故事与三接缝覆盖、失败/恢复、双轴审查、工程日志默认和未验边界见 docs/implementation-20261208.md。当前原构建入口 scripts/local_feature_build.py，OfflineDex.java为固定apktool API工具桥（不进产品DEX）。各阶段freeze/result/wrapper/probe/stdout/stderr均位于本根.work/implementation-20261208-*；无签名/身份/metadata输入。最终静态与unsigned结果以该实施记录末尾的实际回执为准。

没有新增/运行单元测试（APK专用SOP禁止），不宣称TDD或动态通过；没有签名、AEP、安装、ADB、播放、车辆测试、推送或发码工具接入。离线编译不证明设备窗口、权限、信号、出声或布局已验。

最终离线终态：r7 Java/D8/API生成完整34族均0；r7完整静态0，15406→15440，仅4OEM变化/34新增/0原件删除。r7-apk精确复用r2 staging，32差异叶/2旧任务类删除，无全树重复制；unsigned apktool/native/driver/PS均0。APK为.work/implementation-20261208-r7-apk/unsigned.apk，191466185 bytes，SHA256 4D5EFD8A4BD6ED16425FC8EC1F60D2348262CD65595AFF53CDD1503BB121CF77。

实际包读回10条native/probe均0：原11540类+34新类=11574，三原DEX集合保留且无跨DEX重复，精确宿主调用成立。后置工具先因Manifest源行号、再因AAPT同属性parsed/Raw双计数各失败1，原raw/freeze/result不改；只修已证工具假设，finalize2仅重后置断言driver/PS0，未重跑成功10命令或APK。Manifest仅忽略两侧各83处E节点源行号；两UI完整class属性唯一；同工具重提完整34份canonical smali逐文件SHA全等。最终小型证据与全部原raw索引在evidence/implementation-20261208；详见implementation记录末尾。

双轴最终复审无新阻断，规范硬性0（保留Data Clumps判断1），规格新增问题0。SR/music_source有真实诊断接线；playback/session_restore/lyrics仅schema预留，无原包回调采集。选择/标准控制/恢复待策略，歌词后置，产品身份和动态场景未授权/未验；不是全spec完成。仅本次精确维护路径提交到main，不推送；提交SHA以交件回执为准。没有运行构建子进程或持有compile/readback锁。
