# 严格供词身份权威：主线固定输入预检

本记录由主线在原bfc3会话重启后再次429终止时补做。只固定真实源码输入，不接管ff85持续观察实现，不启用QQprovider，不表示完整Owner设计或实现完成。

## 实际检查

`collect.py` 已执行退出0：核对V220冻结摘要与5份真实生产Java逐文件摘要，另保存QQ r2合同，共6快照、59个定点锚点。INPUT-RECEIPT SHA256：`e43e96f917edd33f4b46f9d3ae8c3dcc485ff3f6543c7eebc034e44c2afe42a3`。这不是全调用图、编译或运行验证。

## 可落实到下一轮的具体输入

1. `SelectionGuard.java:20–38`：只有一个静态Invalidator；setInvalidator替换原值，select推进Stamp后通知该单个订阅。reconnect推进connectionEpoch后直接返回，没有通知该Invalidator。现状不能直接作为QQ合同要求的多订阅、同步撤销拥有者；这是接口差异，未证明当前卡片错误由它导致。
2. `SelectionGuard.java:10–17`：Stamp有key/uiId/selectionEpoch/connectionEpoch，无holder、明确user或token；`permitsStrictLyrics`仍恒false。不能把Stamp本身包装成已满足严格身份合同的记录。
3. `BrowserSession.java:143–150,194–213`：实际controller保存真实token，attach注册回调；publicRoute还核对同包唯一token、现有授权与选择时效。不能声称app路线没有token。这里的包/唯一token/PM身份检查并未输出QQ合同要求的真实调用进程用户与token拥有者关系证明。
4. `SourceAvailability.java:26–48,52–56`：查询使用传入Context的PackageManager；app.uid与expectedUid相等及固定签名是当前检查内容。该代码不做QQ合同所列的Process.myUid、Binder本地调用约束及Context/host UID三方相等判断。新增严格连接若需要，须在真实授权入口核验，不能把普通卡片可见性判断升级为取词授权。
5. `SourceRuntime.java:378–386,415–429`：OEM跟随与外部Browser重连是不同入口；reconnect明确仅对external项建立Browser。OEM source5的权威token映射不能由app路线推导。

## 下一步及边界

原会话恢复后继续核实际holder、source、用户、token及两代次创建/失效写者和同步通知时序，再给最小合同或独占候选。需要同时处理Browser失效、选择重连、detach、目录移除、包替换和多订阅重入；不能只添加一个类后声称撤销链完整。ff85新候选尚未固定，后续应按最终接收版本重新定位接缝，不能用此V220快照覆盖其修改。

现无静态证据足以把QQ业务授权、原歌词请求、原播放occurrence、逐seek身份及原子时钟判为完成。OEM路线保持开放。以上均不阻塞当前紧急修复包。
