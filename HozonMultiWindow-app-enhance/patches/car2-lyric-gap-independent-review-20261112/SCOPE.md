# 车2合法空行与纵向过渡：独立审查范围

2026-11-12。候选目标为 `patches/car2-lyric-gap-implementation-20261112/`；正式判定须等待作者最终封存及固定摘要。本目录是全新独立审查目录，不修改生产、作者或旧审封存。沿用既存单reviewer、规范/规格两轴的明确委派，不新增代理。

固定计划：`patches/car2-lyric-gap-followup-plan-root-20261112/PLAN.md`，SHA256 `5de3620392566eb403a8f3a5526d6bf1620a8ef519b113a51b20877c2d0c220c`。

已接收Owner生产审查SEAL保持不变：`1bf931fc4ee17fc783becff51f4cfc469f10ac2cb9256e152ade58e479656664`。其接收结论只覆盖Owner集成，不作为本候选或整版发行批准。

Standards轴检查：独占候选及生产基线；最终编译源与实际字节一致；真实SDK/宿主ABI、API28与严格回读收据；有界数据结构、回调调度及旧导出兼容；匿名v8字段/预算/号段与Owner v7及搜索v6相容；失败尝试完整保留，不以旧成功验证新字节。

Spec轴检查：原时间戳与索引保留、timed空行最近非空邻句及中心无假高亮；前奏、尾部、无文档和失效状态；内部/外部两条调用路径及rest回执不得调用真实唱词frameDrawn；request/document/selection/Track身份隔离；暂停/seek/后退/切源/换请求/同文本换身份/几何变化取消旧状态；仅同身份可信连续前进180ms过渡；过渡中再次换行从当前画面位置衔接；最多原可见窗口、单一可取消32ms调度；隐藏、detach、clear、dispose取消。

车1搜词分析只作分界资料：`patches/strict-app-owner-mainline-20261112/CAR1-ANALYSIS.json`，读取时SHA256 `cfea6d8a86e335d89097ac07f5251c7f895dd14d796aec7cd4801080a6ab9c92`。两候选合格导致的歧义、题名不符、搜索为空不归入本渲染候选。3574字节NUL原始证据保持，根因仍未证，不放宽strict exporter或猜补歌词。

不运行应用、单元测试、合成歌词/事件、设备或网络操作，不重跑完整包。静态接收仍不证明实际像素流畅、自然实车问题消失或v8正向落盘；最终主线融合、整版验证、冻结及唯一builder构建另行完成。
