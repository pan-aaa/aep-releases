# 每个入口的 Card 操作数可用性

本表来自固定宿主 smali、Java 源码和本轮实际 D8/汇编回读；不是运行采样结果。全部入口与 Throwable 处理逻辑逐字保留原候选，唯一实现改动是 sample 内槽3..6的赋值门控。完整方法/行号索引见 `evidence/encoded-method-index.json`，实际采样方法见 `evidence/encoded-sample.smali.txt`。

| 阶段 / 入口 | 操作数的实际来源 | r2 槽3/4/5/6 | 失败或跳过 |
|---|---|---|---|
| 1 page_applied | CardScrollLayout.setOverridePage 写 currentPage 后，经 sPositionRequest→sPosition→card；依次读 currentPage、overridePage、isMoving()、可选 mFlingRunnable.isFinished() | 页码原值/override原值/移动0或1/finished0或1；无 scroller 则槽6缺失 | 非UI先返回；宿主读值或调用抛 Throwable 时 helper 捕获并返回，不补一条占位样本 |
| 2 fling_terminal | FlingRunnable.run 原 requestLayout 返回后，sPositionTerminal→Card.sPosition(2) | 同上；所有值是本次宿主读取，页码 -1 合法 | 同上 |
| 3 layout_return | Card.onLayout 正常返回，sPositionLayout→sPosition(3)；Java 仅在已有武装窗口内捕获一次 | 同上 | 未武装、pending、异目标或已捕获时按原控制流返回，不推造本阶段数值 |
| 4 surface_show_return | UnityViewHelper 原 SurfaceView.setVisibility 返回后→show→observe | 四槽均保持 Long.MIN_VALUE；此入口未读取 Card 字段 | Java guarded entry 捕获 Throwable 后尝试 failActive；不把内部 -1 占位写成读数 |
| 5 size_animation_end | 原 ThemeConstraintLayout$9/$11.onAnimationEnd→sPositionEnd→animationEnd→observe | 四槽均保持 Long.MIN_VALUE | 同上 |
| 6 predraw_first | Window.onPreDraw 第一次→sample(stage6) | 四槽均保持 Long.MIN_VALUE | 非UI不读View；异常转 failActive；无历史 Card 值回填 |
| 7 predraw_second | 同一 Window 第二次已有 preDraw→sample(stage7)，随后 finish | 四槽均保持 Long.MIN_VALUE | 同上 |
| 8 terminal | finish 先以 Long.MIN_VALUE 填满新行，再写时钟、stage、reason等；不调用sample，不读取Card操作数 | 四槽均保持 Long.MIN_VALUE | detach、超时、capture_failed、无Surface或未attach、post拒绝沿原reason路径；清理操作分别隔离Throwable |

`sPosition` 宿主参数仍是五个 int（stage/page/override/moving/finished），调用仍是 `card(View,View,IIIII)`，寄存器和所有宿主字节不变。内部 finished=-1 的含义仅由其布尔域与宿主无 scroller 分支界定：正常 isFinished()Z 只能产生0或1。sample 仅接受这两个值写入槽6，其他值保持缺失。current_page 和 override_page 没有 sentinel 判定，直接 int→long 符号扩展，真实 -1 不丢失。

sample 在读取任何 View getter 前已将整行填为 Long.MIN_VALUE。Card 操作数成功写入后，后续 getter 如抛出，保留的操作数就是已读取的前缀；其余未赋值槽保持缺失，capture_end_ns缺失，导出complete=false。failActive不回填操作数，terminal也不复制前一行。宿主读值阶段若已抛出，则不会进入card/sample，不能声称已产生一条带缺值的捕获记录。

序列化保持原 `StringBuilder.append(long)`，将 Long.MIN_VALUE 原样写入payload；离线 `scalars=[None if x == MISSING else x for x in row]` 只将该值转null。原writer、独立导出器及IO模块均逐字节未改，未全局转换 -1。没有伪造运行行验证此链；证据是精确源码、实际编译/编码及既有CLI检查。

实际回读 sample 的顺序为：Long.MIN_VALUE→Arrays.fill；stage寄存器小于1或大于3跳过Card块；page/override/moving逐一int-to-long；finished为0或1才进入槽6写入；其他情况汇合到普通几何字段。`audit_r2.py` 将这些实际指令与本轮构建源码摘要、未改reader及稳定组合回读绑定。
