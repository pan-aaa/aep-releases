# 失败/重入/所有权静态复核

这份自核不是独立审查、单元测试或运行调度证明。禁用代理/新聊天，候选交主线独立审查。

| 路径 | 已实现约束 | 保留边界 |
|---|---|---|
| 首次入口或初始化异常 | 所有宿主helper及Java公有业务入口捕获Throwable；无业务字段写；原方法寄存器不增 | 不能保证OOM时一定写出诊断 |
| 非UI入口 | Java先拒绝；Cardhelper也先isUiThread再读isMoving/页字段；callback有显式guard | 原业务入口是否被非UI调用不归本候选修复 |
| 找不到Surface/未attach | 在64节点/8深度搜索后写trigger+terminal并立即释放，无listener/重试 | 搜索截断/隐藏Surface不代表不存在 |
| 两次已有preDraw | 一次window最多两次取样，第二次finish；listener永远返回true | 不强迫绘制，不认定第二次已呈现 |
| 无preDraw | 一个1000ms清理Runnable，只撤listener并提交，不读View属性，不自投递 | 主线程阻塞时清理也会延后 |
| detach | 目标自身观察型attach listener与Carddetach hook均能finish；active先清空防重入 | 无native SurfaceControl代次信息 |
| listener安装中重入 | 每个安装动作后检查active代次，若已finish则撤销刚加的listener | 公共API内部抛错时有catch+清理，但未作运行故障注入 |
| 一次getter或权限拒绝 | partial snapshot保留，terminal记录失败；每field只做一次查找/访问探测，失败关闭；不持有原Rect | 从RT可变Rect逐分量读取仍有非原子风险，end_ns不证明一致性 |
| 重叠事件 | 同target最多1额外快照并计coalesced；异target计合并但不读/配对该对象 | 不是每个业务操作都记录；当前op只是诊断窗口 |
| 队列/速率/槽/4096耗尽 | 同一个SrStore tryLock/bucket/attempts，失败false；pending finally立即释放 | 没有可靠终止补报或独立保留 |
| writer晚执行/写失败 | 单payload pending阻止覆盖；worker finally调用release，release不读View或回投UI | writer被永久阻塞时payload保持8KiB，但不增长 |
| 进程预算 | 武装最多16、同owner2、同原16弱槽；最多16新entry | 启动后的早期正常事件可能耗尽，不能保证某次晚故障采到 |

8KiB指固定原始scalar payload，不含一个window/几个weak wrapper、原SR slot、可复用location/float数组、反射Field/字串与writer StringBuilder对象开销；这些分别有固定9字段/16操作/单pending界限。writer单行按1024个最长signed long及固定header计算低于32KiB，F10 envelope另由离线36KiB物理行约束容纳。格式化仅发生原writer，不在UI操作中做磁盘/JSON/字符串拼接。

合同收缩：最小候选没有offset聚合、holder callback、RT事件插槽、Surface generation或所有祖先完整matrix；变换仅保存目标和两个父层并显式truncated。缓存能力只读9字段，初次反射若被系统拒绝可全部unavailable。没有改变平台安全策略；不能因此声称根因已闭环。
