# 环境对象消费者静态接收

2026-11-09，接续工单07/12。主线[接收脚本](../evidence/receive-unity-env-20261109.py)实际退出0，[收据](../evidence/unity-env-20261109-receipt.json)核对139项原字节封存、35个Java字段键和36个当前来源，均匹配。来源[完整报告](../parallel-20261107/geometry-lcc/unity-env-consumer-20261108/RESULT.md)保留原命令非零退出及共享地图双快照，旧交付未重写。

静态链已从对象监听、最新一份缓存、环境反射转换，追到GetNNPLine、NNP_Line.DrawNppLine和LineRenderer.SetPosition。GetNNPLine正常返回64点，映射为`(-n_y, n_z, n_x)`；物理单位、来源坐标系和实际场景运行仍未证实。现有Java已具备这35个字段及三组64长度数组，因此字段和传输所需生产diff为0。

不能把diff=0写成清空/隐藏正常：消费者存在全零输入过滤后取空列表首点，以及ACC保留15点后访问索引15的条件越界路径。是否进入绘制、异常覆盖范围、旧点是否清除及增强是否新增触发条件仍需后续证据，不能直接改变长度、填NaN或猜缺口编码。原几何会话已接续新目录unity-empty-line-boundary-20261109，对比OEM/V211/当前Java和显示门控；原厂SO保持。

序列化资源证明SP_Pilot引用ADAS.PILOT，未证明该场景在实车实际加载。消息入缓存及桥调用返回不等于本帧渲染成功。工单07/12及蓝绿灯共存保持开放，本次研究不改生产，不为报告重建APK。
