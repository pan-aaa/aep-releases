# 工单13：转弯与盲区链路被动诊断候选

2026-11-08。生产基线 `27fbcab`，V2.0.10 build `multiwindow-05.33.33-20261108-184140876`。本轮只生成候选与验证收据，不安装、不修改生产 target、RoadTestLog、NavCollector、发行冻结或已发成品。

## 已确认的问题与实施范围

现有 Java 分支条件可达，但缺少自然场景逐段证据；本候选补可观测性，不宣称找到无提示的根因。沿现有 LISTEN_SIGNAL 结果、注册、实际属性事件、原门控判断、切卡、队列与 Unity 桥调用记录。仅观察已有调用，不增加订阅、轮询、权限、车辆操作、阈值或 Unity 字段。

只记录白名单11属性：LCA告警/开关/状态/两种声音开关、AVM BSD开关/状态/告警以及转向灯/转向/自动转向开关。SDK名称仅供定位；不把常量存在当作车端支持，不把area=1/4命名为左右。

## 记录合同

- Java权威类 `com.hozonauto.multiwindow.roadtest.TurnDiagnostics`，固定 stage 与整数 detail，无任意对象正文或异常消息。原属性时间戳保持原值与未知单位；单独记录wall/elapsed时钟及进程/线程。
- 属性关联采用实际property/area/timestamp/status/value字段，注明只是tuple关联，可能重放或重复，不能声称唯一事件ID。桥只接受 `SR`、`CarMapData`、`ADAS_SIGNAL`、白名单及有界十进制整数值。
- `onSrCardSwitch(boolean)`及主线程执行没有属性身份，明确 `identity=unknown`。不保存“最近告警”建立伪因果；主线程阶段只作时间辅助。
- 原注册、Handler投递、队列add与Unity调用的返回只记returned及原值，渲染、声音、自动侧视状态始终unknown。现场诊断缺行不等于分支未执行。
- 有界后台单worker、64项队列、非阻塞诊断锁、固定维度计数及重复状态5秒节流；全局最多每秒16个入队、突发64个。丢弃、节流、捕获失败及F10失败计数随后续成功记录可见。无业务线程文件I/O、不在诊断锁内调用F10、不改原异常处理。
- 归属现有F10系统诊断，不改变导航线用户采集开关或F1状态，也不据此改变采集“进行中”。没有新增独立用户开关；是否需要单独入口在下一包集成前明确，不将此候选当作已启用的长线采集。
- 本地导出器只接受候选定义的固定字段，保留unknown与丢弃计数；不以时间邻近为因果，不接受任意日志正文进入报告。

## 宿主接缝与验证

逐方法候选：CarServiceHelper注册、CarServiceHelper$3事件、LeftCardWarnViewHelper列表/注册lambda/连接/通用处理/错误、SrCardSwitcher条件、MainActivity$10异步切卡、LooperUnityThread入队/$1出队、SrUnityHelper属性发送、MultiWindowDataManager$2桥调用。

保持原指令/分支/标签/异常区，新增诊断只取原读取结果；寄存器扩展须核实参数别名。保留before/after摘要、精确方法清单及可逆插入收据。候选编译stub不进入DEX；对Android平台与真实OEM ABI、全部新增类及改动方法检查并隔离汇编，不新增或运行单元测试、ART或完整APK发行。

下一包统一集成后才做冻结、完整成品核验和授权实车观察。侧视应用内部、声音播放及Unity实际消费仍在候选范围外，须分别取证。工单13保持open。
