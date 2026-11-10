# V219 工具准备交付

状态：工具候选已完成静态准备，待主线工具审查；不是生产集成、发行或 SR 恢复接收。

本次唯一写入目录为 E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-routing-release-tools-preparation-20261111/。未改生产 target/metadata/scripts、既有封存或 Git；未运行设备命令、中央 Java 生成、Android 编译、完整构建、单元测试或任何未来应用/收尾/批准入口。

交付 apply_reviewed.py、verify_combined.py、finalize_production.py、freeze_inputs.py、公共静态检查、精确顺序 runner 和 README。不可变输入与未来 execution/ 回执分开；apply 显式要求 --apply 和经主线核对的候选摘要。已有执行或部分失败目录拒绝覆盖。正常流程在最终独立生产审查前保持 reviewed=false。

真实只读结果：

- 捕获命令退出0（4f0874/e0e586），14,634 生产输入与 V218 验证冻结逐项相等，inputset 69eaa971c9efb95422e3a7e2b09294a2ee8d9c3c65355c71e1f9296f92446a85；固定 53 个只读依赖及六份来源封存。
- 首次 inspect_candidate.py 退出0（96d1ed/42c35d）；最终修订后的 inspect_candidate.py 退出0（bd5a3d/e3c272）。八目标前像和准备稿、21 方法、114 未选方法、既有历史前像均通过核对。
- 实际扫描三个 smali 根共 11,241 份 .class 声明，无跨根重复。当前 136 个生成描述符在预期位置；八新增描述符缺席，相关族无多余类；81 个 OEM 受保护类摘要一致。二进制 DEX 未检查。
- 完整生成预期为 36 份 Java / 144 类，源、路径、描述符及逐项摘要固定；其中受影响族为 21 类。生成必须由主线未来真实运行，当前不是 144 类实际生成通过。
- nine Python entry/support ASTs parsed in the final preparation record; the later delivery verifier also parses the pinned platform_abi.py support copy. The combined adapter text parsed with SHA256 b8ec49a42a2692c86d724ddefc75b156da364efb6b55e00e79038561d65ea32d; it was not executed.
- PowerShell runner 仅语法解析，0 错误、24 条顶层语句（0923ee），未执行。

历史比较始终绑定 2026-11-06 18:57 的真实发行记录 edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f。旧前像保持，未来只为 MainActivity$12 在与真实历史输入仍相同时新增一份快照。不把 previousRecord 提前到 V218。

未执行项：主线工具独审、生产应用、完整生成、组合 SDK/OEM/汇编验证、最终独立生产审查、批准/冻结、唯一完整 APK/AEP 构建及最终包检查、实车验收。上述状态不得由本次 AST/只读前检推导为通过。没有新实车样本，SR 根因及恢复仍未证明。

候选最终摘要见 SEAL.json，并须与交接消息给出的具体摘要对照。最终验封工具 verify_delivery.py --manifest-sha256 --preflight 会再次只读核对候选全集、来源、准备前像与当前库存；封存后的真实命令退出码另在交接消息报告，避免往已封目录追加结果改变接收身份。
