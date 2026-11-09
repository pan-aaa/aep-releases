# Spec（规格）

发现0项，无阻碍。片头分支仅在status为空、有效timed文档且index<0时生效；LyricDocument.parse拒空文档，indexAt在首时刻前返回-1。setStatus清帧并return false，绘制状态后立即返回，不执行HOST_PRESENT、VIEW_DRAW或frameDrawn成功回执，不提前取未来行。

元数据复用现有布局，nextChangeDelay调度未改；暂停不推进、恢复/seek重算索引，空行仍走原回退，切歌/切源/销毁仍clear/dispose。失败分类逐条等价，原厂保留observed再加细分、外部只换调用点；匹配/阈值/请求/超时/缓存/重试均无diff。五项View继承成员已用真实SDK独立核实。

未验：大小卡/主题/片头像素、实车生命周期、晚到回调、运行时链接与长期负载。匿名源严格身份保证、metadata字段诊断和宽泛network分类语义不在本候选解决范围。
