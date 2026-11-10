# 只读接收

最终交付后只运行audit，不运行capture/collect/check/seal覆盖本目录。使用SEAL-RECEIPT.json向主线提供的固定摘要作为expected-seal，不能只从同一可变文件自行读取并称独立摘要。

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/specs/enhancement-roadmap/research/static-remaining-audit-post-v218-20261110/verify_audit.py' audit --expected-seal '<交付消息中的SEAL.json SHA256>'
```

退出0只证明：本目录精确载荷集合/摘要、选定源与快照、JSON、引用行界限、14域覆盖、43方法/两日志源比较计数和V218提取回执摘要。后续map/分工的live更新另列不覆盖旧快照；其他源漂移仍失败。完整语义、前序大封存、生成/最终DEX/运行/性能/车辆/像素不在本轮执行范围。

实际研究核对命令脚本保存在本目录：audit_sources.py、collect_current.py、compare_source_baseline.py、build_index.py。它们只读显式来源且只写本目录；禁止在封存后原地重跑生成结果。
