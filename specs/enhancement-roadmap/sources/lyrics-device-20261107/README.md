# 四播放器与原车媒体服务取证

这些文件来自用户授权的只读车机调查。包身份、APK/DEX 摘要、签名、公用接口与二十一份方法原字节片段见 [证据索引](../../evidence/lyrics-device-interfaces.json)，解释见 [研究报告](../../research/12-lyrics-device-interfaces.md)。

APK、完整反汇编、包信息原始输出保留在工程 `.work/lyrics-device-20261107T141239/`，未入库。这里的 smali 是该次反汇编中的完整方法片段，未改写方法内容；不是生产补丁，也不是经过执行的算法测试。方法所属原文件摘要及行号在索引中记录。

检查器只解析 DEX，不执行应用代码。Java 使用工程 apktool 2.12.1 已捆绑的公开 API。三个 Python 文件和 Java 文件保存调查时快照；`archive_evidence.py` 按原 `.work` 位置设计，只能写一个全新证据目录，不应在本归档目录直接重复执行。

包拉取与本地验签通过，远端 SHA 复核因后续断连未完成。媒体会话/宿主权限的控制台观察单独标记，未伪造缺失的原始 dump。没有私有缓存、账号、凭据或歌词正文样本。

后续补充 `fenghuolun-service-delivery.smali` 和同名 JSON：核对实际方法体后，确认名为 sendBroadcast 的辅助方法使用显式服务投递。该片段与第三方调查摘录原字节一致，单独保存来源与摘要，不改写原二十一方法索引。
