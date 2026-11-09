# V212 主题色修复主线双轴复核

固定点为此次修复前的 media-next/REVIEW-RECEIPT.json 全量已批准输入，最终累计发行仍按原 release-plan 的历史基线。用户指定当前高亮句=歌名色，其余=歌手色，快速修复并出包。

规范轴：两份 Java 权威源改动，受控生成94功能类。无宿主修改、独立主题监听、额外轮询、反射或依赖。新增颜色 setter 先比较画笔的完整 ARGB，相同即返回，变化才写入和 invalidate。沿用既有 root preDraw 生命周期与 dispose 移除监听。保持全部布局、字号、播放计时、切歌切源、匹配规则、诊断队列和释放机制。

规格轴：LyricHost 创建 overlay 后立即传入 title/subtitle 当前解析色；每次现有 preDraw 在 render 前更新。SmallLyricView 原绘制逻辑 delta==0 使用 current，其余使用 normal，因此完整使用用户指定两种颜色，不额外修改 alpha。HzTextView.onSkinUpdate 调用 setTextColor，原控件颜色变化会触发绘制，即使暂停也可经过 preDraw；不依赖下一条歌词事件或只依赖 configuration 回调。无歌词清理与恢复路径保持。

静态确认不代替运行：最终包的主题切换、暂停、大小卡及所有音源像素效果仍待实车验收。完整SDK/OEM ABI、隔离汇编和累计精确发行合同结果以 production-verification.json 为准；独立审查结果另由原出包会话提供并绑定全量输入。未新增或运行单元测试。
