# SR 两次位置证据比较（2026-11-10）

**15:36 的顺序采样仍支持标准 Java 几何与 SF 位置不一致；18:54 的新顺序采样则是两者一致离屏。新采样不能证明旧失配持续，也不能证明 SR 恢复或内部场景绘制正常。** 本轮只读既有本地证据，仅写本目录；没有设备命令、回调解码、修复或生产变更。

时间纠正：新 `COMMANDS.json` 为 UTC 10:54:26–31，即北京时间 **2026-11-10 18:54:26–31**。委派最初口述 19:54；主线随后确认口述错误并已更正。原始收据未修改，见 `TIME-CORRECTION.json`。

## 原始与解码绑定

旧 4 条、新 6 条采集命令的既有退出码均为 0，各次 PID 前后均为 27122。本轮核对每条 stdout 的长度/摘要及空 stderr；旧副本同时绑定其 SOURCE-DIGESTS 和原 `.work` 文件。两份 ZIP CRC 均通过，目标窗口唯一。复用**未修改**的已有 decoder 函数，逐字节重建完整目标数据：旧 249 个 View 与既有 flat 全记录完全相同；新 252 个 View，其完整 SR 链与 FRESH-DECODE 完全相同。本轮未运行 capture.py、analyze.py 或任何旧分析工具的 main，没有重做 framework/DEX 分析。

这提供本轮独立的文件绑定和结果复核，**不是第二套独立格式实现**。原 encoder 格式的 OEM 结构证据仍有四 DEX SHA1 不匹配背景；精确字节重建不能升级为 DEX 严格认证。已封存 OEM 法证报告的 checksum/回调未观察边界保持不变。

| SHA256 来源 | 15:36 旧采样 | 18:54 新采样 |
|---|---|---|
| encodedviews ZIP | `3ec5a21035fea001e4f2fcfe968156f215bea0d80826ad248a7f2c2c77d8d772` | `8771298f3ff3bff6cb35a3c71f451221557bd1386e5b0b3aeb204935b9492a28` |
| 目标窗口原始成员 | `2abff827a347113e9deeaac95ad89ececfa56619dec96ae85c476373ed9c7bce`（218404 字节） | `29b0ebf4116ae533239d530256e75d1d63dbb4c478efa82e168ad9c4942ad7d6`（220831 字节） |
| SF stdout | `53f0b6dd3293f68a84671a7998ace151854db5036d6864b830a2ab93b33cdbbf` | `c2d517b62ee84f6ebebb20ee97f474d489aa456c2839ad7d18e67049565ab491` |

46 个比较来源及全部摘要在 `SOURCE-PINS.json`，另有 4 个新增页日志来源在 `SUPPLEMENT-SOURCE-PINS.json`。原始 stdout、命令、既有解码收据、报告和 decoder 快照在 inputs。新证据中的属性输出只允许 class/id/identity、几何、裁剪和可见性相关标量，没有输出媒体内容或私有文本，也未打开图片。

## 两次位置与可见状态

| 项目 | 旧 | 新 |
|---|---|---|
| View 采集（北京时间） | 15:36:39.944875–41.110244 | 18:54:27.011881–28.313926 |
| SF 采集（北京时间） | 15:36:41.110871–42.687628 | 18:54:28.314017–31.043191 |
| 窗口原点 | `[6,6]` | `[6,6]` |
| SR 本地 bounds，identity `6b7dacc` | `[0,0,582,648]` | `[0,0,582,648]` |
| SR 父卡片 `14baa1b` bounds | `[0,0,582,648]` | `[-582,0,0,648]` |
| 按标准导出属性推导的 SR screen bounds | `[6,6,588,654]` | `[-576,6,6,654]` |
| SF 裁剪前 screen bounds | `[-576,6,6,654]` | `[-576,6,6,654]` |
| SF 减标准 Java bounds | `[-582,0,-582,0]` | `[0,0,0,0]` |
| SF 父容器 screen crop | `[6,6,588,1080]` | 同左 |
| SR SF VisibleRegion / output layer | 空 / 不含目标 | 空 / 不含目标 |

两次目标 SF 名称均为 `SurfaceView - com.hozonauto.multiwindow/com.hozonauto.multiwindow.MainActivity#0`，父为该窗口的 Bounds 容器。composition transform 均为单位矩阵加 `(-576,6)`；buffer/本地 crop 均为 `[0,0,582,648]`。父容器位置 `(6,6)`、本地 crop `[0,0,582,1074]`，目标右边 6 恰到父裁剪左边 6，横向交集宽度为 0；SF effective local bounds 为 `[582,0,582,648]`，与空可见区相符。

旧 composition 目标块位于 SF 265–280 行，tree 1687–1694，父容器 1704–1711；新分别为 255–270、1512–1519、1528–1535。精确原行见 `evidence/old-comparison.json` 与 `fresh-comparison.json`，已核原始字节对应。层名相同，但 SF 输出对象地址从 `0xb400007ec90c5e00` 变为 `0xb400007ec90d73d0`，不能认定中间始终是同一合成对象。buffer 存在、排队帧数或 VISIBLE 均不证明完整场景正常绘制。

## SR 的十层祖先

下表 bounds 均为父坐标内的 `[left,top,right,bottom]`；完整类名、父 identity、原始 map/property 偏移保留在机器证据。

| identity / 类或 id | 旧 bounds | 新 bounds |
|---|---|---|
| a1ca9a3 / DecorView | `[0,0,582,1074]` | 同左 |
| 19e40f6 / LinearLayout | `[0,0,582,984]` | `[0,0,582,1074]` |
| b4f1991 / FrameLayout，id/content | `[0,0,582,984]` | `[0,0,582,1074]` |
| 18fef70 / ThemeConstraintLayout | `[0,0,582,984]` | `[0,0,582,1074]` |
| 6edd7b8 / SplitConstraintLayout，id/cl_sr_card | `[0,0,582,648]` | 同左 |
| f4eb20f / CardScrollLayout | `[0,0,582,648]` | 同左 |
| 14baa1b / FrameLayout，NO_ID | `[0,0,582,648]` | `[-582,0,0,648]` |
| bfb8c2a / FrameLayout，id/fl_unity | `[0,0,582,648]` | 同左 |
| 6ba8115 / BaseUnityPlayer | `[0,0,582,648]` | 同左 |
| 6b7dacc / SurfaceView，id/unitySurfaceView | `[0,0,582,648]` | 同左 |

两次整条链的导出 scroll、translation、rotation 均为 0，scale/alpha/transitionAlpha 均为 1，visibility 均为 VISIBLE，clipBounds 均为空编码；九层祖先 clipChildren/clipToPadding 均 true、padding 均 0。因此新采样的 -582 来自父卡片 **layout:left**，并非导出 scroll 或 translation。另有三层内容高度从 984 增至 1074；不能据此推断其触发事件。identity 值相同只说明导出的哈希标识相同，PID 前后相同也不能证明所有对象跨整个间隔从未重建。

## 新采样当前区域的其他卡片

`CardScrollLayout f4eb20f` 的直接 childCount 为 2，顺序仍为 SR 宿主与 fault_root_layout：旧后者在 `[582,0,1164,648]`，新在 `[0,0,582,648]`。这说明当前窗口位置由另一张卡片占据；**currentPage/overridePage 未导出，不填写页号，也不由名字推断实际故障内容**。

| 新采样 identity / id | 类 | 本地 bounds | 标准 screen bounds / visibility |
|---|---|---|---|
| bbabdcd / id/fault_root_layout | android.widget.FrameLayout | `[0,0,582,648]` | `[6,6,588,654]` / VISIBLE |
| de57682 / id/right_fault_frame | android.widget.FrameLayout | `[0,0,582,648]` | `[6,6,588,654]` / VISIBLE |
| 26c678a / id/space_scrollView | com.hozonauto.commonbase.widget.HzHorizontalScrollView | `[0,0,582,648]` | `[6,6,588,654]` / VISIBLE |
| 454762e / id/fl_adas | android.widget.FrameLayout | `[0,0,582,648]` | `[6,6,588,654]` / VISIBLE |
| 5f7b148 / id/cl_dock_card | com.hozonauto.multiwindow.map.nav.view.SplitConstraintLayout | `[0,660,582,984]` | `[6,666,588,990]` / VISIBLE |
| fb5c73a / id/dock_card_viewpager | androidx.viewpager2.widget.ViewPager2 | `[0,0,582,324]` | `[6,666,588,990]` / VISIBLE |

前两项内容宿主属于 fault_root_layout；fl_adas 是 cl_sr_card 的另一 child；dock 与 cl_sr_card 同属 ThemeConstraintLayout。VISIBLE 只指 View 标志，表格不证明遮挡顺序、实际像素或业务状态。其他选中直接宿主（包括零尺寸/GONE 的 dock 容器）在 `fresh-dock-card-hosts.json`，仅列标识和几何，不展开文本或媒体内容。

## 可下与不可下的结论

旧采样在普通祖先 left=0 的条件下观察到 SF 左偏一整卡宽，其已封存的不一致结论保持。新采样的普通父卡片已经左移同样宽度，足以解释该次标准几何与 SF 一致离屏；**不能将新 left=-582 倒填为旧根因**。两次之间没有完整事件记录，不能断言旧失配持续至新采样，也不能宣称曾恢复、如何恢复或重新出现。

两次均先采 View 后采 SF，不是原子同帧快照；主机采集区间也不是精确回调时间。未导出 mScreenRect、mRTLastReportedPosition、mRtHandlingPositionUpdates、animationMatrix、clipToOutline 等字段；标准属性不能覆盖 RenderNode/native 矩阵、私有缓存及事务先后。本轮没有观察 OEM callback 实参、事务执行或内部场景，因此不选定旧触发根因、不生成恢复修复、不认定 SR 正常或故障仍持续。

补充核对主线 19:05:42.916115–43.531429 的既有日志收据与原始 stdout：限定 PID=27122、最近 5000 行、MultiMainActivity/CardScrollLayout 的 `logcat -d` 查询 exit 0、stdout 29 字节、空 stderr；五个目标词匹配为 0。该有限结果**不能证明历史没有页切换**，本轮未重新查询日志。要区分谁触发这次布局，仍缺页切换的实际入站来源、页状态及其与 View/Surface 同步的事件证据。主线提醒存在多个 setOverridePage 静态入口，本轮未重审这些实现，也不选择其中一个作为已发生的触发者。

## 封存与只读核验

`COMPARISON.json` 汇总两次差异；`SOURCE-PINS.json` 给出原始来源摘要；`commands/compare.json` 记录本轮本地比较真实 exit 0。封存前复核来源、原始属性标量字节、SF 行和几何推导，清单位于 `SHA256.json`，收据位于 `SEAL.json`。只读验证不调用旧工具 main、不访问设备、不执行目标代码，也不写文件：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-position-fresh-comparison-20261110/verify_evidence.py'
```

可追加 `--expected-seal <交接摘要>` 固定清单摘要。核验成功仅表示本地证据交付一致，不能作为打包门禁、运行修复或内部绘制验收。
