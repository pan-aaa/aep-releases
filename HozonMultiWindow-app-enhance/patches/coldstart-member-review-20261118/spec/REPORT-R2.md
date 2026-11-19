# 成员恢复 r2 独立规格审查

2026-11-18。结论：**接受当前 r2 进入静态集成，P1/P2/P3 均为 0。** 接收对象仅为 SHA-256 `cf6cfb2bae53e21933bd1adf74be2579036016b5e820c79ae4869c20dcec5a14` 的 `candidate/SourceDirectory.java`；不是对编译、生成、实车效果或后续组合候选的接收。V1 报告及其 P1/P2 结论保留。

本审查沿 SourcePicker → Found.register → SourceCatalog → SourceDirectory → actual iconList → Owner/Follower/Browser 的真实调用链重新核对，未仅依赖作者报告。以下行号指 `patches/coldstart-closeout-20261118-r2/candidate/SourceDirectory.java`。

1. **保留与失败关闭。** 56 行在 restore=null 时保留原 JSONObject 并继续，既不注册也不写 returned joined。59 行又核 saved signer 与最终 Catalog signer；不相等时同样只留存。merge 的 order/legacy/joined 三条入口均经 add 的本次 joined 检查，失败对象不能从旧 actual 图标或顺序绕回目录。
2. **V1 异签名继承已阻断。** P 的旧 row signer=A，首次 null 后 picker 仅显示便注册 B 的序列仍可发生；但后续 59 行比较 A/B 会拒绝加入。单纯 scan/render 不再让 B 继承 A 的成员意图。下游原权限、实际签名、UID、唯一 token、PLAYING 和租约检查没有被替换或放宽。
3. **明确添加能持久更新。** 在上述 B 已被发现注册而当前尚未 joined 的状态，真实按钮调用 membership(true)。96 行只复用与 entry signer 相等的旧 row，A 不再置 present；100 行安装检查通过后 101 行保存 B 的 package/service/signer。后续冷启动可按 B 恢复。安装检查失败则 100 行在写 prefs 前 return，原 A 及所有其他原记录完整保留，避免新修补吞掉旧意图。
4. **主动移除未变。** join=false 时 96 行不保留任何同包 row；103 行持久写回并 merge。点击入口仍受 helper lease/view origin 检查，旧 UI 不得删除新生命周期配置。实际未 joined 的 pending row UI 仍显示添加，用户点击是明确再次加入，不是自动恢复；本轮没有引入独立 pending 管理功能。
5. **畸形和重复。** 非 JSONObject 过滤与 array 解析失败行为未变。不可恢复 JSONObject 留存；缺失/空 signer 对非空 entry 被拒绝。若 entry 与 row 都是空 signer，可保留既有实际目录行为，但 knownSigner 仍拒绝空摘要，不能据此取得有效会话权限。成功同签名重复仍只返回一个 key；失败或 mismatch 行不增长但可保留多个历史对象；显式 Add/Remove 会按包收敛。没有把非对象或失败行解析成新权限。
6. **重装和生命周期。** 同签名重装保留加入意图是已接受语义；已建立 UID、安装时间及 token 锚点仍由原代码拒绝失配。若 Catalog 已按 A 建立而实际后来变 B，r2 不轮转该条目，原 knownSigner 继续拒绝 B；进程内任意换签并重新建立 Catalog 不在本轮范围。这与 V1 的“首次 null 后无 A Catalog，发现注册 B，再自动继承”不同。没有新增 listener、轮询或调度。

异常边界仍是 SourceDiscovery 将 NameNotFoundException/SecurityException 合为 null，其余 RuntimeException 不由本修补全面吞掉。已有 reattach、真实包事件、helper 初始化、设置 observer 和用户成员操作才会再次 merge；PM 变可读本身不保证立即恢复。selected_key/ordered_keys fallback 缺口另案评估，未在本候选补实现或声称根治。

独立静态字节核查确认：r2 前像和当前生产 SourceDirectory 同为 `55aee1a4c3a33806f8818915997fe8e0d000da47312c8a454e50903055bb2511`；候选恰等于四处指定文本替换，变化只在 members/membership；diff 摘要 `30d2cad8f613c9e9377a7ffdaf26eba3abd26b430ccb9f6895d95a652d27c4f1`。第一次独立替换核查命令因 PowerShell 字符串引用错误在解析阶段失败，修正引用后上述比较为 true；未修改输入。

只进行了本地读取、调用点检索、摘要与静态文本比较，没有执行作者/root 检查脚本、Java、单测、合成事件、构建、Git、设备或网络。输入固定见 RESULT-R2.json。真实生成之后仍须另行接收。
