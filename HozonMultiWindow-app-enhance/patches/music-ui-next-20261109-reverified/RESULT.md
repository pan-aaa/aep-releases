# V213 同成品完整续验接收记录

状态：完整静态发行续验通过。构建 ID：`multiwindow-05.33.33-20261109-114613430`；增强修订 V2.0.13，已有文件名中的 V1.3.1 标签保留。本记录仅为出包会话的技术回执，路线图、提交和最终接收由主会话处理。

## 实际执行

工程目录：`E:/muwindown/HozonMultiWindow-app-enhance`。

```text
E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B E:\muwindown\HozonMultiWindow-app-enhance\scripts\build_release.py --verify-existing-audit .work/release-20261109T114544206 --verification-freeze patches/verify-fields-v213-20261109/FREEZE.json
```

唯一入口仅执行一次，开始 `2026-11-09T12:35:26.025+08:00`，结束 `2026-11-09T12:45:05.834+08:00`，退出码 0；`newBuildStarted=false`。新审计：`.work/reverify-20261109T123617-hv19ny9u`。

续验前冻结检查退出码 0（`2026-11-09T12:34:45.494+08:00`），续验后检查退出码 0（`2026-11-09T12:46:58.166+08:00`）。冻结 SHA-256：`26cee56849f720de7026889f1f1ad12d88e6330a878906cc99e38056ad662b26`；14,581 项输入集合摘要：`cc1bac9eccce2daa42820c465a9dae0ccce49ee10d112db549ada241b2e72a12`。

## 核验结果

三份最终 DEX 均重新提取，共 11,200 类。126 个源/成品类比较全部通过，94 个生成特性类通过检查；相较上一发行包共 25 个实际变化类，均在允许范围。最终归档资源变化恰为 `res/layout/dock_card_item_media.xml` 与 `res/layout/dock_card_media_cover_or_lyric.xml`。9 个原厂 SO、身份及兼容条件保持。

四份原成品独立重算摘要一致。69 份既有 out 文件的大小、mtime 和完整文件列表一致。原失败审计仍含 22,417 个文件，树摘要为 `8b1375b2a8ad84e1c1b755b116241f4bf3b91329c0e8fbdbe4b7f314ed830875`。

原审计 `.work/release-20261109T114544206` 的 build=0、finalVerification=1、entry=1 保留；原失败接收目录 `patches/music-ui-next-20261109-build/` 摘要保持。此次成功有独立新审计，不覆盖原失败。

## 同一组四成品

| 文件 | 字节数 | SHA-256 |
| --- | ---: | --- |
| `multiwindow-05.33.33-20261109-114613430.apk` | 207202310 | `a1bd11c9039167078ae4c09f777e8dbb61385c625a8b5079247d0dbd9f8cda2a` |
| `多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1109-1146.aep` | 207213525 | `9d2ddb6237c9ab55685ae9a480fe0c8cc0f104e32ae2d7bbe061d76ddb0d0de7` |
| `multiwindow-05.33.33-20261109-114613430.json` | 2157229 | `2674b059a86d6f2f38f9041732b10ae8670ead901f1ff205d6715c3782faa98b` |
| `multiwindow-05.33.33-20261109-114613430.aep.json` | 1228 | `4cf1e1fe1538df03130596afeb4b34c1e7fff55ad0ea8ed9266644bdb633234f` |

增强 ID 及包名保持 `com.hozonauto.multiwindow`，沿用 VIN 激活模式及已有激活码。作者仍为 Pan / muwindown，签名证书及兼容条件保持；未新发激活码。

## 证据

| 文件 | SHA-256 |
| --- | --- |
| `.work/reverify-20261109T123617-hv19ny9u/entry-result.json` | `8660941892315b01400bd6cc5269e0b4f0fab50b2add97e3b601a97e0140add9` |
| `.work/reverify-20261109T123617-hv19ny9u/final-verification.json` | `d5dd408b9b3038203f43ef4ec578537af500668085f43aea181053fe4bfe3d93` |
| `.work/v213-reverify-20261109T123358337/independent-reception-check.json` | `67d0f0699789d0a744a8fd4d3d069036c01c18e02457c689077095b0e30fff6f` |
| `patches/verify-fields-v213-20261109/FREEZE.json` | `26cee56849f720de7026889f1f1ad12d88e6330a878906cc99e38056ad662b26` |

`RECEPTION.json` 绑定完整命令、前后检查、四成品以及 23 项原始证据；`SHA256.json` 封存本目录两份接收文件。

## 验证边界

本次只续验现有产物，无重构建、无单元测试、无安装、设备连接、重启或上传。AEP 创建时 payload 自检和独立结构签名检查通过；没有执行 full 信封解密。`runtimeVerified=false`，本记录不代表歌词、布局、生命周期或其他车机实际运行效果已验收。最终报告中记载的其他运行边界继续有效。
