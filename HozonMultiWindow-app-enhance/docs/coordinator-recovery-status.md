# 调度会话恢复取证

2026-11-08。目标聊天`01a1b3c4-239e-7ee1-9341-14ede327f2ed`（调度），最近实际回合仍failed：`function_call_output requires call_id on HTTP requests; continuation via previous_response_id is only supported on Responses WebSocket v2`。状态后续读为idle不代表已恢复，尚无成功回合。

原rollout可读；最新压缩之后两条跨会话function_call_output缺call_id，与报错吻合。尚无请求级抓包，不能确定客户端或转接服务责任，也不能据报错断言HTTP一律不支持previous_response_id。

原记录已完整复制至本地`C:/Users/W/.codex/backups/thread-recovery/01a1b3c4-239e-7ee1-9341-14ede327f2ed/20261108T212215/`。备份34085370字节，SHA256 `b83266c45be7f300da917bc927a17c211845404fc3e1c3d38f5aa053651b2a65`，复制前后源大小/mtime及两份摘要一致；源未修改。备份包含聊天内容，留在本地，不提交仓库。

已核实当前codex.exe生成的协议包含thread/compact/start，参数只有threadId。现有聊天工具未暴露该方法；Computer Use初始化失败，重置后仍报“failed to write kernel assets: 系统找不到指定的路径”。本地app-server proxy也无法连接默认control socket，且该control目录不存在，暂不能调用运行中服务的单会话压缩。没有另起服务抢写同一记录。

现阶段结论：可读和可备份，未证明能原地恢复，也未证明必须重建。下一步优先从原聊天的受支持入口压缩并验证一个成功回合；若压缩不可用或仍失败，再以仓库地图、冻结和最新发行收据整理新调度交接。新建聊天需用户明确要求。原聊天不删除、不猜配call_id、不直接改SQLite/rollout、不切全局provider。

V211已绕过该派发故障由原唯一builder完成，见[发行说明](diagnostics-v211-package.md)，不因恢复调度重复构建。
