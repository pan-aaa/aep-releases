# L121音乐卡片自动切源修复

2026-12-13。用户授权实施修复、记录项目记忆，完成后上传车1并实机验证。车1唯一地址 `10.66.40.10:35555`。

状态：源级修复、18类局部编译/D8、受影响smali汇编回读、双版接口保持及既有真实日志导出通过；实际14类内容改变。L121完整构建及最终同件验包均真实退出0，11,855个类的集合与分区、14个变更类及身份资源核对通过，四件已本地归档；车1单次广播增强成功且挂载APK摘要匹配，功能验收待驻车后复测。L131未制作新包。

构建批次：`E:/muwindown/.work/build/music-follow/261213-r1`。实际成功生成接收为 `continuation-r4/result.json`，保留前置失败及原始退出码。首次是导出入口缩进，第二次是辅助脚本漏列宿主ABI；第三次是附带smali类没有静态main，随后复用工程已有SmaliMod API驱动完成汇编，不重复成功编译。均未当作产品断言失败。

现场根因与原件：`E:/muwindown/日志/桌面/261213-source-switch-r1/结论.md`。新车验取证归 `E:/muwindown/日志/桌面/261213-source-follow-fix-r1`，该目录的 `结论.md` 和 `function-verification.json` 记录导入、挂载与功能待验边界。

源判据：完整扫描唯一显式PLAYING，未知不伪装暂停；保留成员/唯一token/身份、稳定复核、手动抑制与多PLAYING拒绝。恢复只接受选中会话自身已知状态、原token；OEM无权威通知不因无关未知会话撤回有效绑定。成功验收需要同包挂载、真实仲裁/绑定/卡片链路和同曲画面，不能用候选日志或构建成功替代。

诊断：`music_arbitration` origin1=发现、2=许可复读、3=选中源复读；candidate1/2仅表示观测到PLAYING，3表示状态已知的原绑定延续。既有music_follow reason12表示PUBLIC_BOUND，后续提交与像素另外观察。使用 `scripts/offline_music_export.py <本批logcat> --out <新目录>` 取回 `music_arbitration.json`；其他旧版本诊断的继承边界保留。

## 本地四件与退出

构建标识 `multiwindow-full-stock30814-20261213-music-follow-121-r1`，发行时间 `2026-12-13 11:06:04`。取包目录为 `E:/muwindown/HozonMultiWindow-app-enhance/out/1.2.1/full`。同文件兼容链接不构成第二份制品。

| 文件 | 字节 | SHA-256 |
| --- | ---: | --- |
| `multiwindow-full-stock30814-20261213-music-follow-121-r1.apk` | 188925434 | `e7f6c3333e4531955615bc5044477d66f49737fb193ae55a3c0fe6b7a97b7c3c` |
| `multiwindow-full-stock30814-20261213-music-follow-121-r1.json` | 2382281 | `20e7ed0b60462c59e53cb748ad369758267e16d687e633604ff1cbb68c72ff20` |
| `多窗口桌面-哪吒 L（EP32）-V1.2.1-一-2026-1213-1106.aep` | 188932586 | `5aa103f40f78feff5e0441d1eb5286a94832febb24ff14b708e8c219a2186911` |
| `multiwindow-full-stock30814-20261213-music-follow-121-r1.aep.json` | 1249 | `f3f08cb04f4e864fdfaf1a40910d2d1626dccd7f7a9ef78e5ffb6180f604ffb0` |

原builder PID8284于11:20:30真实退出0，外层PowerShell0。最终verifier PID28628于11:24:16真实退出0，外层PowerShell0；stderr为0字节。原完整入口的runtime、apktool、签名/16K对齐/验签、最终APK运行库/全DEX、AEP create自检和独立structure均通过；structure范围不包含完整信封解密（envelopeVerified=false）。本批验证器按已接受合同在内存中投影原算法，并非声称原脚本字节不变直接执行。

最终验包、配方、装配、生成和独审的小记录由 [delivery.json](delivery.json) 精确关联；本批producer/verifier消费者已释放、真实byte锁加解成功，无清理执行，释放范围见批次 `CONSUMER-RELEASE.json`。未更新CURRENT、台账或preview，未发布或Git提交推送。

## 车1导入与功能边界

导入前新截图确认P挡充电；单次上传AEP、车端摘要及广播真实0，车端11:30:44.560“增强成功”。系统挂载APK SHA与上表最终APK一致，桌面PID27097日志含本批buildId。preflight/import/verify/observe及各自PowerShell均0；监听18020受控终止exit1，收尾本机精确查PID已退出，原件保留。

a1配置从此前蓝牙变为吒友，卡片音源名为吒友爱听，但显示“等待播放器连接”；同轮媒体里吒友及喜马拉雅均已无会话，0个PLAYING，新日志仅NO_PLAYING，未捕获仲裁/PUBLIC_BOUND或同曲画面。该结果既不证明原null阻断仍存在，也不证明原触发条件下修复验收通过。a1新截图显示D挡，发现后停止后续ADB/播放控制，仅离线整理。待驻车后按真实PLAYING和自然存在的未知会话，核仲裁→许可→绑定→同曲卡片；暂停/恢复、多个PLAYING和手动保护仍待验。设备源AEP保留；未清配置/数据、force-stop或发送重启命令。
