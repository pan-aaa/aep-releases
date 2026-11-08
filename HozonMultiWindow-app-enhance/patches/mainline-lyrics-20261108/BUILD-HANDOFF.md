# 唯一主工程阶段发行交接

工程与工作目录：E:/muwindown/HozonMultiWindow-app-enhance。
发行执行者：原出包会话01a1b52c-b023-7ea1-a393-445e36c96569；主线及其他线在冻结期间不写target/metadata/scripts。

本文件是交接说明；**只有FREEZE.json存在、frozen=true、release-plan.reviewed=true且协调明确派发，才可开始完整构建。** 当前Git提交号由主线冻结回执给出。

1. 固定Python执行 `patches/mainline-lyrics-20261108/freeze_inputs.py --check`，核FREEZE输入集合及本次组合/资源/生成报告。
2. 从本工程工作目录，用固定Python执行既有唯一 `scripts/build_release.py`（默认metadata/release-plan.json）。V2.0.8已统一预留，沿historical经验供词；不得再升版本、复制工程、重写公共源或重新生成已冻结类。
3. 本轮资源后验允许且仅允许两份编译XML变化，精确摘要已在发行计划；Manifest/资源表、其他资源/SO保持。原9采集/图标类已逐字节核对。生成范围包含58个固定OEM宿主，不能作为stale类删除。
4. 保存完整入口终态/退出码、最终全DEX和资源/运行库核验、APK/AEP/记录路径及SHA。完整结束再复核冻结清单，原成品保留；失败保留材料并报告具体断点，不改白名单掩盖。
5. 当前仅源码/ABI/资源链接检查完成，不能称设备成功。新包交给协调/验收线，安装与交互须具体成品授权和重新驻车。McLyricFlow固定事件说明及未完成能力见ACCEPTANCE.md。

固定Python为E:/WorkBuddy/resources/vendor/python/python.exe，调用使用-X utf8 -B。签名/作者/稳定增强ID/VIN模式沿既有入口。无新增发布或推送授权。
