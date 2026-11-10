# SR 页路由阶段结论

静态只读分析中，尚未证明实际缺陷或现场触发因果，未实施修复。

最短入口（路径均相对项目根）：

1. `target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity$12.smali` 的 `showFaultCard(ZZ)V` 将原布尔值投递 UI；其 lambda 调 `MainActivity.access$1300`，桥到 `MainActivity.smali:1783 updateFaultState(ZZ)V`。EP32 显示故障状态会按大小布局和既有视图 visibility 选择 index 1 或 2，调用 `CardScrollLayout.setOverridePage(index,true)`。故障清除存在按当前页/lastPage 条件返回的 `setOverridePage(lastPage,false)`（2073）；不能概括为没有恢复分支。条件是否走过仍未知。
2. `target/decoded/smali_classes3/com/hozonauto/sr/util/SrCardSwitcher.smali` 的 `closeFaultCard` 按实际 property/area/value 计算告警/PDC位；listener 非空才调 `onSrCardSwitch(Z)`。`MainActivity$10.smali:220` 投递主线程；其 lambda 在 `hasFault=false` 后，EP32 按布局/视图状态选 index 0 或 1，再在196调用 `setOverridePage(index,true)`。存在故障时不会经该回调抢走故障卡。未证明某个实际事件触发了18:54布局。
3. `target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali:3545` 的选页入口先记录请求；非force且用户移过页或已在目标页时返回。实际切页会停止旧滚动、请求布局、保存lastPage、写override/current。onLayout消费override按宽度布局；普通requestLayout不等于Surface位置事务已生效。

这些业务入口在当前生产与V215既有构建输入摘要中对应；MainActivity/$10/$12等文本相同，CardScroll新增诊断需要继续逐方法比较，不能把诊断当修复或运行证据。

18:54只证明父卡片left=-582与SF一致离屏。15:36父卡片left=0而SF=-582的失配仍独立成立；用户当前为正常桌面，不能把`fault_root_layout`名称解释成已确认的错误页，也未证明内部场景绘制正常。

继续核对：故障聚合及定时/忽略退出、尺寸变化及用户选页其他入口、turn_diag/V218 position可关联范围；最终报告另给需要驻车和明确设备写授权的恢复验收流程。本阶段无设备、Git、构建或生产写入。
