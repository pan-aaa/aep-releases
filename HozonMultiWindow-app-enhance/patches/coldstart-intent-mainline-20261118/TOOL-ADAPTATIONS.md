# 相对 C01 工具的最小合同适配

本目录是未执行的工具草案，C02 最终 seal 尚未固定。所有运行入口首先读取 CONTRACT.json；草案文件 CONTRACT-DRAFT.json 不会被加载。frozen、完整五文件摘要、四前像、C01 收据摘要和精确符号范围均须明确固定；数量按已读旧发行合同的14733/48/209/250/14/3/11314/6270固定。

- apply_candidate：原 C01 apply 不再运行。旧14733库存只容许SourceDirectory已应用C01的单项差异；保留旧APPLICATION及旧2dmdukg6，把C02四覆盖和一新增作为本轮独立APPLICATION sources五项记录。两轴必须分别接受全部五文件及本目录七工具/合同输入。先验证所有前像再写入，前像保存在本目录before的生产相对路径下。
- generate：沿C01同一生产生成器、相同参数/一次执行收据，仅APPLICATION门改为已审C02覆盖C01。没有完整包构建。
- inspect：保留C01的全部209类 canonical 比较、48源码、生成器/配置不变及strict literal normalizer；将“所有字段/方法集合相等、仅members/membership执行变化”替为精确字段block、方法增删、共有方法执行差异合同。SourceDirectory、SourceRuntime、FollowDiagnostics三个类也不能整体放行。所有其他类比较结果必须为空变更。最终允许符号以受审冻结合同为准，不接受当前r1摘要。raw字节变化但canonical相同仍完整列入DELTA与库存更新。
- validate：沿C01同一实际宿主/SDK/API28入口，仍只替换旧generation报告路径和SHA，模板SHA与assert数量固定；新增唯一validation-candidate目录约束以避免review收据指向重试目录歧义。
- finalize：只更新原250个累计路径中的新生成摘要及featureGeneration。新exporter不属于decoded累计250路径，但必须在完整生产库存中新增，完整库存恰为14734；无删除。生成两轴收据必须覆盖报告、DELTA、validation REPORT/ABI/ACTUAL-HOST-INPUTS/READBACK-MISMATCHES，root汇总后才写metadata。11314宿主、6270SDK、209类、五命令、strict readback、14历史保护、三dirty及所有旧C01收据在收尾仍有检查。

待最终OEM补正后逐项审定的符号预览见CONTRACT-DRAFT.json。其中已有的SourceDirectory members/membership变化来源于C01；merge/restoredId、persist签名变化和声明/身份/诊断帮助方法来源于C02；FollowDiagnostics的八字段、intent方法及clinit变化来自有界music_intent诊断；SourceRuntime五个现有方法变化来自持久意图与被动投影分离。若OEM补正改变此清单，须更新最终合同和说明并经过两轴，不能让inspect自行学习生成差异。

此草案未跑任何新工具、生成器、验证器、单测或合成事件。源码/脚本语法和真实生成仍待最终合同固定后的root执行与独审，不能据此宣称集成通过。
