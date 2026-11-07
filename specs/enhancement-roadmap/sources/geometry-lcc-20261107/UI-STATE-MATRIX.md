# 工单11：状态显示与证据覆盖

本矩阵绑定冻结V2.0.4 `111940565`，将代码事实与设备画面分别评价。主线后续V2.0.5图标一致性修订是独立新包，不能从新源补齐本包视觉通过。状态只取通过、不通过、未验证、阻塞、不适用；“通过（静态）”只覆盖明确列出的源码/最终DEX性质。完整状态100组合见STATE-GATE-MATRIX.csv/json，发送与消费边界见 [LCC证据](E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/LCC-STATE-EVIDENCE.md)。

## 状态与Android分发

| 信号 | raw值 | normalized | Android AdasNnpView分发 | 静态状态 | 本包自然场景/画面 |
| --- | --- | --- | --- | --- | --- |
| NNP | 0、6 | 0 | off | 通过 | 未验证 |
| NNP | 1 | 1 | standby | 通过 | 未验证 |
| NNP | 2、3 | 2 | on | 通过 | 未验证；历史V2.0.3仅有局部N2发送观察 |
| NNP | 4 | **3** | suspend | 通过 | 未验证 |
| NNP | 5 | 4 | pilot分支 | 通过 | 未验证 |
| NNP | 其他 | 保留前值 | 按保留状态继续分发 | 通过（事实） | 未验证；非法/未知raw的期望策略未定 |
| PILOT | 0、4 | 0 | 驾驶状态通知分发；不将其当NNP raw语义 | 通过 | 未验证 |
| PILOT | 1、2、3、5 | 1、2、3、4 | 对应normalized回调 | 通过 | 未验证 |
| PILOT | 其他 | 保留前值 | 按保留状态继续分发 | 通过（事实） | 未验证 |

DrivingStatusHelper两种映射与OEM原APK一致；增强加raw/normalized观察、静态镜像。AdasNnpView.updateStateShow固定897–1024将normalized3交suspend；不能因历史说明曾写raw4就回退该成果。`notifyCarLogoStatus`两端为空，不能由这一Android方法推导Unity本车光圈。

## 场景矩阵

| 场景 | 预期可证实的固定代码行为 | 静态/包证据 | 用户/历史证据 | 本包显示与残留 |
| --- | --- | --- | --- | --- |
| NNP激活N2 | G始终true，不受L/I影响；Android on分支；选择NNP显示值2 | 通过 | 历史V2.0.3 P1/N2有generated、ENV返回和override2返回 | 未验证；消费/色带颜色未知 |
| NNP暂停N3，P非2/3，I关闭 | G=false，64零点和override0；Android suspend | 通过 | 未覆盖 | 未验证 |
| NNP暂停N3，P非2/3，I开启 | G=true、override2；Android仍suspend，显示消息不改normalized | 通过 | 未覆盖 | 未验证 |
| NNP退出N0/1/4，P非2/3 | G=false并选择override0；不保证零数组能清除Unity旧色带 | 通过 | 未覆盖 | 未验证 |
| PILOT2与NNP为O，L关闭/开启 | G分别false/true；真实PILOT的独立转发还依赖Unity订阅 | 通过（静态） | 未覆盖真实P2/NNP不active | 未验证 |
| PILOT2与NNP3 | G=L或I，单关L或I可能仍保持G=true | 通过 | 未覆盖 | 未验证 |
| PILOT3与NNP为O | 仅L且I均开启时G=true | 通过 | 未覆盖 | 未验证 |
| 状态和选项在worker中途变化 | make与send末尾各自重读，逻辑相同但无原子快照；输出和override可来自不同观察时刻 | 通过（结构事实） | 未覆盖实际交错 | 未验证 |
| 四命名NNP | sNamingMode=0，ssModeName为NNP，ssModeIcon选对应资源；不改变G | 通过（资源分发） | 用户按钮正常仅为整体已有反馈 | 未验证具体状态、尺寸、触摸及刷新 |
| 四命名NCA | sNamingMode=1，Android对应资源；不改变G | 通过（资源分发） | 同上，不能替代逐项验收 | 未验证 |
| 四命名NOA | sNamingMode=2，Android对应资源；不改变G | 通过（资源分发） | 同上 | 未验证 |
| 四命名MMP | sNamingMode=3，Android对应资源；不改变G | 通过（资源分发） | 同上 | 未验证 |
| ADAS常显开启 | sAdasAlwaysOn→ssRefreshAdasIcons→mapFullScreenOperation/SystemUI容器/图标路径；不在G中 | 通过（接线） | 用户按钮正常保留 | 未验证页面交叉、动画、遮挡、图标及时性 |
| ADAS常显关闭/恢复 | 同入口传入选项；各状态和页面变化仍需看实际显示 | 通过（接线） | 未覆盖全部组合 | 未验证 |
| 离开SR页→返回 | canSend gate随mCurrSrStatus/mIsUnityPaused，恢复可重发CAN缓存 | 通过（接线） | 既有基础稳定不能覆盖此矩阵 | 未验证新旧状态、旧色带与光圈残留 |
| Unity暂停→恢复 | canSend gate与恢复缓存链存在；isInit另行检查 | 通过（接线） | 未覆盖 | 未验证 |
| 关闭L后恢复L，P2/N不active | G false→true；gate_off未清全部sLast/hold缓存 | 通过（数据流） | 未覆盖 | 未验证；是否应清缓存需失效合同 |
| 关闭I后恢复I，N3/P非2 | G false→true；暂停Android状态保持3 | 通过（数据流） | 未覆盖 | 未验证 |
| 无车道/空车道 | 64零点及原因日志；不等于有效视觉轨迹 | 通过（静态分支） | 未覆盖 | 未验证 |
| 静态组为空且其他触发条件满足 | 诊断读取s_x[0]，存在越界；几何报告G05列完整前提 | 不通过（静态条件缺陷） | 没有设备触发证据 | 未验证实际进程/页面影响 |
| null组、断流及旧数据 | null组可保留前帧数组；无新帧不保证主动发清空 | 通过（事实）；策略阻塞 | 未覆盖 | 未验证残留/恢复 |
| 独立模拟NNP关闭 | 未定位独立来源；I是暂停显示选项，不能当模拟总开关 | 阻塞（定义/来源） | 未覆盖 | 未验证 |
| 用“发送返回”验收Unity渲染 | 桥只排队原引用，没有逐帧ACK | 不适用（该证据不能作此判据） | 历史返回日志保留 | 未验证 |
| 基础按钮及短时稳定 | 不扩展为所有自然状态、命名与页面组合 | 不适用（非静态视觉验收） | 通过（既有用户反馈/上一正式包范围） | 本包矩阵仍未验证 |

ssModeIcon固定732–833使用mode%4及三组状态资源；这证明Android图标选择路径，不证明所有可见图标在所有保存入口/页面都立即刷新。主线V2.0.5修复这一类一致性问题的通知已记录，当前冻结包的未验证状态不因此自动变通过或不通过。

## 采集记录的使用方式

- `raw/normalized`四项观察带各自本地时间；它们是缓存观察，不是传感器原子状态。不存在某条记录就标未覆盖，不凭想象填自然状态。
- gate_off零轨迹可能通过NavSnapshot有限值/等长检查，甚至valid=true。分析时应同时看G、原因、点的分布和原始车道，不能把valid当“色带有效”。
- `captureOutput`、sendReturned、workerReturned分别说明不同边界；Unity异步载荷、ACK及画面另列。unity_ack=null/rendered=unknown保持原意，不改写为成功。
- 四命名、ADAS常显、页面往返以及退出/恢复均需要各自的自然画面证据；图标、蓝线、本车光圈、NNP色带分开判定。

本轮未更改任何选项、状态归一化、产品代码或车辆状态，也未关闭工单11。后续由主线整合静态结论和未覆盖矩阵，在另有授权的自然场景中逐项补证。
