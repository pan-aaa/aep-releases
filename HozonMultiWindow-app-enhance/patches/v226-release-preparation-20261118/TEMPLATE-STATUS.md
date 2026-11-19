# 模板当前状态

2026-11-18。三份JSON模板是待填合同，不是实际业务binding或批准pins。

- 有效成员候选是 `patches/coldstart-closeout-20261118-r2/` 的members/membership两方法修订；实际候选SHA `cf6cfb2bae53e21933bd1adf74be2579036016b5e820c79ae4869c20dcec5a14`。v1已拒绝，只保留为历史来源，禁止填入最终binding的交付候选角色。
- 主线更新通知时为r2规格/工具审0项、规范仍复核，未应用生产/未新生成。随后本worker末次重哈希实际观察生产SourceDirectory已等于r2字节；正式审查、应用、生成收据仍由root提供，不因某一文件相同预置通过状态。
- `patches/coldstart-selection-intent-20261118/` 尚在评估selected_key/ordered_keys临时不可见时被fallback持久覆盖，可能同轮追加候选；最终业务集合仍开放。
- 因此businessInputsFinalized保持false，expectedCumulativeWhitelist与最终摘要保持null、requiredEvidence保持空。loader会拒绝这些占位值，不能用旧48/209/14733/250或2dmdukg6报告填成终版。
- prefix模板的SHA只固定本轮r2待合入说明预览；root决定最终范围、完成接收后需另定稿prefix并使用实际SHA，不能把本轮待评估文字当最终产品验收结论。
