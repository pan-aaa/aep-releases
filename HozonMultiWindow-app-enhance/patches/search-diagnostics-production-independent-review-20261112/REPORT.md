# V222 最终生产集成与发行合同独审

日期：2026-11-12（Asia/Shanghai）。规范轴 0 项、规格轴新发现 0 项。**当前固定 V2.0.22 诊断集成具备由主线批准并建立新冻结的条件。** 本审查没有修改生产批准标志、创建发行冻结或构建成品。

固定主线对象为 patches/search-diagnostics-mainline-20261112：

| 外部固定文件 | SHA256 |
| --- | --- |
| MANIFEST.json | 83333c380359b6856cdb3ccf234cd3a73eab68215355e64e55d77f02d317413c |
| SEAL.json | 730d12a8f617cf42a78ea2155b3fbafc87de0ff5c9a7e1ce962c42fd159e9ad8 |
| PRODUCTION-SNAPSHOT.json | 6aa8275bbd40c28f40218cf61b3d320515c32be070d4839626a83923c82ff38a |

573 份主线载荷、657 份已审 r2 候选载荷和 95 份前轮独审载荷已重算；本轮实际运行主线 seal_integration.py --check，exit 0。独立枚举的 14679 项生产输入与固定快照相等，相对 V221 只有 16 项变化：5 份源、9 个生成 smali、2 份元数据，无删除。5 份源和全部 171 个生产生成类与已审 r2 同字节；严格 Owner 接缝候选未进入本轮。

累计 212 项发行白名单逐项核对，203 份原记录不变、7 份更新、2 份新增。六份历史宿主合同、81 个保留类、14 项受保护历史输入通过。验证器只作三项已声明的生成绑定替换。应用/增强 ID com.hozonauto.multiwindow、VIN 模式、产品 V1.3.1、Android 包版本 31025 / 3.10.25.1411.534eb14.P、兼容条件和身份材料连续，V221 四份最终产物仍保持大小及摘要。详见 STANDARDS.md、CONTRACTS.json、VERSION-IDENTITY.json、PRODUCTION-PINS.json。

本轮对 11276 个生产定义与 6270 个真实 SDK 定义重跑静态 ABI/参数检查，错误及未解析继承成员为 0；171 项保存汇编输入、DEX owner 和严格回读相等。统一生产生成报告 SHA256 为 aefe7cc43476b05f893a69fa9b3c0a8e278b8cd323505750b3c83da42b7bab76，保存 DEX SHA256 为 4fc52fcf388e02bd02e536f74784b4c62ccd4ab70513ad5d767cb594cb89689b。本轮没有重新编译或汇编；主线五条实际编译/汇编回读命令的 exit 0 按原记录归属。静态驱动复用来源见 STATIC-DRIVER-ORIGIN.json。

当前生产导出器已对两份保留真实车2日志重新执行，exit 0；12 份旧输出与主线、先前基线和已审 r2 输出逐字节相等。真实新 v6 行仍为 0，因此新增分支只有静态证据，不能认定运行覆盖或功能修复。详见 SPEC.md、OFFLINE-REVIEW.json、offline-production/。本次不解决候选不唯一、空行清屏、纵向过渡或严格供词的未完成事项。

主线另报告已归档提交 3d365435c9ccbeff931318992fc01765b369538b。本轮只核对归档收据、当前 16 项生产字节、生成报告及工作区上级 .gitattributes 的窄规则；没有运行 Git，commit/blob 结论归属于主线。首次集成前像误判及三次归档前置检查失败的原回执均保留，未由本轮重新复现。见 ARCHIVE-CONTEXT.json 与 snapshots/。

当前 release-plan.json SHA256 为 c7a87f3acdf6f0bb7688189a1706bf295717fc637b56c5a897f7d2296d7373b9，reviewed=false；aep.json SHA256 为 089a17695ff828035e9849951b056cf29df9ae927320d57958d7336d68434c21。主线可单独执行 reviewed:false→true，然后以更新后的元数据摘要重新建立冻结。不能沿用 V221 冻结。其他生产改动需另核对，后续构建及实车验收仍应独立执行。

本轮结果仅写本目录，未运行 Git、网络、ADB、设备操作、构建、编译、汇编、单测、模拟事件或新代理。finish.py 在封存前重新核对外部与生产输入，并生成 POSTCHECK.json、RESULT.json、MANIFEST.json、SEAL.json；随后另行执行 finish.py --check 确认最终封存。清单只排除本目录根部的 MANIFEST/SEAL，嵌套快照中的同名文件均纳入。

固定执行器：E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B。决定字段为 mayApproveNewFreeze=true；productionApproved=false；freezeCreated=false；fullBuildStarted=false；runtimeVerified=false。
