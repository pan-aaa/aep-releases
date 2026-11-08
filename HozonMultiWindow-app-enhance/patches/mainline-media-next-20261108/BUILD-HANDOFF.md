# V2.0.10 唯一发行交接

唯一工程 `E:/muwindown/HozonMultiWindow-app-enhance`。本包包含当前已实现的完整功能集：＋音源管理、分层能力/失败显示、有界车端音乐诊断及离线分析、已有授权下的第三方系统会话兼容连接、真实会话元数据经验搜词到卡片；保留V2.0.9原生经验歌词与卡内绘制修复。旧plus-only交接已撤销，历史见pre-third-party。

必须实际存在新 `FREEZE.json` 且前检通过才能开始；源提交见其中sourceCommit，生产检查见 `production-verification.json`、`verification.json`、`REVIEW.md`。产品V1.3.1、增强V2.0.10、VIN模式。88功能类、5日志类，日志同字节重生成通过；两个宿主四方法，原九采集/图标类保持。三方9改2新Java见EXTENSION.json，导出器31 stage/26 reason与车端对应。

由原builder会话 `01a1b52c-b023-7ea1-a393-445e36c96569` 独占执行，沿用户已授权阶段出包，无新增审批。只启动一次新完整发行入口，不重新构建1718旧包：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/mainline-media-next-20261108/freeze_inputs.py' --check
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/build_release.py'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/mainline-media-next-20261108/freeze_inputs.py' --check
```

cwd必须为唯一工程。记录新build-id、audit、PID及真实entry-result终态、APK/AEP/记录/索引摘要；build0不替代finalVerification0。若失败保留证据，不改断言或重复入口。请将新发行回执写入原出包线目录中的V210子目录，不写本冻结目录。

本包实车“＋→添加→切源→Browser或系统会话连接→控制回执→经验卡内歌词→原生返回”、大小卡/主题和持久日志仍待验；采用 `ACCEPTANCE.md`。汽水系统授权与唯一真实会话尚未验，经验匹配不等于原生严格身份。缺上游合同的严格供词、几何/LCC、换边消费者、完整动态UI及盲区实车闭环仍未完成。生产 target/scripts/metadata 与本目录证据自冻结起保持，直到唯一发行终态或协调明确解冻。
