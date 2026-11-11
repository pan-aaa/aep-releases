# 固定清单的来源可用性检查

实际只读取固定 V218/V219 清单及已快照的两份冻结输入映射，未读取、提取或规范化签名 APK，也未执行 compare_signed.py。命令使用固定 Python `-X utf8 -B`，session 72647，最终 chunk a390f9，exit0。

V218 d2e7 固定清单直接列入所接受 `.work/reverify-20261110T225333-tmjg3s16/final-extracted` 的 11,242 个 smali 条目：classes 5,503、classes2 772、classes3 4,967。其中路径含 `/cache/` 的 56 个条目全部在这份直接清单内；本次工具没有使用旧 cache 漏项或传递替代路径。

两份冻结输入映射间有 16 个 smali owner 输入变化，其中 8 个原有、8 个新增。对每项按完整 `target/decoded/...` 后缀及准确冻结 SHA-256 搜索 immutable `patches/...` 来源快照，所有需要的旧/新源快照均有匹配，缺项 0。原有项为 MainActivity$10、MainActivity$12、MainActivity、CardScrollLayout、TurnDiagnostics$SrEntry、TurnDiagnostics$SrPositionEntry、TurnDiagnostics$SrStore、TurnDiagnostics；新增项为 TurnDiagnostics$SrObservationEntry 及 SrRoutingDiagnostics 与 6 个内部类。

此检查仅说明固定清单列出了所需证据，不能替代未来逐文件摘要检查、实际签名 DEX owner 枚举、全部整类规范比较或新成功续验审计。比较入口目前没有执行，未来真实执行仍须主线独审批准及实际完整续验成功事实。
