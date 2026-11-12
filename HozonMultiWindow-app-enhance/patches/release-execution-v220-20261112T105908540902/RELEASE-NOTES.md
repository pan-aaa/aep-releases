# V2.0.20 三修同包发行收据

状态：passed。唯一完整入口执行一次，实际退出码：0。
build-id：multiwindow-05.33.33-20261112-110056314。冻结摘要：84824fec69cff9e5125f6ea557adfbd66a6c4d03695a33f569fd3e03b07e4c02。

用户更新对比基线：1109-1433，即V214 / multiwindow-05.33.33-20261109-143339633 / 多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1109-1433.aep。精确旧新签名APK比较及自该基线以来完整通俗总结由主线接手；以下只描述本次紧急修复，不将它冒充全部跨版本差异。

本包修复：A→B成功绑定后释放旧手动抑制，使回到A可重新跟随；已明确选中的吒友在会话销毁后，依据同包唯一且确认播放的新会话恢复观察；修正网易有词暂停后的歌词保留/退休与显示失效路径。新增最小null定位及三修诊断，便于按真实进程、选择与连接关联。

APK/AEP静态检查已通过；这不表示实车修复已通过。待驻车逐项验证：A→B→A；明确选吒友后清理重开不点卡片；网易有时间轴词暂停超过5/15/30秒再恢复/拖动/切曲切源；真实新诊断落盘和离线导出。

应用增强身份、作者及原激活范围由完整入口核验；未发新码。冷历史/自动选择、同包多会话、所选会话状态不完整、卡片长期不存在、直接供词消歧及SR根因等边界未扩大承诺。

四产物（路径、字节、SHA256）：

- E:\muwindown\HozonMultiWindow-app-enhance\out\multiwindow-05.33.33-20261112-110056314.apk | 207300614 | b954ef60d9fa7d3feaf71974838488a8906bef30f9a3f28c606d4fc807a95a8e
- E:\muwindown\HozonMultiWindow-app-enhance\out\多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1112-1100.aep | 207315663 | 45c5537eb46002ad09de32a13dd10af9b84fdd3289cf4d139bf9a351758abe04
- E:\muwindown\HozonMultiWindow-app-enhance\out\multiwindow-05.33.33-20261112-110056314.json | 2165843 | 7f9026df05350f28b647094383eda0ea561a00a23ef497bd9ec95a60cdd62b78
- E:\muwindown\HozonMultiWindow-app-enhance\out\multiwindow-05.33.33-20261112-110056314.aep.json | 1228 | 2245a81bcecdadacc30eff4bb574a5291f287b3124559f22d106bc55bc087f4d

原始审计：E:\muwindown\HozonMultiWindow-app-enhance\.work\release-20261112T110005938。原始stdout/stderr及审计收据副本保留于本执行目录。
AEP生成自检与独立结构检查分别记录；未作full信封解密。未推车、未发布、未操作Git。
