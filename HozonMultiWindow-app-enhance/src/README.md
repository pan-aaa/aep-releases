# 当前维护源码

作者 Java 仅维护这一套源码，按功能分目录，保留原 Java package、类名和源码字节。

| 目录 | 本次 Java 数量 | 用途 |
| --- | ---: | --- |
| common/java | 2 | 公共日志实现 RoadTestLog、SrLogStore |
| music/java | 45 | 音乐卡片、歌词、媒体源及诊断 |
| sr/java | 4 | SR 相关增强辅助、图标及诊断 |
| collection/java | 5 | 导航与车辆属性采集 |

目录归属不是可售套餐边界，也不是授权控制。原宿主方法、布局、资源和生成 smali 仍在 `target/decoded`；不能通过删一个 Java 目录来裁功能。SR 色带等部分行为仍在宿主中，不能用这里的 Java 数量衡量功能完整性。

生成器仍用 `scripts/regenerate_features.py` 和 `scripts/regenerate_logging.py`，完整发行入口仍为 `scripts/build_release.py`，最终验包仍为 `scripts/verify_release.py`。路径由 `metadata/source-layout.json` 与只读解析器 `scripts/source_layout.py` 统一读取；不保留第二份 `target/java` 源码或链接别名。

运行只读路径核对：在工程根目录执行固定 Python 的 `-B scripts/source_layout.py --check`。这不编译、不安装、不构建。

本次整理不重新生成或出包。当前 release-plan 已失效为 reviewed=false；重新生成、冻结并审查后才能发行。详情见 [源码整理说明](../docs/source-layout.md)。
