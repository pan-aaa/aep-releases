# V215 输出归属调查

结论：已闭合共享 Java 引用经过后台任务、JNI保活、外层队列、listener缓存，到 Unity 延迟逐字段读取/数组复制的静态路线。当前采集不证明“采得输出就是 Unity 实际读取输出”。保留 `worker_overlap` 无效判定、现有 valid 规则、`unity_ack:null` 与 rendered unknown。本轮未发现同时满足原行为与资源预算的安全局部修复，未制作修复候选，也未将解析工具编译冒充 SDK/宿主 ABI/D8/smali 修复验证。

## 固定输入与生产边界

最终 APK：V2.0.15 / multiwindow-05.33.33-20261109-165052822.apk，207202310 bytes，SHA256 `7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65`，与 V215 reception 一致。`inputs/bound/V215.apk` 为完整快照；最终三 DEX、libil2cpp.so、libunity.so、metadata 已逐条固定，native/metadata 与 OEM original.apk 相同。最终全 DEX 字面引用扫描为 11,200 类（5503+772+4925）。

`SNAPSHOT-READY.json` 已固定 APK/OEM/工具/解析器输入，并将解析器改为只读本目录内 SO/metadata。初始与就绪边界对账均为17,262个生产文件、0差异（`PRODUCTION-AT-SNAPSHOT.json`）。后续不再依赖可变生产；主线另案搜词诊断+SourceBar等delta不会损坏本调查，也不归因于本轮。冻结只限制本轮发行输入，不阻止其他开发。原始生产路径保留为历史来源记录，验证以快照为准。

## 回调安装、生命周期与线程

AndroidToUnity两个静态回调字段均非volatile。InitInterface用两个顺序sput写入，object字段 classes3.dex offset3326612/pc2；SendObjToUnity在offset3326644/pc4读取到local后invoke-interface。11,200类扫描仅发现这两个object字段字面访问；未发现Java直接InitInterface调用。反射/native访问不因字面扫描空缺而排除。

Unity AndroidCommunicator.Init0x1ddaf94每次构造对象/字符串代理，object代理delegate绑定HostToUnity0x1ddb338，0x1ddb314尾调CallStatic("InitInterface", proxies)。开头只跳过metadata初始化，不能称只安装一次。再次Init可替换Java字段；旧回调local已被读取时，不会因静态字段随后改变而自动更换为新值。实际安装/替换次数、可见性、卸载epoch与活跃GC handle未观测。

AndroidCommunication.Awake0x1e7e5f0另行写singleton0x1e7e680、listenObj0x1e7e6b0、listenStr0x1e7e6e8；它不调用Java InitInterface。重建可能改变listener/cache归属，不能与Java callback epoch混用。

sendData2Unity先Gson.toJson，但SR分支不将该字符串用于传输；新Runnable保存原始data引用。TaskProxy.postBackgroundTask用postDelayed(task,0)投到 CommonBackGround_HandlerThread（CommonBackGroundLooper）；TaskManager真实new/start HandlerThread/getLooper。Task.run若disposed或task为null跳过，否则调用task.run，正常与异常退出调用done，异常继续抛出。SendObjToUnity、ReflectionHelper$1.invoke在Java层没有再投递Handler；ReflectionHelper检测卸载epoch，失配log/return，否则原Object[]传到nativeProxyInvoke。native descriptor与运行时resolver边界见METHODS/PROXY-RUNTIME-BOUNDARY.json；实际线程切换不能从未观测函数指针推断。

## 引用与值的边界

worker依次执行setEnvironmentData、captureOutput、日志、复用CarMapData/envData、sendData2Unity、sendReturned。mEnvironmentData与mSrData懒创建后复用，初始化也无同步。发送task、JNI GlobalRef、外层Queue、listener latest cache都保留引用；没有整个EnvironmentData的序列化交付。

JNI NewGlobalRef只保活同一个Java对象：AJO ctor0x1e27838 ->GlobalRef ctor0x1e269c4；libunity注册0x17a394 ->stub0x1779bc ->body0x172950，0x172980经JNI slot21调用。它不冻结字段/数组，不建立业务帧代次。

HostToUnity ->IDataContainer.Enqueue0x1ddb514；ENVIRONMENT_DATA走普通队列，0x1ddb7ac入队。Count>10只有告警，不能当硬上限。AppController.LateUpdate0x1dde89c随后可Dequeue，经OnGetHostData/adapter29305的ENVIRONMENT_DATA分支，读取当时CarMapData.envData，并把wrapper发往环境listener。Init29562注册keepUpToDate=true；MessageProcessor.Put0x11c02d8只把cache替换为一个wrapper。后续AndroidCommunication.Update0x1e7e6fc ->Distribute ->ProcessData0x1890a78 ->ConvertToCSClass_Reflect0x1890c0c，才分别读取35字段。正常尾cache清空不等于异常路径亦已完整闭合。

timestamp Get0x1890e64先于n_x0x18912c8、n_y0x18912e4、n_z0x1891300；三数组分别存入C#偏移272/280/288。完整35字段写者/读者/store地址在ROUTES/FIELD-OWNERSHIP.json。每次set先发布timestamp及新数组引用，再填值；makeDecisionPts又替换/填三数组；v19GridClip持有/重读n_x并写元素。静态sDiX/Y/N、band系数、last/avoid/hold/grid等跨实例共享，new实例仍不足以隔离。

Get<float[]> spec62600进入共享Get体0xf43e20，经_Get、FromJavaArrayDeleteLocalRef、ConvertFromJNIArray引用类型共享体的静态泛型参数替换，才到float分支。最终libunity float body0x176864通过JNI slot189取得元素，0x17694c调用ELF证实的memcpy，再slot197 mode2释放；复制发生于这个延迟读区间。数组各自复制仍不构成35字段原子快照。早期误选long数组相邻函数与标量模板的分支已明确排除/降级，详见METHODS/README.md，不能把canonical模板当作已观测inflated实例。

## 采集能证明什么

NavSnapshot.output先顺序反射取n_x/n_y/n_z引用，再逐点转String，最后记录outputMs；这是有起止间隔的诊断拷贝。ThreadLocal绑定当前worker，没有取得OEM对象所有权。现有worker_overlap/copy状态只覆盖采集worker窗口，sendReturned仅表示sendData2Unity返回，均看不到晚到的JNI Get、复制值、listener epoch或实际渲染。

即使两个worker完全不重叠，前一worker留下的排队引用也可在后一worker完成覆写之后被消费。因此 `worker_overlap=false` 的样本仍不能自动升级为“Unity读取同代输出”。这是一条由静态路线允许的时序，不是本轮已在设备上观测到的事件；没有生成模拟运行证据。诊断hash相等同样不能证明原子性。

## OEM与增强归属、修复决策

METHODS/PREIMAGES.json保存最终/OEM完整方法前像及比较。InitInterface/SendObjToUnity、sendData2Unity、TaskProxy/Holder/Task的规范化smali相同；SrUnityHelper.sendSRData与EnvironmentData.setEnvironmentData有增强差异，makeDecisionPts及静态几何写者为增强添加。复用环境/envelope与异步引用传递在OEM前像本就存在；新增静态几何与采集钩子不能被当作“原本就隔离”。比较仅去空白/debug位置指令，不宣称所有changed项必有语义变化。

发送前clone无共同写者排斥，复制自身可能混代；只复制三数组留下其余32字段；每帧new对象留下共享静态历史；完整深复制还需证明队列保留内存/拷贝耗时与空数据清理协议。短临界区也需定义全部参与写者与历史归属，不能只锁clone方。全局串行OEM调度不符合约束。本轮不猜改、不放宽valid、不声称修复完成。

## 下一项可实施动作

DIAGNOSTIC-SLICE.json给出设计级最小切片：callback/worker/send/consumer身份与epoch、所有写者版本与active计数、后台队列年龄、35个Get边界、三数组实际复制结果的有界hash。120秒、1Hz、120样本、每样本<=48条128-byte记录，1MiB环、64身份槽、2MiB磁盘上限；超预算丢诊断并标unknown，不阻塞业务。无VIN/精确位置/原始输入全文或原始几何落盘。

**下一动作先验证独立的被动native观测能力与ABI**：必须能在不修改原SO的条件下，覆盖绑定libil2cpp/libunity的真实Get开始/结束、jobject与实际复制数据，并与Java writer版本相连。可用的attach/JVMTI/debugger等能力和权限尚未确证，不能仅加Java发送日志代替。该诊断仅设计，未实现、未装机、未执行；需要作为另案隔离实施，不占用或阻止主线其他开发。

## 复算与交付边界

本目录提供ownership_probe.py、DexOwnership.java、finish_ownership.py和固定解析器。命令见METHODS/REPRODUCE.md。VERIFICATION.json、OUTPUT-SHA256.json与SEAL-RECEIPT.json为最终封印依据；完整APK/DEX/SO/metadata、原字节、泛型/指令、前像hash必须重比后才封印。旧证据只核验固定的被引用成员与其封存manifest；不把未重读的旧目录全量说成重新审计。COMMANDS.json记录脚本实际发起的Java编译/提取及失败输出，非所有交互式PowerShell命令的完整转录。

未使用设备、网络下载/云上传、新会话/子代理、Git index/提交、生产/旧封存写入、单元测试或应用/native执行。静态证据交付不等于运行验收，07/08/12的真实消费、空清理效果和渲染新鲜度仍待独立被动观测。
