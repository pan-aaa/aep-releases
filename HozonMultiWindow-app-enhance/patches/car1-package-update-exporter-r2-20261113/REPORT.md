# 合法更新候选 exporter r2 增量

53de预审确认的 E1/E2 已按源码问题修正，等待正式增量复审。原合法更新候选的核心仍在独审，本增量不表示原候选已获批准。

E1：移除整文件 read_bytes/decode/splitlines；f10_contract.py 采用有界 binary readline，限制32个路径、16文件、40MB实际读取、200000物理行、4096字节单行、4096导出行、256拒绝详情、32输入问题和4MB最终JSON。文件摘要明确标为 sha256_of_read_bytes，read_complete单独说明。超限立即停止或显式计遗漏，input_partial=true且CLI exit2。输出记账与最终序列化均有硬上限；无按未受限输入增长的集合。

E2：不再在任意文本里搜索tag/v并直接当payload。完整匹配真实F10 envelope、可识别的受管日志采集前缀、合法时间、精确数字payload和可选的单个已知writer恢复后缀。恢复计数检查canonical signed-long范围，last只允许固定writer阶段，恢复信息单独导出。未知/畸形后缀、重复字段、任意前缀、截断标记及无换行行仍拒绝；不任意剥尾。

依据已快照 inputs/RoadTestLog.java 的 ssLog 152–163、boundedLine274–294，及现有 export_lyric_health.py / offline_music_export.py / strict_owner_export.py 的有界读取与严格合同。精确差异为 EXPORTER-R2.patch，包含原导出器增量和新共享helper。交付两个Python文件必须同目录；Java无改动，无需重生成。

实际验证使用未改写的既有 `.work/car1-coldstart-2203-20261112/f10-music-follow.txt` 和同窗 events.log，SHA与字节数记于 validation/RESULT.json。CLI输出1129字节，exit0，identity0行/0拒绝/完整；共享envelope对483条真实原tag music_follow行全部通过。已有日志没有候选music_identity或F10恢复后缀正样本，未合成行、未替换tag、未运行单元测试、应用或设备。E2恢复正样本和极限预算运行压测均未做；源码边界与真实现有日志检查不等同这些验证。

原SEAL继续为 `0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a`，原exporter摘要与旧SEAL相符。原2322目录完全未修改。新输出schema为 music-identity-export-v2，原数字诊断schema仍music_identity v1；旧脚本命令入口不变，但现在需同目录 f10_contract.py，完整预算与兼容边界见 BUDGET-CONTRACT.md。

后续music_route将直接复用此helper的严格恢复后缀及所有输入/输出预算，避免复刻E1/E2。该任务保留，待本增量送审后继续。
