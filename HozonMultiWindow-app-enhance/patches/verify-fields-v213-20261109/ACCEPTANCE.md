# V213 字段声明顺序校验修正

完整构建在最后发行检查失败，原入口build=0/finalVerification=1保留。真实证据见../music-ui-next-20261109-build/RESULT.md和.work/v213-builder-20261109T114450086/canonical-diff/。源与成品RoadTestReceiver 13方法归一一致，10字段定义及非字段类声明一致；DEX field_idx重排sReceiver，static_values_off=0，无初值变化。

仅scripts/verify_release.py和scripts/reverify_release.py变化。前者按完整字段块比较，保留字段名称/类型/权限/初值/注解，拒重复及异常字段块；方法、其它类声明及所有原发行断言保留。后者只新增固定V213失败audit/冻结/两个文件合同，V212历史分支保持。源应用、metadata、签名APK/AEP均不变。

ACTUAL-CLASS-CHECK.json使用实际source/final数据对照126类全部相等，仅RoadTestReceiver修正字段声明顺序误判；不是完整发行成功结论，不新增/运行单元测试。独立审查通过后新verification-only冻结才可沿build_release.py续验同一组四成品，保留原audit树和hash；不得使用旧应用冻结冒充当前验证器字节不变。
