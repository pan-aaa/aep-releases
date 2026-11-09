# 静态根因与修复对应

已证实的实现缺口：旧 SmallLyricView 的两支 Paint 独立缓存 lyric_current_text_color/lyric_normal_text_color，初始化、attach、configuration 回调才重取色；LyricHost.render/preDraw 不从原厂标题或歌手同步当前颜色。它与同卡 HzTextView 的主题更新链分离，独立歌词资源的色值也不等同于本次用户指定的标题/歌手颜色。

XML 两个锚点分别使用 neutral_color_icon_primary 和 neutral_color_text_secondary。HzTextView.onConfigurationChanged 调用 HzViewHelper.applyConfig；实际 onSkinUpdate 经 ContextCompat.getColor 后调用 TextView.setTextColor。修复直接读取这两个已解析的当前文字颜色，将原厂主题与状态色作为唯一颜色来源。

根因边界：已有 lyric_* 资源及 public ID，不能归因为资源缺失或已触发硬编码回退；没有本次实车配置、回调和像素证据，不能断言当时唯一运行根因。静态缺口已由两 Java 改动补齐，实车主题切换效果仍待验收。这不重启用户已暂缓的取词延迟调查。
