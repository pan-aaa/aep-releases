# SR 位置观察 r2 独立审查

**结论：Standards / Spec / Tools 在本轮明确范围内通过，SRPOS-SPEC-001 已在源码及实际编码层面关闭。** r2 可交主会话作为观察诊断能力接收。此结论不是生产应用批准、ART/权限/开销验收，也不能表示 SR 已恢复。

固定 r2 清单为 `89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42`，240 payload / 3,034,515 B。已独立验封原候选449文件及原独审550文件，原失败 finding `f9d349bc749ec47769b69099efbd7eda8572fc856f055a813d782f3c2cb9f1b0` 保持不变。本目录是新独审，未改原失败材料。

## P2 闭环

实际 Java 仅 sample 一个赋值块变化：stage1..3 才写 Card 的 current_page / override_page / moving，直接 int→long 保留原始有符号页值，包括合法 -1；finished 只有实际布尔0/1才写入。宿主无 scroller 的内部 -1 不写入槽6。stage4..7 没有读取这些字段，初始化后的槽3..6保持 Long.MIN_VALUE，既有导出器将其转为 null。

全部入口逐项核对。Card helper 的 UI guard 在字段读取前，currentPage / overridePage / isMoving / isFinished 均来自本次原宿主读取；宿主读取抛 Throwable 会在进入 sample 前退出。stage3 仍仅在已武装窗口捕获一次。show、尺寸动画结束和两次 preDraw 的内部 -1 参数不再变成读数。terminal 沿原独立路径先填缺失行，不复制 Card 槽。

sample 先清空固定行，再写 capture_start / stage 和有效操作数，然后顺序读 View；后续 getter 失败时保留成功前缀、capture_end 缺失，failActive / terminal 不补历史值。时钟写入及既有 parser 时序约束未改，complete 仍只表示读取顺序正常到达末尾。r2 未把任意 -1 全局转成 null，未改变参数宽度、schema header、stride 或序列化类型。

实际 sample smali 已完整阅读。24寄存器帧使用 from16 获取参数；填 MIN 后按stage边界跳过未读Card块，page/override/moving按signed int-to-long写入，finished仅通过0或1分支写入。寄存器重新分配后，其余几何、缓存、父链和末尾时钟读取仍与 Java 对应。新代码不引入平台调用或外部副作用。

## Standards 与工具证据

- 9个候选文件的集合相同，只有观察Java变化，另外8个逐字节一致。5宿主、7原方法、8 guard helper、writer、exporter和IO均不变。原审查的单槽、队列/预算、UI/Throwable、weak listener清理等机制通过固定字节对账复用，不重新声称运行验证。
- 13个生成类中3个文本文件变化；其中Data/Window仅行号变化。忽略行号后仅sample方法体变化，成员集合保持。独立202项检查通过；原方法范围86方法/649 invokes，全部18类164方法/1237 invokes，静态错误及未解析成员均0。
- 固定作者 finalize.py audit 在原候选路径实际退出0：原174 + r2 542项。该脚本按自身目录找原候选，因此本审查保持原脚本、位置与只读模式，未修改路径或放宽规则。
- 已核r2本轮12条实际编译/D8/组合汇编/读回命令均退出0，BUILD-SOURCES与当前候选一致、工具摘要与原审查固定工具一致。3个DEX文件长度、类数、SHA1/Adler32通过。独审使用既有已编译的严格reader，实际独立读回13生成类及18组合类，与r2封存输出逐字节一致；没有重新编译/汇编。
- Android调用集合58个与原候选完全一致，其中SDK53和真实OEM ABI5沿原独立审查复用；实际SDK及工具摘要再核一致。新javap stdout/stderr与原候选逐字节相同，保留SDK不含CarPropertyValue的stderr，不用stub代替运行支持。
- 导出器及IO逐字节不变，原独审9次真实旧日志/参数CLI可复用；同时逐条检查r2作者9次实际命令及输出，退出均符合预期。既有6008字节真实旧日志新旧工具均完整扫描、0观察、来源摘要保持。旧sr_display 8192字节限制和新position 36864字节物理行限制保持。未重跑不变CLI，也未制造正样本。

两次 reviewer 静态脚本尝试失败均完整保留：首次标签匹配未归一实际CR换行；第二次匹配到分支引用而非独立标签定义。分别保存当时脚本、部分来源结果、真实命令和stderr；改为按完整标签定义定位后同项通过。这是审查工具匹配问题，不是候选失败。最终有7条独审命令记录，其中2条早期失败、5条后续/独立命令符合预期；封存动作另行记录。

## 保留边界

**0真实sr_position正样本，0目标代码运行。** 本次没有单测、设备、网络、Git、生产/metadata写入或完整出包，没有OEM回调取证。缺offset累计、holder callback、RT事件/frame/事务、完整父链、RenderNode animationMatrix、Surface/native layer代次和最终像素的限制均保留，预算也仍可能先被正常事件耗尽。

P2的关闭仅针对缺失值语义。候选不能独立定位RT根因，不能把缓存值当最终事务，不能证明实际隐藏API可读、线程开销、清理或显示恢复。主线报告的V217生产前像只读预检已通过；本审查未将它当作候选批准或装车验收。未来应用仍由主会话复核当时前像、按方法diff和完整Java家族处理，隔离DEX不可直接覆盖应用完整DEX。
