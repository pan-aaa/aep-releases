# 驱动与唯一构建入口

所有命令 cwd 均为 `E:/muwindown/HozonMultiWindow-app-enhance`，Python 固定为 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`，保留断言。

本准备已执行的命令：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v223-release-preparation-builder-20261113/capture_preimages.py'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v223-release-preparation-builder-20261113/verify_preparation.py'
```

二者使用排他新建保存证据，不应重跑覆盖。PREPARATION-CHECK.json 记录实际 AST 语法检查及实际 --help 命令；没有执行 materialize 的业务输入门禁，也没有以模拟输入替代。

候选物化入口为本目录 `prepare_metadata_candidate.py`，唯一参数对为 `--binding` 和 `--expected-binding-sha256`。必须由 root 后续给出符合 ROOT-BINDING-CONTRACT.md 的实际外置收据路径与 SHA 后才能运行；当前不填写中间 generation 或未来整版批准。输出固定为本目录新 `materialized/`，没有生产 apply 子命令。

root 应用候选并完成实际合同检查、整版审查和批准后，应另建 V223 新冻结。唯一 builder 只有收到该冻结及新的正式启动授权后，才执行新冻结的 `freeze_inputs.py --check`，再执行以下既有完整入口一次：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/build_release.py'
```

以上完整构建命令本次未执行。禁止使用 V222 或中间冻结，禁止绕过原入口手工打包；新 build-id 与成品路径由原入口分配。完整终态必须包括 build/final verification/AEP create及独立structure，再做同一新冻结后检，分别保留实际退出码。前检失败或空间不足时停止，不自行改门禁、清理、迁移、重试、重签或替换成品。

最终用户逐版说明以 V222 的 build-id `multiwindow-05.33.33-20261112-184419814` 为对比对象；原 verify_release.py 内部的 1857 累计比较保持，两种范围分别记录。V222 首次失败的未知退出码不改写；若下一版再失败，应保留本轮真实审计并由 root 明确安排后续动作。
