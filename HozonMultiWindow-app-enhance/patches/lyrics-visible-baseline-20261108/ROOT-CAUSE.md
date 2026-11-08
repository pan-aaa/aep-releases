# 卡片歌词绘制提前退出

本轮最小修复针对已定位的绘制分支缺陷；不是将所有无词现象归为同一原因。

## 实际证据

- 1540 V2.0.8真实运行摘要已经独立验证；同成品全量续验16:44:09退出0。
- `netease-controlled/first-history.txt`：16:47:50.956 `request_matched`，16:47:55.983 `host_present`。30秒记录又在16:48:17.154及22.164出现 `host_present`。这证明现有供词/提交路径至少曾执行，不能一概解释为接口没有返回。
- 同目录16:47与16:48两张有效截图均见原生网易《一程山路》及卡片当前元数据，但卡内歌词为空。16:47:59至16:48:09有 `host_no_document`，因此不把所有时点的空白都归因于同一个绘制调用。
- `LyricHost` 将 `SmallLyricView` 加入实际音乐卡片 `root.getOverlay()`。`present` 检查真实root附着/可见、empty/panel、有效文档和卡内边界后调用 `setFrame`，随后才记 `host_present`。
- `SmallLyricView.onDraw` 却在任何drawText之前检查自己的 `isShown()`，`run` 也用该判断决定刷新。

## 平台来源与推导

AOSP 的 OverlayViewGroup 不作为宿主的普通子节点，构造只保留宿主和attach信息；绘制和失效直接跟随宿主。View.isShown()则只沿普通parent链走，遇null返回false。因此Overlay里的歌词子View会沿自己的parent走到无普通parent的OverlayViewGroup而返回false，导致当前onDraw提前结束。此处是源码路径推导；尚未从车机定制framework重新提取方法，也没有把本地静态推导称为已修复的实车画面。

一手来源：

- https://android.googlesource.com/platform/frameworks/base/+/fd27ae961197d03f2e24dd88d2e94dadefad896a/core/java/android/view/ViewOverlay.java
- https://android.googlesource.com/platform/frameworks/base/+/d5bf3ed/core/java/android/view/View.java
- https://android.googlesource.com/platform/prebuilts/fullsdk/sources/android-30/+/refs/heads/androidx-room-release/android/view/ViewOverlay.java

## 最小改动

仅SmallLyricView两处使用共同的drawableNow：附着、View自身VISIBLE、所属窗口VISIBLE。真实宿主的root.isShown和全部卡片几何检查仍由LyricHost完成；绘制仍在同一卡片Overlay内。加一个固定 `view_draw` 计数，复用现有5秒限频及计数饱和；事件仅说明onDraw已执行到drawText循环之后，不证明最终屏幕可见。

不改变供词准入、曲目身份、5秒真实样本、清词/销毁、卡片大小、第三方路由或播放控制。未加入独立WindowManager窗口。后续仍需新包截图确认文字在卡片内，并单独核对供词中断的 `host_no_document`。

## 验证约定

先保存两个Java的before字节和候选差异，再按既有工具真实Java/D8生成、ABI/寄存器/生成闭包及最终签名APK核验。运行与画面通过分别记录，不新增或运行单元测试。当前候选不自动安装，不覆盖1540及旧失败审计。
