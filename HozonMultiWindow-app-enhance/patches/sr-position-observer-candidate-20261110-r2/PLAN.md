# SRPOS-SPEC-001 精确返修

只写本 r2 目录，原观察候选、原失败独审、生产、V217 和其他封存只读。OEM 回调分析已在其独占目录 CHECKPOINT.md 保存中断状态。返修不表示 SR 恢复。

固定输入：原观察候选 seal `34161ba0a45cb61d910d9f30739fdfd2257531bf6f20d4443d9b634ada47c922`；主线接受的 FINDINGS.json SHA256 `f9d349bc749ec47769b69099efbd7eda8572fc856f055a813d782f3c2cb9f1b0`。

最小设计：现有 `card(View,View,IIIII)` 接口、宿主参数宽度和所有宿主 hook 保持原样。`sample` 只在 Card stage 1/2/3 写入已读取的 current_page、override_page、moving；有符号页码按原值保留，包括真实 -1。finished 仅在已取得的布尔域 0/1 时写入，无 scroller 的内部 -1 仅对此布尔操作数表示未取得。stage 4/5/6/7 未读取的四槽保持初始化的 Long.MIN_VALUE；stage 8 terminal 同样保持缺失。不全局转换 -1，不修改原导出器的 MIN_VALUE→null 映射。

顺序：

1. 实际核验原 seal 和 finding 摘要；保存固定 finding、原清单和精确源码前像。
2. 在新目录复制必要输入/候选/原验证接缝，修改单处采样赋值和对应 schema/读取说明。
3. 对每个采样入口、无 scroller 和 Throwable 分支建立静态可追溯表；不制造运行记录或单测。
4. 使用原 SDK/JDK/D8/严格 reader，实际执行 Java 编译、D8、宿主组合汇编、严格 DEX SHA1/Adler32 及回读；核对生成代码与入口约束。
5. 用已有真实旧日志执行离线 CLI，只能报告真实结果及 0 正样本。保存精确 diff、命令、输出与摘要，核验原材料未变并封存，交主线独审。

Python 仅 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。不访问设备/网络/Git，不运行应用/单测/完整包，不创建聊天或代理。原审查仍由原独审者封存，本目录不写其材料。
