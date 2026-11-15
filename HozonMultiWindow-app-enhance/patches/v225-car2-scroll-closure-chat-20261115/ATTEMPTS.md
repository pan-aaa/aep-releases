# 本会话执行记录

2026-11-15，Asia/Shanghai。

- `audit_static.py` 第一次执行退出1：只提取既有规范化函数时，局部namespace漏传其已有依赖 `canonical_smali`，在第一个完整类比较时产生NameError。尚未生成RESULT，没有修改或运行应用、构建脚本或设备。补齐同一既有纯比较函数依赖后重跑；该失败不表示产品代码失败。
- 补齐依赖后第二次执行实际退出0：5份核心源码/8个相关方法保留，39类完整定义对最终APK，228处Engine调用点，13处holder afterHostUpdate。随后按定点审查要求加入既有调用者完整类的最终包比较及宿主return上下文；第三次执行实际退出0，新增29个调用者类对账，输入清单最终137项。第二次结果没有拿来证明第三次新增部分。
- 之前两次定点检索分别遇到项目内不存在的specs路径和PowerShell未展开的`Lyric*.java`参数，已改用项目根specs和目录+glob读取；无写入或设备动作。主线后来明确runtime-investigation目录尚未落盘，因此不再搜索。
