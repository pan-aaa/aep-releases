# V224 准备与未来物化命令

固定工作目录 `E:/muwindown/HozonMultiWindow-app-enhance`，固定 Python `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。本目录不提供新的完整发行入口。

准备阶段依序运行capture_preimages.py、verify_preparation.py、seal.py，再独立运行seal.py --check。它们只写本目录，真实捕获后禁止重复覆盖。

root最终绑定已形成并明确交付后，唯一元数据物化命令结构为：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v224-release-preparation-20261113/prepare_metadata_candidate.py' --binding ROOT_SUPPLIED_PROJECT_RELATIVE_JSON --expected-binding-sha256 ACTUAL_ROOT_BINDING_SHA256
```

上述两个大写参数表示必须由root提供的真实值，当前没有可执行的虚构binding。物化后继续由root核对materialized/METADATA-CHANGES.json和两份后像，精确应用并完成整版审查/批准/新冻结；唯一builder等待另外一次完整构建授权。不得对旧V223冻结做为此准备无关的全量核验。
