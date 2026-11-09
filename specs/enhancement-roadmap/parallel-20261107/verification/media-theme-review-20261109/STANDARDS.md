# Standards（规范）

结论：0 项阻断，0 项需要跟进的规范发现。

固定点为 `patches/theme-next-20261109/before/target/java/` 中两份接收前源码，逐 hunk 对比最终生产源码，完整 diff 见 `TWO-JAVA.diff`。按主线要求在现有 builder 会话串行执行两条审查轴，不创建代理；不以 Git HEAD 替代指定基线。

规范来源为 `specs/enhancement-roadmap/spec.md` 的基线、歌词生命周期及测试决策，以及 app-enhance 的 Java 权威中央生成约束。当前工程与审查路径未发现额外 AGENTS/CODING_STANDARDS/CONTRIBUTING 文件。Fowler 坏味道基线已逐项考虑，未发现值得单列的问题。

改动限于 SmallLyricView 配色入口和 LyricHost 已有生命周期接缝。setter 保持包内可见，保留原构造器签名；没有新增反射、资源名、监听、轮询或运行时依赖。构造期和 preDraw 分别同步颜色属于不同生命周期入口，两行调用清楚表达目的，无需为此增加抽象。

源代码通过同一中央生成形成 94 类，安装输出逐类与生成报告摘要相符，组合 102 类的 ABI/汇编报告通过。核对这些既有静态结果及其输入，没有新增或运行单元测试。最终全量生产清单绑定于本次独立回执，未把生产文件重复加入 artifacts。
