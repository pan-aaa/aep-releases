# SR observation 最小集成清单

本目录提供主线集成材料，未集成、编译或出包。r2 独审 pass_static_revision 仅关闭 SR-OBS-001 的静态契约缺陷。V218 冻结未改，Owner 研究继续暂停。

## 合成顺序

1. 在新的隔离候选中固定原候选；可使用 r2 的 inputs/base/ 完整副本，核对原 SHA256.json。旧候选、r2 与独审封存原样保留。
2. 按 overlays 顺序核对原字节并替换三文件：candidate/scripts/offline_sr_observation_export.py、SCHEMA.json、write_schema.py。不得在封存目录运行生成脚本。
3. 生产源码采用原候选 Java、四个宿主及 IO，消费者采用 r2 版本。schema 与 schema 生成脚本留在新候选契约/证据范围，不映射生产根目录。
4. 待主线结束 V218 冻结核对后，重新核对当前前像与新增路径。整文件复制须完全匹配前像；漂移时停止整文件覆盖，由主线重基九个选中方法及十二个 helper，保留其余方法并重新验证。
5. 主线通过既有生成/发布流程绑定完整 Java 类族，核对 21 个描述符及跨 DEX 唯一性，保留无关/OEM 类并完成发布验收。禁止整体 DEX 替换。

## 源码与离线脚本

所有生产路径相对于 `E:/muwindown/HozonMultiWindow-app-enhance/`。前像来自原候选固定输入，并对应既有 V218 冻结记录；本任务未读取实时生产文件。候选摘要不表示已经应用。精确绝对路径和来源见 INTEGRATION.json。

| 精确生产路径 | 记录前像 SHA256 | 候选 SHA256 |
|---|---|---|
| `scripts/_sr_observation_io.py` | `新增；集成时须查不存在` | `279a9b89ea21930f1deb6367110b3e60ae7dbe81fe7b41e5470f56edd9bff1b7` |
| `scripts/offline_sr_observation_export.py` | `新增；集成时须查不存在` | `5c4494c8bcfe71d71dbc57ae5b1729406c2c3c51c2e505a46ffdd5dd1a029c1f` |
| `target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity$10.smali` | `da924ee94f44001f5c0e855d37939ba37067fa1b6fbee23b9d989dbd7f325830` | `2315be8b611a504c9b3afcf66bddb80ebded2b062563fb6fb7d41479a3ea3460` |
| `target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity$12.smali` | `81b63dd7502d9d2fac609d6890724247c85905c847b88611d03099d5a4180353` | `a26bc716781a330271ccf78bc564dd25031d1859f7ca8df0662f8366b527366a` |
| `target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali` | `4993c76f629672e38cb36f669f211946170b73baac4536303bfb1af9947d5cb4` | `57c4bc0c8eac5e834966bc29277d852c2c30e5b92176646ac1c435aca43b8742` |
| `target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali` | `2d0f710ac3b86ab914dbce6c98c946230a63ade8c12e4cceb14aea89bda723ed` | `a83dd27c0ee0e9dc748eda17bedf8acca820eebefd41460c1896fa0f9c977c6c` |
| `target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java` | `2ffcef9ba634db58f2f841658b8f97de8d2292f98fde8ef35b34eec890128b16` | `146bff7f02a53eb3a8dc1d3f4b1044ea2234d1399d0c98ab899969205984dbc7` |
| `target/java/com/hozonauto/sr/util/SrRoutingDiagnostics.java` | `新增；集成时须查不存在` | `5e5eeed5d88f6d644ccf8803d6e96a21d789df50a69129a05f49f6fc309dcb8d` |

SrSurfacePositionDiagnostics.java 是未改依赖，不作为源码替换。RoadTestLog、ThreadUtils、FlingRunnable 和三个原 lambda 类也保留；其完整路径与摘要见 unchangedDependencies。四个宿主只涉及九个选中方法和十二个新增 helper；114 个未选中方法有字节保留证据。方法级前后摘要均已收入 hostScope。

## 生成类闭包

旧 position 集成清单与 V218 冻结记录确认已有类位于 smali_classes3，包括 TurnDiagnostics。新增八类采用同类族/包的明确目标，集成时须查所有 DEX 根的描述符唯一性。已有十三类中，四类候选字节不同、九类字节相同。须绑定完整类族；字节相同类可保留，但仍需核对闭包。

| 精确生产路径 | 处理 | 记录前像 SHA256 | 候选 SHA256 |
|---|---|---|---|
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$1.smali` | 相同，保留 | `09ef5ebdcf4bf62aad0b4199d4a1bfe33c6cb7719c032d1e7f3b0f0e5891d1fa` | `09ef5ebdcf4bf62aad0b4199d4a1bfe33c6cb7719c032d1e7f3b0f0e5891d1fa` |
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry.smali` | 相同，保留 | `999b40192385814fb10ce42ab945f6110b9bfa8ab1980a801a243ef84a7f3830` | `999b40192385814fb10ce42ab945f6110b9bfa8ab1980a801a243ef84a7f3830` |
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrEntry.smali` | 已有类字节不同 | `97da8291be493b52c3951e19d847c936e12874612dd0ad05b378199f00cb9805` | `521a576a95fa6c6473d2a3f6eb64787972936b2c2b9f9afc52c24138052b499a` |
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry.smali` | 新增 | `新增；须查不存在` | `080e8b66e810fa36f7ca68d2d6bae3e34450eff56a4c99e3bb6d1b72e312eb78` |
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry.smali` | 已有类字节不同 | `4cc81663790d307f01c17a190c9ad5ca2a638782f3cfcfe400583f4fa8e4751f` | `ff4d0e2a22a1207a84a9f8898d10e46ce1dad922b05b5e94a8cf88dabe71123e` |
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot.smali` | 相同，保留 | `b7d4ad1e29a61d7b6341897a896ff926f95f95403ba5ced8faf3842ca530c77b` | `b7d4ad1e29a61d7b6341897a896ff926f95f95403ba5ced8faf3842ca530c77b` |
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore.smali` | 已有类字节不同 | `e8dc95265078960482605c5f7c4fdb281fc71f8acc07965d32e208ed4e705567` | `da265358e8f537cac5af2927e4136c6d5f07d13c2461eb984f512fe0c0c68146` |
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$State$1.smali` | 相同，保留 | `f256956f076b6f039428fd6ee04d4618774c07b3d153b5dbdd2eb6c57d46d04d` | `f256956f076b6f039428fd6ee04d4618774c07b3d153b5dbdd2eb6c57d46d04d` |
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics$State.smali` | 相同，保留 | `cc7807c746eb3b5d4fae8e10cf473184c6507497f51cd36a3ebf517003ed1851` | `cc7807c746eb3b5d4fae8e10cf473184c6507497f51cd36a3ebf517003ed1851` |
| `target/decoded/smali_classes3/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.smali` | 已有类字节不同 | `4c6ab6b7972895648604bb46eb70b5a256e92ac846019037be3997495b910019` | `321a3b48dfbb7c898dcd06ffadfe1daa071356df52f515fee22137509e8a2e60` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrRoutingDiagnostics$1.smali` | 新增 | `新增；须查不存在` | `95e665ba0ad3596bfa7d039cdbd3ef51746d8d199a7c2cc8a50538525e8fdc36` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrRoutingDiagnostics$Envelope.smali` | 新增 | `新增；须查不存在` | `97c100ee1f7aeaaf07dada2e51e141d4fbdc30f5c65628806a4a5522be6e3f3e` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrRoutingDiagnostics$Request.smali` | 新增 | `新增；须查不存在` | `d9c4297ddfd153b949c549329eac58406c366f5f8108f24e739358270a577842` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrRoutingDiagnostics$Scope.smali` | 新增 | `新增；须查不存在` | `711018459bf1406054c10658f861bb321960aadcf1a78a8f13aa6f123b96e59f` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrRoutingDiagnostics$Search.smali` | 新增 | `新增；须查不存在` | `8bbffa70433d9382fba0373a16423296a603309328e22a9e47a1ac788331c995` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrRoutingDiagnostics$State.smali` | 新增 | `新增；须查不存在` | `cf7416a7764ac3b4bf4592d788ef1aedd70af5ceee6f99c84ac6c9309a5eddc4` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrRoutingDiagnostics.smali` | 新增 | `新增；须查不存在` | `5fddfa5acb8810d949986b7a841b95c578ace44ed650c56372a8e47698d7a758` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrSurfacePositionDiagnostics$1.smali` | 相同，保留 | `af6b079d31221f5aa1f65cc16c8349847a3067d23c43e7392f5730ad5679676c` | `af6b079d31221f5aa1f65cc16c8349847a3067d23c43e7392f5730ad5679676c` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data.smali` | 相同，保留 | `1cae484fe4ed6e754d3c94be849dbe59baa6283a734bcdf4e12a75a7edb6ac2b` | `1cae484fe4ed6e754d3c94be849dbe59baa6283a734bcdf4e12a75a7edb6ac2b` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window.smali` | 相同，保留 | `e60ce30cef4b94416932a6f216ff79175d9da32b99c8f6931e09c93a215aadba` | `e60ce30cef4b94416932a6f216ff79175d9da32b99c8f6931e09c93a215aadba` |
| `target/decoded/smali_classes3/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.smali` | 相同，保留 | `d9603361408955e66ee6f63b49b5175706a391754778a24e88f405d7b06fdc56` | `d9603361408955e66ee6f63b49b5175706a391754778a24e88f405d7b06fdc56` |

这是原候选 build-r4 的生成材料；r2 没有改动 Java 或宿主。旧材料不能证明当前生产输入匹配；主线若重基源码，须产生新的构建证据。

## 既有构建与验证

BUILD-COMMANDS.json 保存全部十二条历史 argv、cwd、时间、exit 和 stdout/stderr 摘要。本任务只读取并列出，未执行。旧 cwd 指向封存目录，不得直接重放。

- `java-version`：历史 exit=0。
- `javac-version`：历史 exit=0。
- `compile-host-stubs`：历史 exit=0。
- `compile-turn-diagnostics`：历史 exit=0。
- `d8`：历史 exit=0。
- `javap-assembler`：历史 exit=0。
- `compile-drivers`：历史 exit=0。
- `disassemble-generated`：历史 exit=0。
- `assemble-combined`：历史 exit=0。
- `disassemble-combined`：历史 exit=0。
- `assemble-roundtrip`：历史 exit=0。
- `disassemble-roundtrip`：历史 exit=0。

既有结果为 21 个生成类 + 4 个宿主 = 25 个 roundtrip 类；roundtripEqual=true、hostStubsNotPackaged=true、unresolved=0。javac --release 8，D8 --min-api 28；固定工具摘要见原 build-r4/TOOLS.json。范围仅为隔离 Java/DEX 及限定符号闭包，不覆盖完整 APK、多 DEX 发布、ART/OEM 实现、反射/JNI、设备行为或性能。

原作者 339 条检查曾漏掉 SR-OBS-001，不能单独作为消费者正确性的依据。r2 有 97 条静态契约检查及独审通过，仍未执行消费者或运行样本。历史辅助检查修正保留在 r2/CORRECTION.json。

需要重核旧封存时，可使用以下已有只读入口（本任务仅列出）：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-routing-observation-r2-20261110/seal.py' audit --manifest-sha256 '63494254ffb12777a982db7b836a55308f7c53d47e50263c784e97aecf3b33f9'
```

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-routing-observation-r2-independent-review-20261110/verify_review.py' --manifest-sha256 '6ddc8fdb952a82ac8c5fddea5e68c33782196698b189f1a0d9332a080fee8296'
```

build.py 与 write_schema.py 会写文件，不能在封存目录运行。本目录没有新增构建/验收框架或生产 apply 脚本。

## 运行边界

- 新标签 sr_observation v1；旧 turn_diag/sr_display/sr_position 契约保留。复用 F10/SR worker、64 队列、4096 次共享尝试、burst16/refill4每秒；观察器 512 次尝试、最多 8 个待写条目，可能挤占旧诊断额度。
- 进程最多 128 个请求；每请求 16 次 call、32 个 route event；scope 深度 8。void 分发返回不证明接收；同步执行可早于 dispatch-return。每次 envelope invocation 调用原 Runnable 一次，原 Throwable 对象原样抛回；不做业务重试、门控或取消，不推断异步/EventBus 血缘。
- 几何最多 16 次/进程，每 weak owner 每 phase 两次、16 weak slots；搜索最多 64 个 View、深度 8，保留 24 个节点。32+24×34=848 个 long，即 6784 B 数值载荷；文本上限 20 KiB，离线行上限 24 KiB。
- 2 ms 是访问间的协作预算，getter 内部无法抢占，不能承诺硬时延。几何是顺序读取，保留 mask/部分字段；phase2 layout 始终不关联请求。不证明像素、native RT 或 SurfaceFlinger 状态。
- stage15/a24 来自 EP32 的 setOverridePage 返回后，b 是原页面索引 0/1；20/21/22/37 的布尔域与 101/102 的 missing 域分别保留。不能把页面索引解释为业务条件。
- 真实正样本为 0；runtimeVerified=false、srRootCauseProven=false、srRecoveryProven=false。

## 主线待办

结束当前 V218 冻结核对后，在新集成候选中复核前像/新增缺席、完成重基和正常发布验收。既有 metadata/feature-generation.json、metadata/release-plan.json、metadata/aep.json 的历史摘要及主线职责列在清单中；本任务未提供它们的替换内容或新发布版本。旧冻结记录只是历史前像证据，不能当作当前输入或发布许可。Owner 研究保持暂停，等待主线安排。

SOURCE-PINS.json 固定引用材料的路径、大小与摘要；VALIDATION.json 记录一次性清单一致性核对；SHA256.json 只封存本目录载荷，不替代独审或发布验收。
