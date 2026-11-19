# V1 成员保留候选的独立规格审查

日期：2026-11-18。审查者只读取本地文件，未操作生产、Git、metadata、设备或网络，未新增或运行单测、合成事件、生成器或构建。根会话声明基线为 `main 0bcf341563d84ad79a576a89b377c23f198d4e15`，本审查未自行查询 Git。

结论：**V1 不满足完整规格，应阻断应用。P1 1 项，P2 1 项，P3 0 项。** null 分支确实保住原对象且不直接加入本次有效成员，但保留旧对象延长了旧 signer 意图的存活时间；现有“发现注册”和“用户添加”路径并未把该意图与新发现身份隔开。根会话提供了异签名注册的线索后，本审查重新沿真实源码独立核实下述路径。未审查或修改任何 r2 文件。

以下 `D` 指 `patches/coldstart-closeout-20261118/candidate/SourceDirectory.java`；其余 Java 均指 `target/java/com/hozonauto/netahome/dockcard/media/sources/` 下当前文件。

## 发现

### [P1] 保留的旧加入意图可被同包异签名的新安装继承

精确改动位置：**D:56**；必须结合 **D:57-59** 的现有条目复用审查。违反本轮规格“保留原 JSON 加入意图”以及“不改签名……及门槛”；本轮只接受**同签名**重装继续保留意图。

静态可达条件与调用链：

1. 动态外部包 P 的已保存 row 含 signer A；本进程尚无 P 的动态 Catalog 条目。一次 `restore(P)==null` 命中 D:56，A row 被留下但 P 不在 actual iconList。
2. 后来 P 的新安装 signer 为 B（B≠A）。无须用户点击添加，只要真实发现列表显示 P，`SourcePicker.getView():97 → SourceDiscovery.Found.register():32 → SourceCatalog.register():39-52` 即将当前发现的 B 注册为 P 的 Catalog 条目。`SourceDiscovery.inspect():99-109` 在无条目时读取当前 signer，因此该条目锚定 B。
3. 随后任一真实 merge（如 `SourceRuntime.attachCard():351`、包事件 `SourceRuntime:309` 或用户对别的音源操作）再次恢复 A row。D:57 获得已经存在的 B 条目，D:58 的 saved signer A 注册分支被跳过，D:59 按包键把 B 加入 returned joined。D:133/145-146 随后可加入 actual iconList。
4. 下游 `SourceAvailability.identityRejection():53-57 → knownSigner():77-87` 比较的是 **entry.signerSha256=B** 与当前安装 B，不再比较保存的 A。Follower 的当前 UID、唯一 token、PLAYING 和权限门仍可正常通过（`PlaybackSourceFollower:223-249`）。这些门没有被删除，却已无法阻止 **B 继承 A 的成员许可**。

前像对照：旧 null 分支丢弃并写回删除 A row，后续仅发现 B 不会把 B 加入；V1 新保留的 row 正是此新增授权路径的必要条件。问题不适用于已固定 signer 的两个预置条目，也不需要修改 private preferences 或伪造 token。应将持久成员身份与发现产生的临时条目分开核对，不能把“Catalog 已有同包”当作旧签名许可。

### [P2] 用户明确添加新身份时仍保存旧 signer，重启后加入结果不持久

精确位置：**D:95、D:98-99**；由 D:56 新保留的旧记录触发。规格要求主动移除仍有效，并要求检查重装身份影响；允许用户真实主动加入的路径不能保留另一身份的授权资料。

沿上项的前两步，P 的 B entry 已通过发现注册，但尚未实际加入。`SourcePicker:108/112` 显示“未加入/添加”并调用 `membership(...,true)`。D:95 只按 package 判断 present，原样保留 A row 并设置 present=true，D:98-99 因而不写入 B 的 service/signer。当前进程可复用 B entry 显示加入；下一次进程先恢复成员时，D:58 会从保存的 **A** 建立条目，B 的身份检查失败。用户这次明确点击的 B 加入意图并未持久化。前像在首次 null 时已删 A，此处会正常写入 B。

`membership(...,false)` 的删除算法本身仍会删除所有同包行（D:94-101）。但当前 UI 只按 actual joined 决定调用方向（`SourcePicker:98/108/112`）；保留但不在 actual 的 A row 没有“移除”按钮。若后续修正只拒绝 signer 不匹配而不处理明确添加，新身份 B 将一直落入“点添加却保留 A”的循环，不能把程序内部存在 false 分支等同于有可达的用户恢复流程。

## 已满足部分及边界

- **单个 null row 当次失败关闭成立。** D:56 在 `register/result.add` 前继续；保存顺序、legacy 和 joined 三路加回都经 D:145-146 的 joined 门。已有 Catalog 条目也不能仅靠 ordered_keys 或旧 iconList 绕过本次 joined。上述 P1 发生于之后的成功 restore，与本次失败行直接加入不同。
- **原 JSON 对象保留成立。** D:56 保存原 row。若其他行被过滤而触发 D:61 写回，该 row 的字段仍在；没有其他清理时不写回。完整畸形 JSON 由 `array()` 返回空数组，非 JSONObject 行继续被清理，均沿用旧行为。缺 package 或其他无效 JSONObject 若 restore 返回 null 会被长期保留，并不会仅因此获得当前成员资格；不把这点单独计为规格缺陷。
- **重复行不扩成重复图标。** 成功行仍按 result 的 package key 去重；全失败的重复对象会全部保留。若同次对同包的多次 restore 出现失败/成功混合，另一成功行仍可使该包进入 joined，返回集始终只有一个 key；候选并没有“本次某包任一读失败则整包失败”的事务语义。主动 false 删除同包全部行。
- **生命周期和异常范围未扩大。** merge/membership 的 main-thread 和 helper lease 检查分别在 D:105-107/D:79；旧 helper、失效 picker lease 路径未变。`SourceDiscovery:110` 只把 NameNotFoundException/SecurityException 合并为 null；其他 RuntimeException 仍可能外抛，不能声称本候选覆盖所有恢复异常。
- **会话与歌词门没有直接修改。** 既有 Owner 成员代次、完整身份和 token 门仍见 `SelectedObservationOwner:89-95/383-446`；Browser 与歌词仍核原 stamp/包/token/身份（`BrowserSession:373-389`、`ExternalLyrics:102-105`）。P1 的问题是旧成员授权资料被同包 B 替代后这些检查仍能通过，并非旧 token 或旧歌词跨代继续有效。
- **同签名重装只保留成员意图。** 后续真实 merge 才可能恢复 actual 成员；既有 UID/firstInstallTime/token 锚点不会由本候选自动轮转。包事件接收器未解析 action/replacing 以精准删除（`SourceRuntime:298-311/982-989`），符合本轮接受的最小卸载语义。新增定时器、轮询均不存在。
- **不支持更大结论。** 选源 fallback 和 ordered_keys 仍可能在当前不可见时改变；没有 merge 入口就不会随 PM 恢复立刻重建成员。本报告不证明冷启动全部根治，也不证明车 1 现场因果。

## 输入与验证

独立 SHA-256：候选 `bacbbe75da9b90f75a5adac3f8a1daec2ba159a3f4a6d9d6533acafb64909725`；前像和当前生产 Java 均为 `55aee1a4c3a33806f8818915997fe8e0d000da47312c8a454e50903055bb2511`；diff 为 `bc9b5058b3e15589b0f60cd90bc4d6c5e8df10961a5aa025c4b6904206c902e0`。已按实际 LF 换行重新计算，候选与前像仅相差这一处 null 分支替换；候选 LF 行尾 197 个、前像 196 个。第一次静态比较误用 CRLF 预期而返回 false，改用输入实际 LF 后精确比较为 true；未修改输入。

具体只执行文件读取、文本调用点检索、摘要和逐字替换比较；输入摘要见同目录 `INPUTS.json`。未运行 Java、单测、合成事件、构建、设备或网络；以上为静态可达性审查，不能当作运行验证。
