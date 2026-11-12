# QQ 选择拥有者与本地主体合同

本候选新增 `QqSelectionGuard` 并收紧原 `QqServiceBinding`。它不实现真正的 OEM 选择拥有者，不申请或宣称 QQ API 授权，不创建歌词 provider。

## 输入与拒收

旧 open(Context,user,generation,controller,SelectionGuard,Listener) 描述符和旧 guard 接口保留。open 只接受本候选的 final QqSelectionGuard；普通旧布尔 guard 即使返回 true 也被 REASON_MISSING_OWNER 拒绝。null 参数、非0/10用户或非QQ controller按旧参数校验抛出异常；没有Endpoint、没有bind尝试。

`QqSelectionGuard.capture(Owner)` 从权威拥有者捕获一次记录。Owner为null、current为null或读取异常时，返回永久拒收的guard，没有默认true。Owner接口是尚待宿主提供的合同，任意构造同形记录不能证明其权威性；本目录未提供推测式Owner实现或生产调用。

Selection 固定弱holder、sourceKey、userId、selectionGeneration、connectionGeneration、token；仅接受 `oem:qq` 或 `app:com.tencent.qqmusiccar` 标签、0/10用户、正代次及非空holder/token。标签校验只限定路由，不是授权判断。记录创建者必须从真正选择拥有者取得该holder/用户/token映射，明确区分OEM和app路线。

Owner.current主线程返回同一记录对象仅表示原事实持续有效；任何holder/source/user/token/选择或连接代次变化都创建新记录，未知或detach返回null，旧记录不得复活。guard检查记录对象身份，所以即使字段数值被复用，换记录也使旧lease终止；final字段使同一对象不能悄悄修改代次。弱holder消失亦拒收。

## 本地主体

连接前及每次 current/Endpoint.binder 重取时必须同时满足：

- 本地Binder.getCallingUid等于Process.myUid，继承真实宿主requireLocalMain的线程与本地调用约束。
- 给定Context的PM查到host.uid、Context.getApplicationInfo().uid都等于Process.myUid；两个ApplicationInfo的packageName均等于Context包。
- Process.myUid用户分量等于明确所选用户；QQ应用及服务UID也属该用户，且仍是构造时所见QQ UID。
- guard原记录、QQ controller包和捕获token、enabled/exported、组件身份、固定QQ signer及真实进程的既有组件权限检查仍通过。

这会拒绝只换成能查询user10资料的Context而实际仍运行user0的调用。候选没有跨用户代理或身份切换；合法异用户接入若需要，应由相应真实进程/授权代理另行提供并评审。通过这些检查只表示本地连接主体与选定用户一致，不证明QQ已按callingUid授予业务API权限，也不证明token驱动OEM卡片。

## 订阅与终止

Owner.register/unregister同步、主线程、多订阅者安全；注册可立即通知失效，必须先建立注册再通知。register失败时unregister必须能安全清理部分注册；注销后不得保留活动回调。Owner.current不得有注册或业务副作用。

guard.start只能由一次绑定认领：先保存关闭回调，再置注册清理标志，注册Owner事件，随后再核原记录。立即撤销、异常、记录变化会终止并关闭；closed在清理前置位，所以迟到descriptor结果不能复活。另一次使用同guard的绑定会失败，不会退订首个绑定的订阅。

close先置closed，使原lease永久结束并退订，再清超时/death、remote、session callback和ServiceConnection，最后诊断/onClosed。selection owner的主动撤销、source移除、holder detach、用户/token或连接替换都须通知InvalidationListener；原session-destroy、断连、binding died、null binding、Binder death、超时、descriptor拒绝仍关闭。没有自动重连或业务重试。

Owner若违反主线程/同步订阅合同，本轮没有保证资源即时清理；不得以不可靠实现接入。即便发生外部退订异常，本地lease也已终止，旧回调不能使其恢复；外部拥有者仍须避免残留订阅引用。此限制需后续集成审查和合法生命周期观察。

## 通知与诊断

Listener的onBound/onClosed方法不变；可选DiagnosticListener只接收两个有限整数reason，无token正文、账号、歌词、URL或凭据。诊断RuntimeException被隔离，资源已清理后才调用onClosed。onClosed仍可能在open返回前同步到达；调用者不能依赖已经把connection保存入字段。

构造前拒收抛IllegalArgumentException、Rejected或原NameNotFoundException，没有已建立连接，因此不承诺onClosed；Rejected含有限reason，可选DiagnosticListener可接收已识别拒收原因。运行期间close幂等，onClosed至多一次。onBound/onClosed业务本身必须快速且遵守主线程合同。

Endpoint增加sourceKey和connectionGeneration，与原userId/serviceUid/selectionGeneration/sessionToken一同冻结。binder()每次重核；已经交出的原IBinder无法由unbind强制撤回。onClosed时调用方必须立即丢弃所有旧Endpoint/IBinder，不能缓存后绕过binder()继续业务。

## 最小未得合同

V215 Stamp只含key/UI整数/选择代次/连接代次，OEM source5不走BrowserSession；目前没有 `source5 + holder + 实际user + 该user具体token` 的权威输出或撤销订阅实现。因此本候选保持未注册，Owner缺失时拒收。

后续最少需要真正拥有者提供上述记录和撤销/detach/session替换事实，再由真实本地主体提供正常QQ API授权证据。strict歌词还需原歌曲、实际接受occurrence、原歌词请求/seek身份和同次原子时钟，均不由本候选补造。

## r2：第二次尝试隔离

构造的 current 在把本次 user/代次/token 传入 guard 前，先传入每个连接私有的 selectionRevoked 订阅者身份。若 guard 已由另一连接认领，门禁仅用原 Selection 的参数核对实际 Owner；原记录仍有效时只拒绝第二次构造，报告已有 REASON_LEASE_USED，不注销或关闭首个绑定。若原 Owner 记录确已变更、丢失或读取失败，原 terminate/退订/关闭仍执行。同步注册、关闭回调重入及结束后不可复活的合同保持。

重复构造被拒绝时没有绑定资源，不承诺此失败尝试的 onClosed；合法首次连接的同步 onClosed-before-open-return 仍可能发生。原公开 SelectionGuard.isCurrent 的失效语义保持；本修订通过私有订阅者门禁阻止另一绑定把错误参数送入共享可变校验，不提供新的公开认领入口。
