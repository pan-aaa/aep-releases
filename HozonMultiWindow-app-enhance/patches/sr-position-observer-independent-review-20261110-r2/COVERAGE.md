# 顺序双轴覆盖与缺失能力

| 范围 | 本次验证 | 结论与限制 |
|---|---|---|
| Standards | 9候选文件、5宿主、writer/exporter/reader与原seal精确比对 | 无新发现；唯一Java赋值块变化 |
| Spec：stage1/2/3 | 当前宿主读取，sample stage门控，编译后signed widening | 页码/override真实-1保留；moving来自boolean |
| Spec：无scroller | 原helper内部finished=-1，sample只写0/1 | 未取得finished槽保持MIN |
| Spec：stage4/5/6/7 | 未读取Card值的入口与sample跳过块 | 槽3..6保持MIN，原导出器转null |
| Spec：terminal | 原finish填新行，不读/复制Card槽 | 槽3..6保持MIN |
| Throwable / 时钟 | 全部入口和terminal未变、sample先fill再成功前缀 | 没有运行故障注入；end缺失标partial |
| 原机制 | 原550独审seal、候选449seal及8不变文件/不变方法精确对账 | 单槽/weak/listener/预算等静态范围可复用，无运行证明 |
| 实际编译证据 | r2本轮12命令，source/tool摘要，3 DEX校验 | 作者已执行，独审未重复不变完整编译 |
| 严格读回 | 独审实际RuntimeDex13类和18类，两组逐字节对账 | reader不放宽；不等于ART运行验证 |
| SDK/OEM | 调用集合、实际jar/tool摘要、真实javap和原独审ABI | 53 SDK+5 OEM；无新增平台调用 |
| 导出/IO | 不变字节+原独立9 CLI+r2作者9真实CLI记录 | 旧日志0观察；0新格式正样本 |
| 根因能力 | 文档和实现边界未扩大 | offset/holder/RT/完整父链/animationMatrix/Surface代次/像素仍缺失 |

Standards、Spec依次在本会话完成，无代理、新聊天或其他工作接管。原failed审查不覆盖；本次只关闭SRPOS-SPEC-001，不改变SR恢复状态。
