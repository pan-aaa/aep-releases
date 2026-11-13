# V224 入口资源环境最小候选

范围由root本轮明确授权：保留 `scripts/build_release.py` 原 JAVA_TOOL_OPTIONS 的全部内容，只在该属性字符串末尾追加一次 ` -Xms32m -Xmx512m`。候选位于 `candidate/scripts/build_release.py`，精确前像位于 `before/scripts/build_release.py`。生产入口未写入；本候选不可直接当发行入口运行，仍需root接收、独审并纳入新生产冻结。

原 V223 第二DEX的JVM初始化native mmap失败证据，以及同成品资源环境续验成功，已在上一级READINESS固定。本补丁把同一个已成功使用的资源限制纳入下一次完整入口，避免外层JAVA_TOOL_OPTIONS被入口重新赋值覆盖。

静态传播链：入口env.update建立含原scratch属性/UTF-8/UsePerfData和新增heap限制的环境；工具版本探测、build_aep和最终verify_release三个subprocess.run均显式env=env。invocation.environment记录同一env值。build_aep.run_logged没有env参数，因此其apktool、签名、check_apk等子进程继承这个有效环境；aep_runtime.run也不覆盖env，最终DEX helper继承它。verify_release先把invocation.environment逐项还原到os.environ，再创建DexTools并遍历全部最终/1857基线DEX。

`verify_static.py`只读比较字节/AST并编译候选语法，不import或执行入口：反向删除唯一字符串后缀后，候选AST与原AST完全相同；源码也必须精确等于唯一原字节替换。构建/核验命令、断言、白名单、累计基线、身份/签名检查、产物保护和错误/退出码处理因其余字节不变而保持。原已有errors=replace日志展示路径保持原状，没有新加解码宽松或吞错路径。

CONTRACT固定精确前像/候选摘要，以及原verify_release、build_aep、aep_runtime三个依赖的快照/摘要；静态检查同时要求live生产仍等于这些前像。候选编译不生成pyc。不运行单元测试、不启动Java、构建、发行核验、旧冻结或设备操作。

限制：512MiB最大堆已在V223原最终核验/相邻比较获接收；尚未以这个全入口候选完成真实apktool等完整阶段，因此不能预称新版本构建成功。未来若出现真实资源失败，应保留原始输出与真实退出码，由root按证据处理。作者/增强ID/既有激活码、车型及所有业务变更均不属于本差异。

root接收后应先核对生产脚本与before逐字节一致，再精确应用candidate后像，并把新入口SHA和此候选封存/独审SHA加入新整版审查、环境合同及冻结。没有已审业务融合、新元数据、新冻结和一次构建授权时，不启动完整构建；此资源补丁不构成无变化业务包的理由。
