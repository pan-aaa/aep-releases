# 路由增量的语义核对

范围为固定原route与已审Car2/包更新依赖。这里只记录静态证明和可观测边界，不假设新tag已运行。

## 原判断的次数与顺序

1. deliverPendingOem：原remaining<=0 → !fresh → hadRoot且root不同，被同顺序三元式映射到1/2/3。fresh原本即预先求值，root.get与directoryRoot.get仍仅在原短路可达处各读一次。follower非空/有效判断、pending同步比较/清除、等待调度保持。catalog → followJoined → latestOem → acceptsOem → followOem仍各至多执行一次，同顺序短路；snapshot请求只在原成功分支执行。新增记录不复调门槛。
2. acceptsOem：二参入口委托三参且仍执行SelectionGuard.main与active。权限、会话读取、最多64、每项state读取、已知PLAYING冲突、历史冲突、externalSelected对不可读的拒绝，以及OEM到OEM原有直达规则不变。每条新增记录使用已有reason/count/playing与真实externalSelected入参。R1要求inactive未执行扫描时两计数用-1，避免赋予未发生的观测。
3. public read：原entry==null || !entry.external() || !followJoined被拆成catalog/external/joined三态，顺序和次数一致。NOT_JOINED携带本轮实际Watch.uid、已得计数和对应Entry；未求值项-1，缺Entry的source=0，不推定包名。其它身份、all-state、PLAYING、token数与identity拒绝保持。
4. followPublic：原followerActive → followJoined → permits → 复用follow token → 复用显式route → selectedIntent/cardWaiting → 新bind顺序不变，matchesToken无额外调用。原最后一次browser.closed读取改存局部accepted再记录/返回，值和次数相同。已有异常仍交followUnavailable，未新增播放或连接命令。
5. metadata：dispatchNative/deliverNative只在原null、source读取、非OEM、metadata gate、stamp、age及revision拒绝处追加记录；原worker、deadline、revision锁和binder/宿主身份门槛保持。invokeTraced恰调用原invokeCallback一次，并用finally恢复新增标量上下文。14个整段不变方法已由独立brace解析与摘要核对，包括invokeCallback和各lease/permits/snapshotCurrent/allowOemMetadata。
6. info/holder gate：externalSelected/emptySelected原短路不变；holderLeaseCurrent与holder.get按原顺序只各一次。allowOemInfo的getSourceType、allowOemMetadata(id)各一次，原返回与continuity记录保持。R2要求已捕获负source原值保留；只有明确未捕获source的Holder事件可继承同步replay source。

## 33字段与关联

独立从writer的Java字符串提取字段，顺序及集合精确等于exporter的33字段。seq仅进程内诊断序号、饱和计数；不进入权限、租约、新鲜度或业务返回。OemNotice捕获seq/stamp/explicit/at；其delivery/仲裁/commit使用同一对象的值。Request从其真实notice继承parent，其自身seq独立分配。native Packet parent永远0，不能按source或邻近时间连到notice。同步invokeCallback内的gate可用真实replay上下文；主线程以外不读card epoch，记录-1。异步gate创建独立seq/parent0。

当前selected/selection/connection来自同一个不可变volatile Stamp；显式世代为既有volatile值，card只在主线程读。UID和三态是已有实际值，root/follower/latest等由已执行拒绝分支派生而非重扫。root=1只表示该拒绝门槛已通过，包含hadRoot=false，不能升级成存在有效root。R1/R2修订前为两项开放数据不准确，不能用其它正确字段代替关闭。

导出摘要仅按同输入文件、pid、flow、seq分组，0/饱和序号不关联，pid复用仍明确无法排除。parent_group_observed只表示受限摘要见到该精确父序号；不等于同进程生命周期或全链路。public scan与follow的不同seq不按时间补关联。callback返回、followOem true与PUBLIC_BOUND均不是Holder或像素提交证明。stage未观察列表含互斥/不适用事件，不能当失败步骤。

## 资源与隐私

生产两个14*128固定long数组；event1..13、reason0..127保证索引最大1791。每类5秒一行、全局10秒24行、payload最多1024字符，计数与seq饱和。沿用单线程容量16队列，append方法体完全不变；无随seq增长的生产Map。logger锁中只读标量/Stamp、格式化与入队，不调用业务门槛、反射、会话扫描或回调，没有新增锁回调反向路径。

原r2 F10 helper摘要逐字节相等。路径/文件/实际字节/物理行/单行/记录/拒绝与输出上限沿用已审合同。摘要最多32组，每组16个数值stage，未建不受限seq表；附加摘要使用helper预留65,536字节，最终serialize仍有4MB硬边界。字段只含数值状态，不复制歌词、媒体ID、VIN、包名、token或对象地址。无新tag真阳性或恢复尾部正例，未执行压力/应用/模拟测试。

## 真实CONFIRMING边界

独立重算483条真实F10行中的22:02后378条：NO_PLAYING205、STATE_MISSING147、CONFIRMING17、NOT_JOINED8、IDENTITY1，PUBLIC_BOUND/OEM_BOUND均0。17条CONFIRMING的12/39 epoch相同仍不等于同token；不能据此唯一归因selectedIntent/delegated。原read中的恢复、owner Proof接续并不一定写PUBLIC_BOUND。新event7只是使后续真实拒绝可区分，未据日志缺失猜改业务或宣称跨app根因闭环。

独立audit在字段抽取环节两次断言中止：第一次把Java局部赋值当输出字段，第二次未包含字符串前导空格。已改为只从Java字符串字面量抽取，33项精确相等，完整审计最终exit0；原AUDIT-FAILURES.json保留。这是审计代码修正，不是候选执行失败。
