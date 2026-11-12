# music_identity exporter r2 增量合同

仅修复53de预审确认的 E1/E2，旧2322封存 `0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a` 不变。Java、生成物、identity语义不改。新 f10_contract.py 供后续 music_route 按相同合同复用，不改生产脚本。

输入只接受明确文件，不枚举目录。最多检查32个路径参数、每个4096字符，最多打开16个唯一普通文件；即使调用方传迭代器，也最多消费33个参数（1个仅用于发现超额）。重复、无效路径同样消耗参数预算。seen最多16，错误详情最多32。

实际读取全局最多40,000,000字节、200,000物理行；binary readline 每次最多4097字节，合法单行最多4096字节。过长物理行按同一字节总预算分块排空，不作多个事件解析；不完整末行拒绝。达到全局上限立即停读并标 input_partial；哈希明确只覆盖已读字节，不冒称整文件摘要。

输出 rows最多4096，rejected详情最多256，inputs最多16，input_issues最多32；其它映射均固定大小。每个可变记录按实际compact ASCII JSON字节计费，总输出预算4,000,000字节，并预留65,536字节给固定结构。最终序列化再次检查硬上限，意外超额只输出带显式损失标记的有界摘要。遗漏计数不保存原文。CLI有拒绝、输入异常、超预算或截断时exit2；正常完整且无此schema行可exit0。

E2：完整匹配真实 RoadTestLog `yyyy-MM-dd HH:mm:ss.SSS | music_identity | 数字字段`，可带已知 adb grep 采集前缀（/storage/emulated/<user>/ 或 /sdcard 下受管mutwindown文件）；禁止任意前缀搜索。日期需真实可解析，必须有换行，数字必须canonical十进制且64位有界。仅允许单个末尾恢复摘要：` [ssLog_recovered failures=<signed long> lock_contentions=<signed long> last=<固定writer阶段>]`。阶段白名单来自RoadTestLog真实写入阶段，含兼容none值；不允许任意last、额外字段、重复恢复摘要、未知尾缀、歌词store摘要或[truncated]。恢复信息单独导出f10_recovery，不混入业务字段。

验证只读已有真实日志，禁止构造候选事件或单元测试。V221未部署music_identity，新schema正样本不可获得；应明确报告为未运行验证。共享envelope可以对同一个真实F10 music_follow行验证，不替换tag或改写原行；如现有证据没有真实F10恢复后缀，E2保持源码合同验证，不能宣称恢复正样本实测通过。
