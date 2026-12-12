# 12月10日猎装反馈实施计划

主线：`adf89d77-7119-48a8-af9a-4338854cfd06`，host=`local`。产品根仅本fresh根，用户本次授权继续拆解和安排实施。沿现有三个可见侧栏接续在途任务，不创建原生子代理。

防错规范权威位置：`E:/muwindown/docs/工作区规则.md`“失败判定与调查收敛”。当前ZIP、首次产品基线和SR实现manifest继续复用；不重下载日志、不重做全树摘要。

## 顺序与任务

| 项 | 执行侧栏后缀 | 本轮工作与写窗 | 验收条件 | 依赖 |
|---|---|---|---|---|
| 1. LCC换标残字 | `:2` | 唯一产品writer；按既有SR manifest清理旧字幕像素，保完整方向盘、原ImageView及点击链 | 十张状态/夜间资源逐像素证据：文字区去净、非文字轮廓保留；原触摸宿主/监听不变；新增诊断可导出；局部编译通过 | 一次有效旧行为复现；不把原厂像素事实当修复后判据 |
| 2. SR下方圆形按钮 | `:2` | 同一writer串行接续；在OEM底部容器内实测横排，正圆，保留原按钮对象/ID/监听 | 动态可见性、尺寸/容量、横屏与卡片切换有审计；不足时仅隐藏增强按钮并记原因；空白区域透传；编译后待车验 | 与LCC共改SrNaming/Diagnostic；不另开writer |
| 3. 音乐卡实际三方源接入 | `:0` | 29项artifact已取证并完成静态决策单；沿当前出包目标在integration-prep补齐精确闭包证据和方法级ABI评估，再进入产品实现 | 添加/持久化/选中/连接/元数据/能力控制/断连降级各有真实状态与诊断；OEM显式选择释放第三方、旧回调不抢源；不伪造OEM source int | 29项仅代表字节取证批，不是完整依赖闭包或可集成依赖；Guava四条runtime边、stdlib-common处理、888个OEM类名冲突、AAR Manifest侧效应和方法级ABI仍未决 |
| 4. 导航色带 | `:1` | 仅写`.work/ribbon-lcc-1210/il2cpp-tools`；允许获取官方公共解析工具与必要组件，先冻来源版本摘要，仅分析当前reference | metadata27+AArch64方法定义/签名→RVA→方法体→输入几何和显示条件有证据；据此再冻实现与诊断；无法解析交确切缺项 | 不拿字符串或lane箭头码猜算法；不等待此项才推进1/2/3 |

侧栏公共前缀为 `thread:mcp:b98d000e-beb0-4c1c-80f5-3518497256df:4a5ff6a9-452c-4b77-8c1c-c39b5758b93f:`。各会话交主线精确证据路径、实际child/runner/外层退出码、未完成项及写窗/锁/进程状态；主线实际读回后续派。

## 执行与收口

1. 每阶段的check/plan内容与实际外层wrapper分别验收。child产物可单独审核，但wrapper报错即不得把整轮记作成功，也不得重跑已完成的业务步骤来补齐wrapper状态。所有失败attempt与原始输出保留。
2. 辅助验证器首次非目标异常后最多一次窄修正；再次不能提供可信receipt，执行者停改交主线。主线优先对已有材料做独立只读核验；不继续扩通用resolver、图片分析框架或解析harness。主线自身读回命令也必须以文件清单确认路径并记录退出码，路径/语法错误不算子会话失败。
3. 当前出包目标已由用户明确；本地Java、DEX、APK、签名和AEP是连续构建阶段，不逐阶段要求重复批准。`:2`源码实施已结束并释放writer；`:0`沿现有integration-prep补闭包与ABI证据；`:1`工具研究已封存，色带缺生产输入/显示契约时不得猜算法或继续扩工具链。
4. Java与DEX后核确切class inventory和目标写集，复用已验证基线制作隔离APK；所有源文件、工具、TEMP/TMP/TMPDIR、work-dir、输出和本批锁按冻结manifest核验。生产源码、生成类、构建和同一artifact目的路径保持串行；不得扩写OEM宿主/Manifest/metadata/身份。
5. 四项功能与生成物齐备后，沿原发行入口生成签名APK、发行记录和AEP，并做结构检查及最终同件摘要核验。沿当前r3升级身份和激活模式，不生成替代身份；缺少本地匹配凭据或必需元数据时报告具体文件缺项。
6. 无设备时交具体驻车验收步骤和新包诊断标记，不称实车成功。最终同件接收后，按工作区规则完成发码中心发现/真实preview接入；安装、ADB实车操作、正式发布及实际发码属于交付之外动作。

## 当前事实

计划建立时四项均未完成产品修复。当前各项状态和下一步如下；这张表是调度状态，不替代执行会话的原始receipt。

| 项 | 当前状态 | 下一步 | 门禁/不做事项 |
|---|---|---|---|
| LCC换标残字 | 静态十图ROI审计通过；Java driver/wrapper/javac及唯一DEX driver/D8/adapter-javac/baksmali均0；42类smali与receipt逐项SHA一致，compile lock释放。Android/车端仍待验 | 继续整包流程；最终包与本批源码/DEX同件核验 | 不动原ImageView和OEM点击链；运行时遮挡与触摸透传待Android/车辆验收 |
| SR下方圆形按钮 | XML与源码静态检查显示行位于OEM底部容器、保留6个OEM节点/ID和NamingButton；容量不足隐藏增强按钮。Java和DEX阶段均通过，`SrButtonRow.smali`已生成并核验 | 与LCC进入同一隔离APK构建与最终AEP流程 | Runtime测量、触摸透传和车模页仍待Android/车辆验收 |
| 音乐卡三方源 | `explicit-r2/decision-r2.md`更正版已接收：四条Guava artifact均HTTP200，ZIP/CRC通过；但jsr305与Error Prone父POM未取，effective POM继承边未证；stdlib-common的POM/JAR有证据但.module缺失且jar无class，runtime语义未决。888类名冲突仅是类路径风险，method-level ABI未验证 | 已续派`:0`核两个精确父POM链与stdlib-common runtime语义，写入explicit-r3；再核最小运行时引用类型和OEM签名冲突 | 不把子POM直接边为空当有效闭包；不把metadata-only猜测当结论；不把类名或minCompileSdk当ABI/构建通过 |
| 导航色带 | 工具研究交件`il2cpp-tools/ANALYSIS.md`与delivery receipt已主线定点读回；reference pins/63产物及局部方法映射已核。Dumper protected warning与推断方法尾界仍限制置信度；颜色值/标签、物理单位/材质约束及实际渲染未证 | 暂不冻结producer算法或写产品；等待明确的fresh输入几何/显示契约证据，或将该项列为本次不能实现的具体限制 | 不再运行Dumper或修改query harness；保留两次query失败；PID 24208归属未知不干预；本侧栏tools窗已释放 |

共同收敛规则：保留所有失败attempt与原始stdout/stderr，区分child、runner、wrapper退出码；下一步只重做失败检查实际影响的范围，不重下载ZIP、不重算全树摘要。未知进程只记录查询可见事实，不猜归属、不杀进程。源码实现、局部编译、完整包、设备观察及发码准入分阶段报告。
