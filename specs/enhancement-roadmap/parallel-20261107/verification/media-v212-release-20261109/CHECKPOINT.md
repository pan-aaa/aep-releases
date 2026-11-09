# V2.0.12 唯一正式出包

2026-11-09，Asia/Shanghai。主线完成新审批与源码提交 b65ff35，随后单独提交新冻结；本次唯一 builder 仅沿 patches/theme-next-20261109/BUILD-HANDOFF.md 执行。

新 FREEZE SHA256：b13098b04327e79883de348421b3eaaa3487a4bcc3561d1ff669d6ba09f93447。inputSetSha256：7fa4bb886ae83584a6643ef8824716da7304c970b81006b992254099c4612f03，共 14580 项。产品 V1.3.1、增强 V2.0.12、VIN 模式。

固定 Python，从工程根先执行新 freeze_inputs.py --check，通过后唯一一次 scripts/build_release.py，完整终态后再 --check。驱动只写本目录，正式入口按既有流程写 .work/out；保留全部日志和失败证据，不修改生产输入或冻结证据，不重建或放宽断言，不操作设备或上传。

过程 PID 与退出码由 run_release.py 逐步保存；完成后依据同次 audit、最终签名 APK 检查和 AEP 结果制作完整交付。
