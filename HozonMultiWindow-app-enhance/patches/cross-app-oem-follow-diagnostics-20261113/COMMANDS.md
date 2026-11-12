# 已执行命令与复核入口

所有Python均固定 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。未使用Git、设备、完整APK构建、应用执行、单测或合成事件。

计划PLAN.md先写入；prepare.py首次冻结367项并建立五文件后像依赖；implement.py/refine.py为中间实施记录。最终两处手工诊断修订（inactive follower事实和只在NOT_JOINED捕获Sample时间/stamp）已体现在精确patch与后像，中间实施脚本不要重跑覆盖最终工程。

从本目录调用完整隔离生成（只安装隔离工程）：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-follow-diagnostics-20261113/candidate/project/scripts/regenerate_features.py' --install
```

实际先后回执：依赖 `.work/feature-generation-6xdo8u1x/report.json` → 首版诊断 `.work/feature-generation-bh9cgvm2/report.json` → 最终 `.work/feature-generation-iwyf9zms/report.json`。最终exit0、SHA `486fddcf7772ea893b8ea0bb7faa3fcaf1bc69f91c16abad1df5213d908f920d`。绝对工具路径、原argv与Windows短路径executedArgv、逐命令exitCode均在该回执；9条命令都为0。仅隔离generator将项目内绝对argv缩为相对路径，避免Windows长度上限；未改生成检查条件。

最终静态比较、真实日志导出、CONFIRMING数字复核：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-follow-diagnostics-20261113/finalize_validation.py' --report '.work/feature-generation-iwyf9zms/report.json'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-follow-diagnostics-20261113/validate_real.py'
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-follow-diagnostics-20261113/analyze_confirming.py'
```

逐项结果见validation/RESULT.json、real-log-validation.json、confirming-real-log.json。静态驱动两次失败及修正保存于inventory-first-attempt.json，最终exit0。

直接导出实际已有日志：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-follow-diagnostics-20261113/export_music_route.py' 'E:/muwindown/HozonMultiWindow-app-enhance/.work/car1-coldstart-2203-20261112/f10-music-follow.txt' 'E:/muwindown/HozonMultiWindow-app-enhance/.work/car1-coldstart-2203-20261112/same-window/events.log'
```

输入F10是既有V221采集，不含新tag；结果0行不能升级为新schema运行验收。未发现恢复后缀正例，不构造替代证据。封存后只运行seal.py（无create参数）核验；其它驱动会更新产物，不应在封存目录再运行。
