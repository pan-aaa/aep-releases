# V2.0.18 最终生产与工具独审

Standards、Spec、Tools 三轴均通过，各0项发现。结论限于固定生产输入、实际已有编译/组合产物、精确应用及发行门禁；本目录不是安装包，不授予完整构建或装车许可。后续须由主线独立接收、批准、提交并冻结后另行派发唯一构建。

## 固定点与证据

固定点为V217 FREEZE.inputs，现生产14634份输入等于指定production-verification.inputs。指定生产回执SHA256为 `d00ace1a5153ec31b46e6b52ea8393fdbe9bdf2953c91a4565907d81554060e3`，另四份固定回执见PINS.json。本次不以Git差异代替输入/前像核对。

PRODUCTION-CHECK.json记录独立重算：21份变化、14613份保留、无删除；9个直接目标、5宿主15方法，其中7方法替换、8方法新增，78个未选方法及其余原文件字节保留。所有选中方法与已审候选一致。30份旧历史前像保留、3份新增前像均绑定真实历史输入；23个OEM util类保留。生成闭包35份Java/136类精确一致，8个compile-only依赖未混入DEX。

生成器独立平台范围有73个未解析继承成员；实际完整平台组合范围为282个宿主、287个组合类、1662个方法/11978个调用，未解析成员0、静态错误0。已有9个生成命令和2个组合命令均为实际exit0。这里没有重新编译。

READBACK-CHECK.json记录使用原严格RuntimeDex与既有已编译driver实际读取136类生成DEX和287类组合DEX，exit0；136个生成类在两份回读中相同，15个选中宿主方法均存在。组合DEX SHA256为 `1599e7f9556c42a45a624bd5b63b2dc72310b407cb35842135e60fd90ec6b0bb`。此项是解码、覆盖和已有输出互证，不是完整ART访问/数据流正确性证明。

## Standards

唯一正式规范轴来自主线指定53de的 `patches/v218-standards-independent-review-20261110/REVIEW.json`，SHA256 `88a1c8ed0f17798d0f8a03338d33e5aab032bdee8fb157a8e642b20021c9bce1`；其清单SHA256 `b8a3847d5d7db02899b8a6d88796f43f39d37c6820902a5adb3a6bf2c485d679`。根实际重哈希其564份payload并保存快照。STANDARDS.json保留标准化零发现结论；本地standards/EVIDENCE.json为中断代理的弃用中间产物，未作为正式轴消费。Spec原代理无产物，不恢复或等待；余项由根串行审查。

## Spec

SPEC.json逐项绑定r2规格、真实生产源码、导出器及已有候选。Card stage1/2/3只写成功取得的实际有符号操作数，页码/override真实-1保留；finished仅0/1。其余阶段及未取得值保持Long.MIN_VALUE；输出原样序列化，仅离线导出时MIN转null。窗口、UI访问、弱引用、共享预算及有限清理符合既定有界观察规格。原sr_display及其8KiB约束未扩大；新payload32KiB对应36KiB物理行上限。

本轮静态确认262个dockcard文件相对V217输入逐字节保留，包含既有音源跟随、封面顺序与暂停保词修复；这不构成新现场运行验收。AEP元数据仅描述变化，应用/作者身份及既有激活安排沿用。reviewed仍false，无V218批准回执或FREEZE。

## Tools

五个生产工具均只读审源和AST解析，未执行。TOOLS-EVIDENCE.json保留完整guard定位。独立从固定V217源复算verify_combined/finalize_production/freeze_inputs三工具的受限变换，逐字节等于实际V218文件；具体diff随本目录封存。apply/prepare对候选、前像、方法范围及35/136闭包有门禁，完整组合沿用固定基工具与真实SurfaceView声明。finalize限制增量、真实历史前像及说明文字并保持未批准状态。

approve必须取得最终V218总审、三轴0发现、当前库存等于review与生产回执库存、生产回执摘要相同，且全部不可变证据不与可变生产输入重叠并逐项重哈希。freeze再核批准库存/总审/证据，绑定唯一构建会话 `01a1b52c-b023-7ea1-a393-445e36c96569`；check重核冻结库存与证据。本次没有执行approve/freeze/check入口，也未运行完整构建。

## SR 已知限制

真实sr_position正样本为0。所有位置与缓存读取是顺序快照，私有缓存访问及新鲜度未经实车验证，无RT事件、最终事务、native层身份、RenderNode animationMatrix、内部场景或合成像素证明。

祖先只保存Surface自身及向上两个父层，共3项；最多12级计数及scope边界不能替代完整父链。路由报告清单 `4cb1963bfca6706ff71188aaf7432d409cea5f853a905b280ddeff6a6b68bf86` 确认已知远父卡14baa1b不在这3项内；观察器也没有上游事件/调用者跨异步回调的唯一因果ID。原READING.md及SCHEMA.json已经明确这一范围，因此按有界规格通过，同时明确不能以此复原完整父链、现场触发者或根因。15:36/18:54现场差异属于外部既有分析，本次不重新调查设备，也不宣称SR恢复。

## 审查器首轮失败

首轮audit_production.py错误地把dockcard/media的200项与完整dockcard的262项混计，实际exit1。原脚本、stderr、回执和修订diff全部保留。MEDIA-SET-DIFFERENCE.json列出额外62项；它们与200项均未变化，并与正式规范轴262项集合一致。r2只修正集合投影，保留计数和全部精确摘要约束，实际exit0。没有改生产或删除约束来迎合结果。

## 新音源现场收件

用户原文和截图绑定见NEW-MEDIA-ISSUE-RECEPTION.json及NEW-MEDIA-SCREENSHOT-BINDING.json。截图可见右侧播放、左侧卡片仍显示暂停，不能单独确定新增列表或任何根因。主线另行只读核车1，2026-11-10 20:27:43（北京）挂载APK SHA256仍 `7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65`；主线将其映射为V215，尚未运行V217跟随修复。本目录只复核已有命令输出及摘要，没有访问设备；不能称为V217/V218回归，也不据此推导V215根因。新问题留主线单独排查，不覆盖本次总审或触发重复开发。

## 封存与复核

REVIEW.json使用既有V217可消费结构，artifacts仅指本目录不可变文件，避免后续reviewed变化破坏历史证据。SHA256.json封存全部payload（除自身和SEAL.json），SEAL.json固定清单与REVIEW摘要。使用外部收到的清单摘要运行verify_review.py --expected-seal；加--sources核当前生产及所有源绑定。默认只核封存快照，供后续批准导致metadata预期变化后复查。本次封存后会实际运行带--sources的只读回验；结果与摘要由工具输出及交回消息持有，不写回已封存目录。
