# V219 实际生产独立审查

日期：2026-11-11（Asia/Shanghai）。结论：实际生产的 Standards、Spec、Tools 三轴通过，开放问题均为 0；可交主线接续批准、冻结与完整打包。本结论不表示最终 APK/AEP 或实车验收通过。

本次审查的是主线实际运行 r3 后的生产输入和产物。独审没有重新生成或汇编，没有调用候选工具、批准、冻结、构建、设备、Git 或测试入口。实际执行的独审命令、退出码、输出摘要保存在 commands/independent-production-audit/；退出码为 0。主线先前的 9 条中央生成命令及 2 条组合汇编命令均有真实既存日志，其绑定另存 COMMAND-EVIDENCE.json。

## 固定对象与通过依据

| 对象 | 固定 SHA256 |
| --- | --- |
| r3 工具候选清单 | 719d0431c268c32579210371339fd9fc1adc0f98c2cf871000fbdea498f988ab |
| 已接受的 r3 工具独审清单 | 4e6107736f7a4f7174640ad0f243e0103cd78bec93d4966f690b0e43d03e4256 |
| 本次 production-verification.json（P） | a7a64c849405a6e6fa17deb2285121e53d70260e1f628f96f9705a02f3bb3c3a |
| 实际完整生成报告（G） | 302346f23f14120b2e263f4387b3686d994ae2d105024814e9fca942f0d84510 |
| 实际组合报告（C） | 16d2ec7b9bf8a589cb2ac47d03a0222404e1dcf97691bd9c9627f7aa0d2ff484 |
| execution/verification.json 指针 | a62fce7cd60a6da305e0391fed5b9a413e44216bb5a647aeb869aa2155f21c25 |
| 实际中央生成 classes.dex | c0f8e12a66daebc7f0b370acda83b845064d6b3564c61f256b0278be79b62e26 |
| 实际组合 combined.dex | 52444010256c42fead10d25a58ba2810172d51e6656e7a91e997430291b82a11 |

CORE-ARTIFACTS.json 保存由真实 P/G/C 动态计算的完整 8 项必需核心集合，包括 RECEPTION；最终 REVIEW 的 artifacts 覆盖每一项原摘要，不以重新算出的其他字节替换它。r1/r2 失败审查和旧封存均未改写，r3 的既有修复按接受清单核对。

## Standards：0 个开放问题

对实际生产重新做完整库存并逐项比较 P.inputs、V218 冻结库存和实际变化清单：基线 14,634 项，现有 14,645 项，新增 11 项、变化合计 22 项，无删除，14,623 项保持原摘要。22 项恰为 8 个直接合入目标、12 个发生变化或新增的中央生成类、2 个元数据文件；没有额外变更。

4 个实际宿主逐方法重建并核对：9 个原方法变化、12 个新增助手、114 个未选方法保持字节；方法外骨架一致。独立重算全部 180 条累计历史 allowlist、方法差异和 beforeFile；历史 previousRecord 仍固定为 November 6 的真实发行记录，旧 beforeFile 没有刷新，新历史快照等于真实基线。release-plan 只发生本轮约定的修订、生成引用和 allowlist 变化；aep 只发生准确的诊断说明变化。批准前 reviewed=false。

## Spec：0 个开放问题

逐项验证 8 个实际合入目标等于已审准备字节；10 份来源封存、候选、独审以及所引用的配置、依赖和支持材料均核对原摘要。实际 36 Java / 144 生成类的来源、生成副本、编译类、描述符和已安装生产字节完全等于已审预期。21 类诊断变化族保持 9 不变、4 更新、8 新增的边界。

跨全部 smali 根读取实际 .class，扫描 11,249 个声明，无重复描述符；144 个生成类位置一致，81 个受保护 OEM 宿主保持原字节，不被生成类覆盖。累计 ABI 宿主范围精确为 282 项，组合选择集精确为 295 类。

SR 本轮是有界路由关联和父链观察及配套离线诊断；已合入字节与这个范围一致。SR 无画面根因未证明、恢复未证明、真实新增正样本为 0。不能把日志字段、静态通过或诊断包称为救机成功。

## Tools：0 个开放问题

重新绑定实际 P/G/C、指针、RECEPTION、候选和完整生成/组合产物。核对所有真实命令退出为 0、实际 stdout/stderr、runner 指向、组合输入、静态 errors=[] 及 unresolvedInheritedMembers=[]。9 份实际外部工具二进制重新算摘要，没有安装或执行它们。

独审直接读取实际中央生成 DEX 与组合 DEX 的 header、SHA-1 signature、Adler32 checksum 和 class_defs：中央生成精确 144 类、组合精确 295 类，无重复定义；生成 DEX 不含 compile-only stub。组合待汇编副本逐项等于实际生产，最终二进制定义集合等于实际选择集合。本结论并非只接收 report.status。固定的 framework SurfaceView 证据边界保留，尚无 ART 验证。

独审保存 1,101 份来源/产物/日志快照及逐项摘要；AUDIT-RESULT.json、EXACT-PRODUCTION-DELTA.json、HOST-METHOD-REVIEW.json、SCANNED-SMALI-PINS.json、BINARY-DEX-REVIEW.json 给出机器证据。封存前再次只读核对实际库存、证据和外部工具；封存后另执行只读验封。

## 主线接续与限制

最终 REVIEW.json 的 inputs 精确保留批准前 P.inputs；artifacts 与 inputs 不重叠，包含完整 core 与自有不可变证据。主线接收真实最终独审后才接续 approve → freeze → --check → 完整打包及最终包验收；批准只应把 reviewed 改为 true，另存批准库存，不刷新本回执或 P.inputs。

当前未审最终签名 APK、AEP、最终 APK 全部 DEX、Android ART、安装启动、车机或 SR 恢复。完整发行仍须主线完成这些适用验收。

封存后只读验封命令（在工程根目录执行；接收方另外固定回执提供的清单摘要）：

~~~powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'patches/v219-production-independent-review-20261111/verify_review.py'
~~~

批准前可附加 --live-production 同时重核当时的实际生产；批准后使用默认验封，历史批准前库存不随批准更新。
