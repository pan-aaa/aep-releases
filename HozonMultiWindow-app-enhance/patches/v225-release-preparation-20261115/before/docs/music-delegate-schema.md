# music_delegate v1

仅用于当前卡片委托的2秒被动对账，不是播放器认证或业务通过回执。复用FollowDiagnostics既有单worker、16队列、F10容量/故障恢复写入；不新增线程或独立日志文件。结果变化/确认阶段变化立即记录，同selection/connection/card/result/confirmation的重复最多30秒一行。最多每2秒一次调用。count为累计调用数，suppressed为限流省略数，dropped为共享诊断队列/写入累计丢失数（可能也包含其他FollowDiagnostics标签）。seq是实际入队尝试序列；丢行不能当无故障。所有计数饱和，不回绕。

字段固定：v=1、pid、seq、mono_ms、selection、connection、desktop、card、observation、origin（0..3）、result（0..9）、metadata_changed（0/1）、playback_changed（0/1）、confirmation（0/1/2）、count、suppressed、dropped。全为非负signed64整数；pid/seq/desktop/count>0。没有包名、token序列化、曲名、原词、异常message、VIN或账号。metadata/playback变化标记仅result=1可为1；其他结果为0。result4/5/6确认阶段1或2，其余为0。

result：0未变化；1快照补发布；2仍在连接；3暂不可读/不能确定；4完整列表中选中包会话消失；5唯一会话token已更换；6同包多token歧义；7明确身份拒绝；8public路线读取权限撤销；9旧实例/代次/卡片失效。

4/5/6需在同Browser/stamp/card lease中两次相同结果与相同token集合（集合仅内存最多64个、从不入日志），间隔>=1500ms。UNKNOWN/正常/连接中/失效会清确认。2秒调度使正常确认约2秒；不承诺UI主线程拥塞时严格时限。

读取器candidate/project/scripts/export_delegate.py复用同时附带的f10_contract.py；后者仅把新tag加入已有合法F10 envelope集合，其余规则保持。必须一起部署。输入32路径参数、最多16文件/40MB/200000物理行/4096B单行、最多4096结果；输出<=4MB。拒绝字段增减/重复、非规范数字、未知enum、非法时间/F10恢复后缀、截断。输入partial/rejected/rows_omitted、suppressed/dropped需一同审查。输出必须为不存在的显式--output文件，不覆盖历史证据；不打印原日志。

当前新增tag真实车端样本0；只通过静态schema检查或旧日志零行扫描不能称实车正样本。
