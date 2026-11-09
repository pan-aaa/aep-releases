# ROADTEST 生命周期候选审查

2026-11-09，Asia/Shanghai。结论：**Standards通过；Spec通过，限当前主线程入口的静态生命周期切片。未发现需修改候选的阻断项。** 不表示工单05的权限、换边效果或实车验收完成。

本审查由单一会话按两轴串行完成；依主线明确要求，没有创建代理或会话，不属于独立双代理并行审查。只写本文件，未改候选、生产、发行冻结或其它封存文件，未执行构建、应用、单元测试或设备操作。

## 固定点与实际范围

固定点 `0c2b9228fe4f20394462478772d6978905b55508`。实际审查为本目录 `before/` 与 `candidate/` 两个完整宿主及其diff、`build_candidate.py`、`CHECK.json`和封存脚本；候选尚未合入HEAD。通过git show核对两个before宿主与固定点内容一致（Git工作树CRLF与对象LF规范化后相同），并重新核对所有封存字节摘要。

- `SHA256.json`：`0ddb5910c5e696c86e9d5104ce7c7d134a657e8e8872534b7b48ea6f380a8cca`；10项均匹配。
- `CHECK.json`：`c8aa8e2f75a3b122e49ff21fbce05a30cf09bdc8304069624b3f1aa958c71406`。
- RoadTestReceiver候选：`298f6d3d70586ab79fac7866289e80c4aee440b1442bdce8c91958c07367e144`。
- MainActivity候选：`4993c76f629672e38cb36f669f211946170b73baac4536303bfb1af9947d5cb4`。
- 已有隔离DEX实际文件摘要与CHECK中的 `e77e928aacc4bf37c39aaa974e8d549eed372ccc11b03bea736036fc4084374b` 一致。

复核执行 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B .../seal_candidate.py audit` 退出0：10项封存不变、V212的14580项冻结输入全部仍匹配。没有重新运行会写工程.work的build_candidate.py。CHECK中的两条历史命令均为0，其原日志分别为编译成功与 `assembled=2`，stderr只有JAVA_TOOL_OPTIONS提示。

## Standards（规范）

依据 `specs/enhancement-roadmap/spec.md` 的“宿主按方法修改，不用旧整文件覆盖”，以及app-enhance的SOP第2／3节和smali实施／修改规则。另按code-review的坏味道基线检查，只把启发式作为判断，不把工具已覆盖的内容另报问题。

发现：**0项成文规范违规，0项需处理的坏味道**。

实际变化为RoadTestReceiver新增1个private static sReceiver字段、修改ssInit／onReceive、新增ssRelease，以及MainActivity.onDestroy插入1个调用。独立复核方法集合：Receiver从12变13，只有指定3方法变化；MainActivity保持75方法，只改onDestroy。原字段、类声明、其余方法保持；修改方法的.locals仍为3，没有挪动参数别名。ssRelease的move-exception处于handler首条，注销调用的try区间明确，不改变OEM原分支与异常范围。

CHECK依据实际SDK class及当前全部OEM smali建立ABI集合，选中4方法／82次invoke，错误和继承成员未解析均为空；两个宿主隔离汇编成功。这里只审阅并绑定既有检查结果，没有把汇编当成ART执行或最终签名APK检查。未来合入仍需主线按方法应用、刷新受控快照并运行完整发行门禁。

## Spec（规格）

依据工单05“保留合法按钮、ADB与历史工具，不能直接封死入口”“未验证不能直接删除或禁用”，以及主线本次指定的owner绑定注销、重复初始化、迟到销毁、旧回调和异常路径要求。发现：**0项实现偏差或越界**。

下列定位均相对本目录candidate，行号已按实际文件核对。

| 路径 | 代码证据与结论 |
| --- | --- |
| 首次注册／重复ssInit | `RoadTestReceiver.smali:86` 先释放当前owner，再沿原逻辑读偏好与记录日志；205行两参registerReceiver返回后，207／209行才发布receiver与owner。同一Activity再次初始化会释放旧实例；主线程串行条件下只有一个有效receiver。 |
| A→B与A迟到destroy | `ssRelease:214` 先判null，再在221行按Activity引用相等性校验owner。B初始化已释放A并发布B；A晚到destroy不满足身份条件，直接返回，不会清B或注销B。 |
| B销毁／重复释放 | 223行先取对应receiver，227／229行清两项静态引用，234行用同一注册Activity注销同一实例；重复释放在null／owner检查处返回。 |
| 已排队旧receiver回调 | `onReceive:576` 在读取Intent、写日志或执行命令之前比较p0与sReceiver，旧实例直接返回。每次ssInit均new新receiver，实例身份本身就是此接缝的注册代次，无需拿当前Activity补身份。 |
| Handler与调用线程 | 全工程仅MainActivity.onCreate一处ssInit（2884行）；新ssRelease只来自ssInit与onDestroy（3657行）。当前两参动态注册未传Handler，按既有主线程回调合同推演。onReceive未另发Handler任务，命令调用的ShortcutButtonIcons.setIcon也是主线程内同步更新，无待执行的作者图标任务跨owner。没有宣称这些public static入口能被任意后台线程安全调用。 |
| register异常 | registerReceiver之前已清旧owner，新引用只在正常返回后发布；抛异常时不留下已发布的新owner／receiver。原注册异常继续向onCreate传播，与原异常策略相同；没有新增吞异常或假成功。框架内部是否部分完成注册不由静态代码保证。 |
| unregister RuntimeException | 先清owner／receiver，再在236行捕获注销RuntimeException，记录`unregister_failed_owner_cleared`后返回；原有RoadTestLog.ssLog及其后备日志链有异常保护。该注销异常不会沿新调用阻断后续ShortcutButtonIcons.release、NavCollectionButton.detach及OEM onDestroy。不能保证异常时框架注册已移除；残留实例仍受onReceive身份屏障限制。 |
| 原命令／换边／采集 | 独立比较确认onReceive身份屏障之后的原分发尾部逐字节一致。swap、adas_off/on、lcc_off/on、srlog_off/on、naming_next八命令及其参数、偏好保存、图标刷新、日志行为保留。ssApplySwap等其它方法不变，level=3和原入口保留；sSrFileLogOn及采集生命周期未改。 |
| 权限边界 | ROADTEST action、IntentFilter和两参registerReceiver完整保留，没有权限／export flag／Manifest变化，也未新增外部命令。原ROM／调用者授权情况仍待取证，不能把本候选说成权限隔离完成。 |

注销异常时框架可能继续持有注册／Context，当前候选只保证应用侧清引用和拒绝旧回调；RESULT已如实标明这一边界，没有将其描述为系统注销成功。当前实际入口由主线程串行调用，候选没有新增线程切换或后台调用；将来若扩展入口，需要另行建立串行化合同。

## 审查边界

运行场景（重复初始化、A/B重建与迟到销毁、已排队回调、注册／注销失败及随后OEM清理）均未运行。ROM权限、合法shell／按钮实际可达性、换边布局变化／恢复、帧时延和最终APK接线也未验证。没有将这些未知项列为本切片已完成，工单05应保持open。

Standards发现0项，Spec发现0项；当前无P0／P1／P2／P3代码发现。允许主线按既定范围进入集成与发行门禁，不构成生产已合入、运行通过或另行设备操作授权。
