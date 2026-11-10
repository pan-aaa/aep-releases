# smali 修改与审查

## 实施前

定位准确的类、方法描述符和全部调用点，确认静态或实例方法、字段类型、继承、Android 与 OEM ABI，以及 DEX 分区。读取完整方法和初始化、恢复、销毁、异常路径。不同目标即使类名相同，资源 ID 和方法签名也可能不同，需要逐目标审查。

## 修改规则

- 作者 Java 生成的类修改源代码后重新生成，并审查全部 smali 差异；宿主 smali 直接按方法维护。预编译 RuntimeInjector 保持原样，不加入作者业务。
- 替换前后检查精确原文与命中次数，按方法上下文定位，不做全文件常量替换。
- `.locals` 只计局部寄存器，`.registers` 计局部和参数。实例方法包含 p0 接收者，long 和 double 占两格。增大寄存器数会移动以 v 编号使用的参数，须检查参数别名，不能只调整数字。
- 普通 invoke 最多使用 5 个寄存器字，每个编号须符合指令位宽，wide 参数计两字。超过范围时，用正确的 move、move-object 或 move-wide 的 /from16、/16 形式搬移，再使用连续的 invoke-range。Java 参数个数不等于寄存器字数。
- move-result、move-result-object 和 move-result-wide 必须紧邻对应调用，类型与返回值一致；void 调用后不接 move-result。move-exception 保持在 handler 的合法开头，不被插入代码破坏。
- 保留标签、分支、switch、payload、返回类型和 try/catch 区间。新增初始化不放入可能吞异常后继续业务的范围，也不能被已有分支跳过。
- 核对 invoke-static、invoke-virtual、invoke-interface 和 invoke-super 的接收者、描述符与声明。沿实际继承链检查 super 是否已执行业务，不套用另一目标的父类。
- 不删除断言、吞掉失败、提前返回成功或伪造车辆数据。保留共享行为的原入口、缓存和清理，资源、SDK、JNI 和 ABI 与实际目标匹配。

## 修改后检查

1. 审查类、DEX、资源和调用差异，核对无关生成变化。
2. 用唯一入口回编译、对齐、签名、验签。
3. 从最终签名 APK 的全部 DEX 重新提取，核对调用双方的描述符、重复或缺失类、运行库和原业务，不用 target/build 替代。
4. 递归收集本次 Java 编译产生的全部预期 `.class`，包括内部类，确认 D8 输出，不用旧 DEX 代替生成结果。
5. 与 OEM 和上一发行比较，只忽略已解释的非执行调试信息或签名等差异。生成 smali 与 apktool 输出的寄存器、标签表示不同时，对生成 DEX 和最终 APK DEX 使用相同 JAR、API、opcodes 和 BaksmaliOptions 做一致化重提取，仍检查指令、寄存器、分支和异常表。
6. 按功能验证原启动、默认值、保存、重建、缓存、无效数据、Binder 与进程生命周期、错误和释放；未执行的场景注明未验证。

## 运行库接入

`libaep.so` 和 `RuntimeInjector.smali` 共同组成应用增强运行包必需的运行时注入库，免费包和需激活包都要接入。skill 提供 `assets/runtime/manifest.json`、ARM64 预编译库和 `com/netamade/aep/RuntimeInjector.smali`。在原入口调用：

```smali
invoke-static {p1}, Lcom/netamade/aep/RuntimeInjector;->initialize(Landroid/content/Context;)V
```

这里的 p1 必须实际为 Context。宿主调用 RuntimeInjector 的 initialize，由它调用 nativeInitialize，不直接调用 private native 方法。业务增强和日志标记由作者代码实现，运行库不代替这些功能。

ROOT 仅挂载 APK 不会重新解析 PackageManager 缓存中的 ApplicationName、组件、queries 和 nativeLibraryDir。原包有自定义 Application 时，复用原已注册类的最早 attach，在必要 framework 初始化之后、原业务之前接入，覆盖主进程和辅助进程。原包没有自定义 Application 时，逐项接入原 Activity、Service、Provider 等全部实际入口，新增 Manifest ApplicationName 不能代替这些接线。

Provider 的 onCreate 可能在 attachInfo 内部触发，并早于 Application.onCreate。审查原 `attachInfo(Context,ProviderInfo)` 和继承链，在原业务执行前接入，不能套用 Activity 的 super 调用或只检查主页面。当前工具接受以下入口形式：

- `attachBaseContext(Context)V`：在直接 framework 父类的 super 调用后紧接 initialize(p1)，没有前置业务或分支。存在自定义父类时，沿继承链找到实际最早的 framework 基类，指定真实入口。
- `attachInfo(Context,ProviderInfo)V`：首条指令为 initialize(p1)，位于 super 和 Provider 业务之前。下例只适用于实际父类为 ContentProvider、且原来没有覆盖 attachInfo 的目标；已有方法保留原业务。
- `onCreate()V`：首条指令为 initialize(p0)，或紧接 framework super。仅适用于 p0 实际为 Context、且已审查确认此前未执行业务的目标。Provider 的 onCreate()Z 不适用，Application.onCreate 也不能替代已经执行的 Provider 入口。

```smali
.method public attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V
    .locals 0
    invoke-static {p1}, Lcom/netamade/aep/RuntimeInjector;->initialize(Landroid/content/Context;)V
    invoke-super {p0, p1, p2}, Landroid/content/ContentProvider;->attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V
    return-void
.end method
```

对应参数为 `--runtime-entry 'Lpkg/OriginalProvider;->attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V'`，最终独立检查用相同描述符的 `--entry`。其它入口签名或前缀不被工具接受时停止该目标交付，不能少报entry、提前成功返回或放宽检查。

原 Manifest 的 application 需设置 `extractNativeLibs=false`。运行库按当前进程 ABI 从 `ApplicationInfo.sourceDir!/lib/<ABI>/libaep.so` 加载，不使用缓存的 nativeLibraryDir、公共目录或外部 shell 库。库条目采用 ZIP_STORED，ZIP 数据偏移和 ELF LOAD 均满足 16 KB 对齐。skill 仅附带 arm64-v8a，原件含其他 ABI 时暂停，不删除原库。使用 `assets/entrypoints-template.json` 建立入口审查矩阵，核对全部实际组件、process、Direct Boot 和 persistent 属性。

完整构建入口 `build_aep.py` 在工作副本中安装运行库，不修改原 decoded 目录；运行库调用须预先手工接入。分步集成时可显式安装和检查：

```text
python3 <skill>/scripts/install_runtime.py --decoded target/decoded --smali-dir smali --abi arm64-v8a
python3 <skill>/scripts/check_apk.py --apk out/<build-id>.apk --entry 'Lpkg/OriginalClass;->attachBaseContext(Landroid/content/Context;)V' --apktool-jar <apktool_2.12.1.jar> --result .work/<build-id>-apk-check.json

```

`--entry` 可重复。最终检查覆盖全部 DEX、指定入口、运行库文件、ZIP、ELF 和签名，但不会自动发现遗漏的业务入口，也不能证明目标进程实际运行。入口覆盖由作者审查，不通过删除检查或缩减目标来处理失败。
