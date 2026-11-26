# 同一维护工程的三个包型

唯一维护根为 `E:/muwindown/HozonMultiWindow-app-enhance`。修改功能时从 `src` 与 `target/decoded` 开始；历史隔离工程不作为维护分支。

| 选择值 | 功能 | 维护配置 | 授权身份 |
| --- | --- | --- | --- |
| `full` | 完整音乐增强、SR 增强及现有采集 | `metadata/profiles/full/` | 沿用 `com.hozonauto.multiwindow` |
| `sr` | SR 增强，无音乐增强、无采集；原车音乐仍保留 | `metadata/profiles/sr/` | 沿用 `com.hozonauto.multiwindow.sr-sample` |
| `music` | 音乐增强；SR 展示回原车行为，无采集；保留 F1/F10 | `metadata/profiles/music/` | `com.hozonauto.multiwindow.music-enhancement`；已通过本地完整构建和验包，尚无本轮实车验收 |

`sr`、`music` 的规范键分别是 `sr-sample`、`music-enhancement`。collection 是源码模块，包含在 full 中，不单独成为第四包型。流程验证产物也不是第四种套餐。

## 激活码与换包

三个稳定增强 ID 不随日期、构建号或普通版本更新改变。现有作者密钥、APK 签名和 Android 包名沿用；音乐包不另造作者密钥。

当前发码工具按作者公钥指纹、增强 ID 和 VIN 精确校验。因此完整包的码不能直接激活 SR 或音乐包，各包需要对应的码；同作者、同 ID、同车的普通更新继续使用原有效永久码。若一次购买允许用户使用多个包型，授权范围记一次，但各实际交付包仍分别签发并关联登记，不存在一个通用码。不能由包名相同推定跨包授权，也不能靠新增音乐 ID 撤销旧完整包永久码。

三个包仍使用同一 Android 包名，不能承诺叠加安装。不同增强 ID 间的车端导入替换、回退和激活信息保存行为尚缺实际验证；当前不承诺自动迁移授权。音乐包已完成本地生成与验包；暂停中的启动跟随修复仍未合入。交付后按实际 AEP 发码并登记，身份配置阶段不提前签发。

## 源码和共享宿主

`src/common/java` 为两份日志源码；`src/music/java` 为45份音乐源码；`src/sr/java` 为4份SR相关源码；`src/collection/java` 为5份采集源码。完整功能还包括 `target/decoded` 内的宿主方法与资源。

音乐包精确保留物理位于 sr 下的 TurnDiagnostics、SrRoutingDiagnostics、SrSurfacePositionDiagnostics 三份 F10 诊断源码。选源不能按文件夹整删：full 为54份功能源，SR为4份维护功能源加固定 Timing 辅助源，music为48份维护功能源加该辅助源；公共日志两份另计。

SR 与音乐的宿主裁剪由各自 `change-source.json` 的精确前后态定义。prepare 只将补丁结果写入新外部 control，维护根的 full 宿主保持原样。

## 入口与输出

调用原 `scripts/scope_source.py prepare --profile full|sr|music`，明确提供新的外部 `--control`、`--destination` 和原维护 `--reference-root`。它只准备声明和小型覆盖文件，不能批准、装配或构建。目标目录前缀分别为 `full-`、`sr-sample-`、`music-enhancement-`。

随后仍由原 isolation_workspace 装配、原日志和功能生成器生成、原 build_release 构建、原 verify_release 验包。各阶段使用真实输入、生成报告与独立审核；build 的75表示等待同成品验包审核，不代表重新构建。

原生成和发行入口接受 `--profile` 并核对当前配置。不能在默认 full 维护根直接传 `--profile music` 改写宿主；不一致会拒绝。三个包的最终附件进入各自隔离根的 `out/`；同根 `.work/` 保存生成与验包临时文件。工程顶层 `out/` 是既有维护发行成品，不会自动收纳每次流程验证的重复包。

## 验证与收尾

11月25日的 SR 功能包继续保留。11月26日完成的同功能 SR 流程验证已通过本地完整验包，无再次构建，不要求重新装车或发码。它只证明该次 SR 输入下的统一链路；music/full的新输入也已于11月26日完成实际生成、编译与同成品最终验包，接收见 [三包本地验证](three-profile-local-validation.md)。

2026-11-26 00:59已完成统一维护安装，主线核对367目标并接收；维护输入与源码保持原位。所有新模板均为 reviewed=false，报告待真实生成。没有实车证据时保持 runtimeVerified=false。同作者、同增强 ID、同车的普通更新沿用原有效码；不同增强 ID 分开授权。

临时验证输入、重复成品和可再生解包/编译载荷，在实际消费者结束后按精确清单清理；保留必要小报告、差异、接收与回退证据。`patches/logging-hosts`、ABI、生产 decoded、framework 原件和凭据继续按用途保护，不能整目录按日期删除。

本次实际收尾已清除 SR 流程验证根和两份旧装配副本，共95,177文件、逻辑3,445,755,510字节；卷可用空间实测净增3,652,886,528字节。19份必要报告、安装前像和原可用SR保留，台账已登记验证成品清理状态。小报告内旧绝对路径只用于历史查询，不代表可直接续跑已清的验证实例。

安装及本轮接收导航：`E:/muwindown/.work/four-profile-closure-20261125/`；实际安装清单位于 `E:/muwindown/.work/workspace-sr-first-validation-20261125/control/production-install/INSTALL.json`。这些位置用于查询过程，不是另一份日常维护源码。
