# L121 / L131 SR环境采集修复双包

状态：本地离线已构建及验包。新包尚未安装或实车验证；CURRENT/台账未提交，远端未发布。

- [逐包制品、摘要、退出码与检查结果](delivery.json)
- [消费者释放与保留边界](E:/muwindown/.work/build/l-srfix/261212/CONSUMER-RELEASE.json)
- [易读更新公告](../../SR环境采集更新公告-20261212.md)

## V1.2.1

- buildId：`multiwindow-full-stock30814-20261212-sr-environment-121-r1`
- 发行时间：2026-12-12 22:14:24（北京时间）
- AEP：[V1.2.1完整包](<../../../out/1.2.1/full/多窗口桌面-哪吒 L（EP32）-V1.2.1-一-2026-1212-2214.aep>)，188,932,109 B，SHA-256 `d747bb39efb1a3d33c54ccb8e2190b0e33bb2940db7dc28c5a3fb3207c904de6`
- APK：188,925,434 B，SHA-256 `af87de0fbc97926415df8fcca3f45fa8f3831d1e1308816608d6f227f2e6f535`
- producer、最终APK检查、AEP生成自检、独立结构检查、同件最终内容验收均通过。

## V1.3.1

- buildId：`multiwindow-full-053333-20261212-sr-environment-131-r1`
- 发行时间：2026-12-12 22:45:26（北京时间）
- AEP：[V1.3.1完整包](<../../../out/1.3.1/full/多窗口桌面-哪吒 L（EP32）-V1.3.1-一-2026-1212-2245.aep>)，207,649,216 B，SHA-256 `929a1d4483503a8e36efd654840b7680fc975cc0552b7a4870f0318781352a52`
- APK：207,616,234 B，SHA-256 `d0857fe5504e1588b4764731821269f021abfb66db0991a2295de624318695a2`
- producer、最终APK检查、AEP生成自检、独立结构检查、同件最终内容验收均通过。

两包各自完整DEX owner/分区集合匹配，各20个变更类与本批冻结装配逐类比较通过；DEX和签名条目以外，最终APK与各自上一包仅`assets/lyrics-build.json`变化。作者指纹、稳定增强ID及VIN激活模式保持。AEP create自检的payload与APK签名已验证；结构检查范围为structure。未执行完整AEP envelope验证、设备操作、远端发布、单元测试或激活码签发。

真实producer与补充最终验包的分码记录位于`.work/build/l-srfix/261212/{121,131}`；旧失败尝试保留，失败均为准备/验包观察脚本故障，修复后从该阶段续接，没有重跑已成功的producer。当前E盘余量不足本轮峰值门，构建前余量实测满足门槛；后续大写入须重新核空间。
