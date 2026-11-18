# 生成差异校验器的寄存器声明修正

原生成器唯一一次执行已退出0，报告`.work/feature-generation-2dmdukg6/report.json`，SHA256 `56672ce6f561c8aa673cfbf24d32763fb31df1610b9aa35e3940f1f868b1ccb0`。没有再次运行生产生成器。

inspect_generated.py首次执行（session39868，chunk505517）实际退出1，在新增BrowserSession.access$900的精确bridge body检查失败。协调者错误地把预期写成`.locals 0`；默认生成器实际输出`.registers 1`，布尔setter相应为`.registers 2`。全部调用指令及参数形状相同。修正仅替换这两条精确frame声明，不增加可接受格式、不改生产/生成结果或严格回读器。

失败工具前像固定于before-checker-fix/inspect_generated.py，SHA256 `4da9a53c051694f1fb2db7e72ea93c75b717e02e90e50ef1060b17ace63ef207`。接收器前像同时固定，SHA256 `57904a9713a5ab05125852377be5968e141faefa5ffa7f1be11a0630ebc7dc65`。原TOOLS-REVIEW收据不覆盖；两轴另写TOOLS-REGISTER-REVIEW固定新checker和新接收器。接收器仅对这两个明确旧pin要求保留前像和新独审，不忽略其他失效pin。

本记录是静态工具执行失败，未生成应用/媒体/车辆事件或合成设备日志。后续复核必须重新执行差异校验器，并以实际exit0和GENERATED-DELTAS.json为准。
