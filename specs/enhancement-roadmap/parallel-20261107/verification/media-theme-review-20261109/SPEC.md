# Spec（规格）

结论：0 项阻断，0 项需求缺失或范围扩展发现。

权威需求为主线最新委派：“当前高亮句=歌名色，其余=歌手色”“对两Java当前实际diff做规范/规格双轴快速复核”。本轮审查覆盖该最小颜色改动及最终生成链，不重新研究已暂缓的首次取词问题。

- 当前高亮行由 current Paint 绘制，其颜色直接采用 title.getCurrentTextColor()；相邻行由 normal Paint 绘制，采用 subtitle.getCurrentTextColor()。没有叠加额外透明度或保留独立资源取色。
- LyricHost 在创建 SmallLyricView 后、加入 overlay 前首次赋色，默认 Paint 色不会进入首帧。原厂与外部音源、大卡与小卡继续共用该入口。
- 已有 onPreDraw 先同步两色，再 render，随后 framework 进入绘制。实际色未变化直接返回；色变化才修改 Paint 并 invalidate，不产生稳定帧的持续自触发刷新。
- 原厂 HzTextView.onSkinUpdate() 最终调用 TextView.setTextColor(int)，颜色实际变化触发 invalidate。暂停时这条主题刷新不依赖歌词滚动计时；可见宿主的下一次 preDraw 能同步颜色。恢复可见及重建 host 也经过既有 preDraw 或构造期同步。
- dispose/rebind、歌词清理、空词回退、75px 小卡门槛、绘制几何与字号、进度和音源匹配均未被 Java diff 改动。没有新增 isShown() 对 overlay 的误门控。

framework 时序引用本地 Android SDK 36.1 源码，精确节选和原文件摘要见 evidence/sdk36.1 与 FRAMEWORK-SOURCES.json。车机厂商 framework 尚未提取；本结论是静态实现符合要求，不宣称实车日夜切换像素已验收。
