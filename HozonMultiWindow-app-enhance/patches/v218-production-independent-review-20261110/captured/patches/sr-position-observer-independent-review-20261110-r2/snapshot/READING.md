# sr_position v1 读取约定

本候选未运行应用、设备或伪造运行样本。`sr_position` 是独立tag/schema，原 `sr_display v1` 不变；两者共享原SR预算、writer及F10，所以 seq 可交错、记录可被拒绝或轮转。缺记录不能推出没有布局、没有回调或没有画面。

每行是一次操作的最多8份快照，单固定8KiB scalar槽在 writer finally 释放前保持只读。process/owner/owner_epoch来自现有弱owner表；op为该进程位置观察的1..16号，不是业务请求ID。每owner最多2次、共享16弱槽；只读到显式稀疏事件时才武装。重入同Surface时合并最多一条额外事件，异Surface不配对，pending时只计丢弃。没有定时重试或强制刷新。

`mono_ns` 是本行终止/入队边界，snapshot[0]/[1]是各快照读取起止，`write_mono_ns`在原worker。所有属性按UI线程顺序读，非原子；公开View matrix不是RenderNode animationMatrix。mScreenRect为framework UI缓存，RTLast为读到的最近RT报告缓存；没有RT frame、新鲜度、callback或最终事务确认。不能把getLocationOnScreen与parent-space缓存直接相减来宣称根因。

快照stage：1原setOverridePage实际写字段后，2原fling终止requestLayout返回后，3武装窗口内第一次onLayout正常返回，4原showSurfaceView的setter返回后，5原尺寸动画$9/$11结束，6/7已有第一次/第二次preDraw，8无View读取的terminal。清理reason：1两个preDraw，2单次1秒清理，3detach，4捕获失败，5无Surface/未attach，6清理任务入队失败。1秒不是故障阈值。

`SCHEMA.json` 定义128个scalar槽。原始Long.MIN_VALUE表示未取得；离线工具转成null，0保留合法值。某次getter抛出时该行可能只有前缀，end_ns缺失则complete=false；随后仍尝试terminal并释放。缓存权限状态：0未探测、1访问可用、2无字段、3SecurityException、4读取/其他异常、5声明类型不符；只有0会做一次getDeclaredField/setAccessible，1允许继续读值，首次读失败永久关闭该字段。值为null与权限可用可同时成立，不能把缺值当零。

r2 对 Card 操作数按采样阶段记录可用性：stage 1/2/3 从宿主取得 current_page、override_page、moving，页码按有符号原值记录，真实 -1 必须保留。scroller_finished 只有实际取得的布尔 0/1 才写入；宿主无 mFlingRunnable 时传入的内部 -1 只对此布尔操作数表示未取得，槽6保持 Long.MIN_VALUE。stage 4/5/6/7 没有读取这四个 Card 操作数，槽3..6均保持 Long.MIN_VALUE；stage 8同样不读取。先初始化缺失槽，再写成功取得的值；Throwable 路径不补占位或历史值。序列化照原样写出有符号 long，导出器只将 Long.MIN_VALUE 转为 null，不把任意 -1 转为 null。布局/header/stride未变化，应按生产候选来源区分旧r1，不能将旧占位记录重新宣称为读取成功；本次仍无真实正样本。

本最小应用候选收敛到7个原方法/5宿主，不加offset逐帧hook、holder callback或framework listener；这些阶段仍缺失。scope搜索最多64个View、深度8；变换链从SurfaceView自己开始、向父链最多读12层计数，最多保存3层（自身及两个父层），flag标截断。原生场景、合成像素、RT事件一律unknown。没有Surface generation/layer身份，不跨重建认定同一native层；缓存也不能直接匹配SF某层。

离线工具由新parser与逐字节保留的原受限IO模块组成：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-position-observer-candidate-20261110-r2/candidate/scripts/offline_sr_position_export.py' --input 'E:/absolute/real-F10.log' --output 'E:/absolute/new-output.ndjson'
```

必须给绝对本地路径；不覆盖已有输出。至多16输入、32MiB总读取、262144物理行、512观察、32进程/512owner、16MiB输出，数据payload32KiB上限对应36KiB物理行（含F10 envelope/recovery）。字段顺序、固定值、signed范围、rows×128、stage/时间顺序与capability均严格验证；输出含来源行号/偏移/hash，拒绝、IO、截断与未扫描信息。原sr_display的8KiB上限和schema未放宽。

本轮只做离线语法/生成源契约核对；没有真实sr_position正样本，因此不声称导出器的现场接收/运行已通过。该接缝可供后续受权现场数据导出，不负责取设备日志。
