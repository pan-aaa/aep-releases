# 主线诊断增量接收与联合出包交件

2026-12-12，host `local`。交件会话 `63ef87d1-9c6e-4bf8-9bb8-6e09649bf6d8`；音乐及最终装配主线 `b8b3ed04-dee9-4eb0-8bb7-1c6a0f925fdc`。用户授权本次不做影响审计、测试或构建，仅合入诊断增量，待音乐修复后由主线统一出包。原根 `E:/muwindown`，分支 `main`，合入父提交 `b13b6999fe8d5623576aa6dee88f3cf26cf3d0d1`。本文件随五路径提交交付，实际提交SHA由交件消息及Git历史取得，不预填未来SHA。

## 唯一合入范围

- `HozonMultiWindow-app-enhance/src/sr/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java`
- `HozonMultiWindow-app-enhance/scripts/offline_turn_export.py`
- `HozonMultiWindow-app-enhance/scripts/oem_callback_diagnostics.py`
- `HozonMultiWindow-app-enhance/docs/turn-diagnostics-reading.md`
- `specs/l121-ego-light-sr-recovery/MAINLINE-DIAGNOSTICS.md`

前四路径在本次写入前没有未提交差异，第三路径原不存在，Git index为空。原根其余既有M/D不认领、不暂存、不清理。本次不合入整个隔离分支及其旧基线，不写EgoLight核心、公共清单、正式target、active binding或双版decoded。

前三个既存文件的写前原字节SHA256分别为：TurnDiagnostics `6cfb581fd89d56fede79a8500c90c8bb6c1d46c634fea075c5840a092dd3bb3e`，exporter `bf382b0e497baee0f46d386ae43b80b01996a869f2bfeac49d2c29136c89b34a`，读取说明 `f68bf682c44775e7c7a3be38bd8930eb1d936891a881f844842b3d044a642ef0`。以下摘要默认原文件字节，不与Git换行归一化后的blob摘要混算。

## 诊断覆盖与主线保留

新增消费入口为 `TurnDiagnostics.oemEvent(int, CarPropertyValue, int)`，仅接收既有属性白名单和五种阶段；记录property、area、status、源timestamp、原值类型及受限标量/数字字符串。任意对象和任意文本不序列化。保留异常隔离、有限队列、重复抑制、共享预算及OEM子预算；它不是无损录制，不凭缺行证明信号不存在或转向结束。

| stage参数 | turn_diag阶段 | 可观察边界 |
| --- | --- | --- |
| 1 | `oem_callback_map` | 原mPropIdMap判断结果 |
| 2 | `oem_callback_value_change` | 原isValueChange判断结果 |
| 3 | `oem_callback_rate_drop` | 原厂自身限流拒绝路径 |
| 4 | `oem_callback_executor_attempt` | 调用execute之前 |
| 5 | `oem_callback_executor_return` | execute正常返回之后，不是Runnable完成/Unity消费ACK |

主线四处 `RoadTestLog.ssLogcatCountersBeforeDispatch()` 调用及 `sinkCounters` 输出全部保留，不用隔离分支的旧ABI fallback覆盖。导出器在同一路径有限合并两种严格schema：主线 `before_dispatch/non_atomic` 八个sink字段保持数值快照；候选 `not_exposed_by_abi/not_available` 九字段要求两个system计数为unknown且available=false。历史F10旧计数仍单独解释，不能包装成logcat健康。完整单片 `MWEnhance/module=sr/event=turn_diag`可解析，未重组多片拒收；`rendered/audio/side_view`仍unknown，不自动推断因果。

本次保留主线helper的合并组合与隔离候选不完全相同；旧fixture及ABI回执不覆盖此组合。本轮遵授权没有新增或重跑测试、产品编译、构建、设备、安装、推送或影响审计。

## 双版宿主交件

隔离工作树绝对根 `W = C:/Users/W/.t3/worktrees/muwindown/plan-l121-ego-light-sr-recovery-20261211`。以下 `W/` 是此精确绝对路径的简写，不是原根或生产target。

| 版本 | 原厂回调前像绝对路径 | bytes / SHA256 |
| --- | --- | --- |
| L1.2.1 | `C:/Users/W/.t3/worktrees/muwindown/plan-l121-ego-light-sr-recovery-20261211/HozonMultiWindow-app-enhance/.work/ego-light-sr-20261212/oem-probe-verify-20261212/121-callbacks/com/hozonauto/adas/IntelligenceDrivingManager$4.smali` | 6648 / `4b05584830253eae70abe64fba9c3dbc12a57c7d36c9191d33b85c0436c9394a` |
| L1.3.1 | `C:/Users/W/.t3/worktrees/muwindown/plan-l121-ego-light-sr-recovery-20261211/HozonMultiWindow-app-enhance/.work/ego-light-sr-20261212/oem-probe-verify-20261212/131-classes2-callbacks/com/hozonauto/adas/IntelligenceDrivingManager$4.smali` | 6524 / `fba118e418aaf36ef58af0c9dfe495847eb8e74873c43698b53ddb40e1ed266c` |

| 版本 | 五点hook候选绝对路径 | bytes / SHA256 |
| --- | --- | --- |
| L1.2.1 | `C:/Users/W/.t3/worktrees/muwindown/plan-l121-ego-light-sr-recovery-20261211/HozonMultiWindow-app-enhance/.work/ego-light-continue-20261212/oem-callback-refresh-r1/121/IntelligenceDrivingManager$4.smali` | 8830 / `d8519194f336104da61d4cb221b55a466395881a53adaa988c10a504328b9315` |
| L1.3.1 | `C:/Users/W/.t3/worktrees/muwindown/plan-l121-ego-light-sr-recovery-20261211/HozonMultiWindow-app-enhance/.work/ego-light-continue-20261212/oem-callback-refresh-r1/131/IntelligenceDrivingManager$4.smali` | 8706 / `a209a124d5560baa55c4bc63d5265968ca1b13cd5cef61406dab4db85fed6fe9` |

这些前像来自各自候选APK的有限DEX读取，不等于将来待出包的当前宿主。候选121 APK为 `2cdda2590ada935e74af062f1ed2130f3a383b2f52e4d55337bf14723ce9e464`，回调来源classes.dex；131 APK为 `b0c274df5fa0de10bda72ae791f0fdb1c871cc034e9999ec9781d34f2fd35f4d`，回调来源classes2.dex。各自记录此前声明未安装/未车验，本次没有重新观察车端身份。

生成器 `scripts/oem_callback_diagnostics.py` 原字节6074 bytes，SHA256 `42521cd98cb91e1da7f6d2d3db6cb1214e67e000e20164982f2f4f20bf20675c`；输入SHA、类/方法、寄存器框架、五锚点唯一性及重复应用均失败关闭，只写新副本。正式装配由音乐主线按当前各版宿主接收，不能直接整类覆盖或把本文件当安装许可。

### 独立可应用的方法补丁

以下两个独立原件保留正确unified diff语法及空白上下文标记；只作用于各自所列前像的方法。它们位于隔离工作树，不在本次main提交写集中，也未应用至正式target。主线后续仅在接受当前宿主前像后消费。

- L1.2.1：`C:/Users/W/.t3/worktrees/muwindown/plan-l121-ego-light-sr-recovery-20261211/HozonMultiWindow-app-enhance/.work/ego-light-continue-20261212/121-onChangeEvent.patch`，3557 bytes，SHA256 `44c57167a47dd2316552eec7a8f69a9d0ffadfdddc584717a60f891477db3ca9`。
- L1.3.1：`C:/Users/W/.t3/worktrees/muwindown/plan-l121-ego-light-sr-recovery-20261211/HozonMultiWindow-app-enhance/.work/ego-light-continue-20261212/131-onChangeEvent.patch`，3557 bytes，SHA256 `bb26f56b8d21bd5391ba29fe19f114a249f08ae52d592acf4f94dab60ab87174`。

### L1.2.1差异展示（非应用源）

仅变更 `IntelligenceDrivingManager$4.onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V`。下面仅展示已列前像的差异，保留其余方法和所有原厂分支。展示按LF且省略空白上下文的单空格标记，不是可直接应用的补丁；应用来源只认上列独立patch原件。前像/候选原字节pin按各自实际换行计算，不声称从展示文本强制换行后仍有同一原字节摘要。

```text
--- a/IntelligenceDrivingManager$4.smali
+++ b/IntelligenceDrivingManager$4.smali
@@ -36,7 +36,7 @@

 # virtual methods
 .method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
-    .registers 8
+    .registers 9

     if-nez p1, :cond_3

@@ -61,6 +61,16 @@
     invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

     move-result v0
+:try_start_oem_map
+    const/4 v1, 0x1
+    move v2, v0
+    invoke-static {v1, p1, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_map
+.catch Ljava/lang/Throwable; {:try_start_oem_map .. :try_end_oem_map} :catch_oem_map
+    goto :after_oem_map
+:catch_oem_map
+    move-exception v2
+:after_oem_map

     if-nez v0, :cond_18

@@ -79,6 +89,16 @@
     invoke-virtual {v0, p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isValueChange(Landroid/car/hardware/CarPropertyValue;)Z

     move-result v0
+:try_start_oem_change
+    const/4 v1, 0x2
+    move v2, v0
+    invoke-static {v1, p1, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_change
+.catch Ljava/lang/Throwable; {:try_start_oem_change .. :try_end_oem_change} :catch_oem_change
+    goto :after_oem_change
+:catch_oem_change
+    move-exception v2
+:after_oem_change

     if-nez v0, :cond_28

@@ -130,6 +150,16 @@

     if-gez v2, :cond_54

+:try_start_oem_rate
+    const/4 v1, 0x3
+    const/4 v2, 0x1
+    invoke-static {v1, p1, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_rate
+.catch Ljava/lang/Throwable; {:try_start_oem_rate .. :try_end_oem_rate} :catch_oem_rate
+    goto :after_oem_rate
+:catch_oem_rate
+    move-exception v2
+:after_oem_rate
     return-void

     .line 420
@@ -145,6 +175,7 @@
     iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

     invoke-direct {v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;Landroid/car/hardware/CarPropertyValue;)V
+    move-object v6, p1

     .line 423
     iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;
@@ -178,7 +209,27 @@

     move-result-object p1

+    :try_start_oem_executor_attempt
+    const/4 v1, 0x4
+    const/4 v2, 0x1
+    invoke-static {v1, v6, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_executor_attempt
+.catch Ljava/lang/Throwable; {:try_start_oem_executor_attempt .. :try_end_oem_executor_attempt} :catch_oem_executor_attempt
+    goto :after_oem_executor_attempt
+:catch_oem_executor_attempt
+    move-exception v2
+:after_oem_executor_attempt
     invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
+:try_start_oem_executor_return
+    const/4 v1, 0x5
+    const/4 v2, 0x1
+    invoke-static {v1, v6, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_executor_return
+.catch Ljava/lang/Throwable; {:try_start_oem_executor_return .. :try_end_oem_executor_return} :catch_oem_executor_return
+    goto :after_oem_executor_return
+:catch_oem_executor_return
+    move-exception v2
+:after_oem_executor_return

     return-void
 .end method
```

### L1.3.1差异展示（非应用源）

同样仅展示本版上述方法的差异，不将121分支标签、行号或宿主身份外推到131。应用来源只认上列独立131 patch原件，不使用下面的空白简化展示。

```text
--- a/IntelligenceDrivingManager$4.smali
+++ b/IntelligenceDrivingManager$4.smali
@@ -36,7 +36,7 @@

 # virtual methods
 .method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
-    .registers 8
+    .registers 9

     if-nez p1, :cond_3

@@ -61,6 +61,16 @@
     invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

     move-result v0
+:try_start_oem_map
+    const/4 v1, 0x1
+    move v2, v0
+    invoke-static {v1, p1, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_map
+.catch Ljava/lang/Throwable; {:try_start_oem_map .. :try_end_oem_map} :catch_oem_map
+    goto :after_oem_map
+:catch_oem_map
+    move-exception v2
+:after_oem_map

     if-nez v0, :cond_18

@@ -77,6 +87,16 @@
     invoke-virtual {v0, p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isValueChange(Landroid/car/hardware/CarPropertyValue;)Z

     move-result v0
+:try_start_oem_change
+    const/4 v1, 0x2
+    move v2, v0
+    invoke-static {v1, p1, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_change
+.catch Ljava/lang/Throwable; {:try_start_oem_change .. :try_end_oem_change} :catch_oem_change
+    goto :after_oem_change
+:catch_oem_change
+    move-exception v2
+:after_oem_change

     if-nez v0, :cond_25

@@ -128,6 +148,16 @@

     if-gez v2, :cond_51

+:try_start_oem_rate
+    const/4 v1, 0x3
+    const/4 v2, 0x1
+    invoke-static {v1, p1, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_rate
+.catch Ljava/lang/Throwable; {:try_start_oem_rate .. :try_end_oem_rate} :catch_oem_rate
+    goto :after_oem_rate
+:catch_oem_rate
+    move-exception v2
+:after_oem_rate
     return-void

     .line 421
@@ -143,6 +173,7 @@
     iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

     invoke-direct {v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;Landroid/car/hardware/CarPropertyValue;)V
+    move-object v6, p1

     .line 424
     iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;
@@ -176,7 +207,27 @@

     move-result-object p1

+    :try_start_oem_executor_attempt
+    const/4 v1, 0x4
+    const/4 v2, 0x1
+    invoke-static {v1, v6, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_executor_attempt
+.catch Ljava/lang/Throwable; {:try_start_oem_executor_attempt .. :try_end_oem_executor_attempt} :catch_oem_executor_attempt
+    goto :after_oem_executor_attempt
+:catch_oem_executor_attempt
+    move-exception v2
+:after_oem_executor_attempt
     invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
+:try_start_oem_executor_return
+    const/4 v1, 0x5
+    const/4 v2, 0x1
+    invoke-static {v1, v6, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V
+:try_end_oem_executor_return
+.catch Ljava/lang/Throwable; {:try_start_oem_executor_return .. :try_end_oem_executor_return} :catch_oem_executor_return
+    goto :after_oem_executor_return
+:catch_oem_executor_return
+    move-exception v2
+:after_oem_executor_return

     return-void
 .end method
```

## 原始离线回执及适用边界

以下均为既有隔离阶段原件，本轮只读，没有重跑。目录简写 `W` 同上。

- `W/HozonMultiWindow-app-enhance/.work/ego-light-continue-20261212/full-suite-final2/result.json`：16654 bytes，SHA256 `e12a42ff5175dcc99c8c1c3edb8c906a8f06aa7d85e943a2ff1056da8669b6ce`；31个child均0，范围仅JVM/fixture及脚本契约。相邻逐命令stdout/stderr保留。
- `W/HozonMultiWindow-app-enhance/.work/ego-light-continue-20261212/android-compat-final2/result.json`：23035 bytes，SHA256 `6a4b98c952fee8a9aba2ce0a781ae34912e0cf30f5638efd4c7d718be60ab6a2`；平台桩javac、真实logger ABI javac、D8三个child均0，runner0、passed、inputsUnchanged=true。其TurnDiagnostics输入为隔离fallback版本 `034e62629ce6d4f75eff90ca93503b2262b1ea9a8aa995624840f9d7747a8ac8`，不等于本次保留主线helper后的组合。
- `W/HozonMultiWindow-app-enhance/.work/ego-light-continue-20261212/host-assembly-r1/result.json`：4359 bytes，SHA256 `bb2acd27736be37a28a4a99f24b4daae93461a3b87208dc0fbe5e489afeb246c`；driver编译及两版单类汇编/反汇编五个child均0、runner0。此原始回执绑定旧 `final-host-candidates`：121为8850 bytes / `7136aab550d79c1665f35ba4901f888a5dab6a110192e868de998457ea319223`，131为8726 bytes / `04ee1804f834d039b1a88af955a79b835a99bee2256ed228846ffcb9efe13400`；不能冒充刷新副本的新回执。
- 刷新候选对应 `W/HozonMultiWindow-app-enhance/.work/ego-light-continue-20261212/host-assembly-refresh-r1/121.dex` 为3020 bytes / `a52c48a1e5081225b21621da1a84afad0af7bfbe0380f5c708f26a99c33e1d3e`，`131.dex` 为2900 bytes / `e829f5b217064e00d8cc038fa853e34cc20a4ed3a5c1cff1777eed28e76f7580`；对应 `121-readback/`、`131-readback/`保留实际反汇编。此前实施接续记录记载其汇编/回读均exit0；该刷新目录未保存独立result.json，本轮不补造子进程回执，也不以旧r1替代。上述均不是完整宿主ART/APK验证。

## 联合出包顺序与未完成边界

1. 本轮仅提交五路径诊断增量，交音乐主线实际读回接收。共享清单保持原样；不因合入宣称产品已装配。
2. 音乐修复完成后，由主线统一核各版当前宿主/DEX/profile/build输入，在其单写窗口接收五点hook与实际诊断类。前像变化时只重基对应方法，不整类覆盖，不复用旧active binding。
3. 后续产品构建及同件包检查由主线按其正式入口和冻结输入执行，本轮未执行。运行采集需核实际车端包身份、桌面PID及完整logcat buffer起止，保留原件和操作时点；设备操作另依授权，不为诊断主动控制驾驶或新增车辆订阅。
4. 智驾与转向输入契约、Unity独立附加层/逐侧apply-clear仍待闭合；没有启用灯效、指定RGB或新增配置。SR根因及修复继续等下次同次故障证据，SR未修不阻塞本诊断与音乐联合出包。

本次辅助只读定位曾误指不存在的RoadTestLog.java及原根tests目录，原始错误保留为查询失败，不计产品失败；`git diff --no-index`的退出1表示文件有差异，不是构建失败。首次五路径git add为0，cached --check为2，因本文补丁空白上下文行的单空格触发尾随空格，commit未执行；只修本文展示后续接。首次文档修补因hunk顺序不匹配而原子拒绝，未写入；重排hunk后修正，原始输出均保留。没有借此扩大影响审计或重跑既有测试。交件方未取得构建/设备锁，无本次后台生产进程；最终提交并通知主线后释放五路径及Git index写窗。
