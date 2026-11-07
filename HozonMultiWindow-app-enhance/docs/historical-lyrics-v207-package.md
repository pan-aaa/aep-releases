# 原经验歌词试用 V2.0.7 交付索引

2026-11-07。按用户另行授权，在 `E:/muwindown-builds/native-lyrics-historical-20261107` 独立副本生成，build-id 为 `multiwindow-05.33.33-20261107-165913849`。本包接入原车网易/QQ歌词及大小卡候选布局，保留 V2.0.6 采集功能。**匿名旧歌词和旧进度仍可能串词，未实车验收。** 严格版的带身份适配继续单独推进。

## 成品

| 文件 | 字节 | SHA-256 |
| --- | ---: | --- |
| [AEP](<E:/muwindown-builds/native-lyrics-historical-20261107/out/多窗口桌面-原经验歌词试用-V2.0.7-哪吒 L（EP32）-V1.3.1-2026-1107-1659.aep>) | 207111944 | `8756d5096fde656476e9dcb41d6d7272deb8fefa7c3843ab2b3ebb27390026ec` |
| [签名 APK](<E:/muwindown-builds/native-lyrics-historical-20261107/out/multiwindow-05.33.33-20261107-165913849.apk>) | 207104006 | `55029b943dfa4938ac5ea701f2b29a5d10d71116b74055c0f148df09097a8dab` |

同目录的 `.release-notes.md`、`.acceptance.md`、`.trial-release.json`、`.SHA256SUMS.txt` 与本 build 对应。主线本次重新计算两成品摘要并读取 `.work/release-20261107T165857747/entry-result.json`：17:11:35 完整入口、构建与最终核验均 exit 0，runtimeVerified=false。没有重复构建或将摘要复核称为独立全包终审。

该线的[验收清单](<E:/muwindown-builds/native-lyrics-historical-20261107/out/multiwindow-05.33.33-20261107-165913849.acceptance.md>)记录最终 DEX 对比：相对冻结1327包，新增16歌词类、四宿主十四方法变化；其他11111个既有类及非DEX/非签名载荷保持。完整离线证据由独立副本保存，真实导入、歌词显示、切歌/切源、停止/恢复和长期运行仍未验证。

主线生产、版本及1327采集包没有被本次构建覆盖。`regenerate_features`、`release_contract` 的两份工具差异已随包交付，主线尚未回收应用。后续严格版使用不冲突修订，不能把本经验包标为严格防串词通过。

仅需采集时仍可使用已冻结的 [V2.0.6采集包](collection-v206-package.md)。本索引不表示已安装或已开始收集数据。
