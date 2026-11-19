# 冷启动成员集成工具：规范轴审查

2026-11-18。**accepted=true，P1=0、P2=0、P3=0，无发现。** 本接收只覆盖 `coldstart-member-mainline-20261118/PLAN.md` 所绑定的 r2 `SourceDirectory.members/membership` 修补；组合其他候选须另复审。未运行本目录任何工具，未执行 Git、生产写入、生成器、编译、单测、合成事件、设备或网络。

逐行读取八项计划/工具/适配记录，并核实四份旧模板：generate 与 validate 逐字节沿用；inspect 的三处和 finalize 的四处替换各出现一次，当前文本恰好等于 `TOOL-ADAPTATIONS.json` 声明的适配结果，模板摘要全匹配。

`apply_candidate.py:38-73` 在应用前要求固定 HEAD、空暂存区、两轴候选及工具零发现并重验所有 inputPins、14733 项旧生产摘要、准确 Java 前像、旧生成输入/输出、reviewed=false 和三项无关 dirty；仅复制一个 Java 后像。该 worker 没有执行这些检查，14733 是工具明确检查的条目数，非本审查已运行其完整验收的宣称。

`generate.py:10-28` 保留已有调用方式与一次执行收据，实际调用唯一生产生成器；`inspect_generated.py:35-78` 将范围限制为 48 源、209 类，类/字段/方法集合保持，只允许 SourceDirectory 的两个指定方法执行变化。严格 canonical 仍保留指令、寄存器、常量及异常表，保留既有调试、标签、字段排序和合法 const 字面量规范化。

已读固定摘要 `b122ca2c...` 的原实际宿主验证模板、API28 CandidateAssembler、生产 normalizer 与 release_contract：验证器仍读取真实 target/SDK，五命令执行有退出码，完整 ABI/继承成员检查和严格 DEX 回读；替换仅新报告路径和摘要。`finalize_production.py:30-105` 仍绑定真实生成与回读、两轴生成接收、旧 plan 原字节，只更新既有累计摘要和生成绑定；前置总接收状态新增于写 plan 前。完整路径集合、历史宿主和三处 dirty 在最终阶段重验；发行身份保持，reviewed 继续为 false。

静态工具接收不表示生成、构建或运行验收通过。准确输入 SHA/大小及本轮静态核对记录见 `TOOLS-REVIEW.json`；运行产生的 209 类与真实宿主/SDK结果仍须两轴单独接收。
