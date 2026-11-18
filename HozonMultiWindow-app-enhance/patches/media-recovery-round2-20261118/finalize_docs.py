"""Record verified static outcomes and append the work log without rewriting history."""
from pathlib import Path
import hashlib
import json
P=Path(__file__).resolve().parent
R=P.parent.parent
def read(p):return json.loads(p.read_bytes())
def digest(data):return hashlib.sha256(data).hexdigest()
i=read(P/'INTEGRATION.json')
assert i['status']=='media_recovery_round2_static_integration_verified'
assert i['strictReadbackEqual'] and not i['reviewed'] and not i['runtimeVerified'] and not i['fullApkBuilt']
assert len(i['changedProductionInputs'])==14 and i['rawChangedClasses']==10 and i['executableChangedClasses']==5
for axis in ['standards','spec']:
    base=R/('patches/media-recovery-round2-'+axis+'-20261118')
    for name in ['RESULT.json','TOOLS-REVIEW.json','TOOLS-REGISTER-REVIEW.json','GENERATED-RECEPTION.json']:
        review=read(base/name)
        assert all(review[level]==0 for level in ['P1','P2','P3'])
doc=R/'docs/media-static-recovery-round2-20261118.md'
assert not doc.exists()
text=f'''# 第二轮媒体恢复修补与静态验收

2026-11-18。继上一轮关闭歌词Binding重建修补后，本轮继续定点追踪Browser断开恢复、吒友控件、暂停状态机及视图生命周期，新增修补两项静态可达缺陷。

- **暂停会话的恢复凭据遗漏**：异步Browser连接时先交付空seed，成功attach后没有补交；后续非销毁失败返还观察权时，同一合法token已暂停便被误当新token拒绝。现在成功attach经原route/stamp/CardLease/holder门补交严格seed，保持身份、权限、唯一token、销毁失效及新token必须PLAYING规则。
- **吒友控件单独关闭后持续未知**：一次独立读取失败可关闭NetaControls，而Browser继续有效；原对象只能等重新attach。现在后续真实metadata/playback callback通过原valid后，可重建已关闭且未收到sessionDestroyed的控件实例，完整重新准入。旧pending/nonce/状态不转移，收藏/模式变更仍须原点击门；被动对账不注册或重建，旧S01回调静默限制保持。

暂停状态机和视图两路未发现新增静态可证缺陷；已追踪Held恢复、同曲缓存回投、绝对进度投影、metadata清除、pre-draw重投、detach/reattach租约和seek归属。没有放宽精确暂停位置、ingress或隐藏rest资格，也没有据此关闭现场问题。

规范、规格两轴分别完成源码、工具、工具修正及实际生成接收，P1/P2/P3均为0。原生成器实际执行一次并退出0：48源、209类；10类字节变化中只有5类有列明的执行/新增方法变化，其余为精确桥接重编号或调试位置。新增一字段、三业务方法及两个编译器bridge均按白名单核对，其余类/字段/方法保持。

真实{i['actualHostDefinitions']}宿主定义、{i['sdkDefinitions']}SDK定义无ABI错误或未解析继承成员；五个API28命令均退出0，209类严格回读一致，验证期间生产未变。生成报告`{i['generation']['path']}`，SHA256 `{i['generation']['sha256']}`；选定闭包DEX SHA256 `{i['assembledDexSha256']}`。

差异检查器首次执行因协调者把默认`.registers`误写为`.locals`预期而退出1。保留两份工具前像后，仅修正两条精确寄存器声明，经两轴增量审查并重新执行exit0。没有重跑生产生成器或改写失败断言的保护范围，详见CHECKER-REPAIR.md。

最终{i['productionInputs']}项完整生产输入中仅3份Java、10份生成smali和release-plan变化。累计{i['cumulativeAllowedChanges']}项允许变化、{i['protectedHistoricalInputs']}项历史保护及原宿主覆盖合同通过；三处原有无关dirty保持。release-plan只更新生成绑定与相应累计摘要，保留reviewed=false、版本及发行状态。

本轮静态实施、审查、生成和集成验证完成。两车离线，尚未执行新源码的完整APK/AEP构建或实车验收；不能把这两项静态缺陷认定为两车现场根因。歌词空白/暂停保留/滚动平滑、吒友请求回复及metadata确认、自然冷启动/跨源/专辑消歧和SR回归仍等复发日志、事件区间或后续实际运行验证。当前不重试ADB、不索要现时日志、不运行单元测试、不合成车辆事件。

证据：[计划](../patches/media-recovery-round2-20261118/PLAN.md)、[候选差异](../patches/media-recovery-round2-20261118/candidate.diff)、[生成差异](../patches/media-recovery-round2-20261118/GENERATED-DELTAS.json)、[宿主与回读](../patches/media-recovery-round2-20261118/validation-candidate/REPORT.json)、[最终集成](../patches/media-recovery-round2-20261118/INTEGRATION.json)。
'''
doc.write_text(text,encoding='utf-8',newline='\n')
work=R/'docs/app-enhance-work-log.md'
old=work.read_bytes()
append=f'''

## 2026-11-18 第二轮Browser及吒友控件恢复静态集成

用户继续要求修复。沿用app-enhance、系统化调试、并行双轴审查及完成前验证；两车离线，root唯一生产/Git写者，三个调查子代理及两个独立新上下文审查子代理分工。Browser调查证实async attach成功后漏补seed，导致同token暂停在非销毁失败后被当新token拒绝。root证实NetaControls暂时读取失败单独close后，Browser后续合法callback仍永远复用closed适配器。最小组合候选3源：attach经既有精确门补交严格seed；真实metadata/playback callback合法后只重建closed且非sessionDestroyed控件。所有原身份/版本/权限/唯一token/成员/lease和新token PLAYING门保留；被动对账不重建、不新增轮询或mutation，不复活旧请求状态。

暂停及视图两路分别固定16/18份输入，未发现新静态可证业务缺陷，无业务候选。保留精确暂停位置、ingress、hidden-rest及seek真实证据门。源码与工具两轴P1/P2/P3均0；apply实际exit0并重核完整14733输入及三原dirty后仅应用3份Java。原生成器一次exit0，报告{i['generation']['path']} SHA{i['generation']['sha256']}，48源209类。首次inspect因root写错bridge frame预期exit1，前像及失败记录保留；只把两条.locals0改为精确.registers1/2，两轴独立增量审通过，inspect重新exit0：10类原始变化、5类业务/新增执行变化、12个旧bridge精确重编号，其余类字段方法保持。

真实host/API28验证实际exit0：{i['actualHostDefinitions']}宿主、{i['sdkDefinitions']}SDK，ABI errors/unresolved空，五命令0、209类严格回读一致且生产在验证期间未变；DEX{i['assembledDexSha256']}。两轴独立接收实际生成、闭包、bridge和回读，root接收器逐项复核pin并exit0。finalizer实际exit0：{i['productionInputs']}生产输入仅3Java+10smali+release-plan变，累计{i['cumulativeAllowedChanges']}项允许变化、{i['protectedHistoricalInputs']}历史保护及原覆盖合同通过，三无关dirty摘要保持。release-plan仅生成绑定/对应累计摘要变化，原LF及reviewed=false保持，版本及发行批准不变。

无ADB、设备/播放操作、网络访问、单元测试、合成车辆日志事件、完整APK/AEP或推送。静态修补及集成验证完成，不能认定两车现场根因或实车通过；真实歌词/滚动/吒友控制及冷启动跨源、专辑/SR验收继续开放，按用户后续复发日志/事件区间收证。结果docs/media-static-recovery-round2-20261118.md，本轮完整证据patches/media-recovery-round2-20261118及双轴审查目录。
'''.encode('utf-8')
with work.open('ab') as f:f.write(append)
assert work.read_bytes()==old+append
receipt=dict(path=work.relative_to(R).as_posix(),beforeBytes=len(old),beforeSha256=digest(old),appendedBytes=len(append),afterSha256=digest(old+append),oldPrefixPreserved=True,
    doc=dict(path=doc.relative_to(R).as_posix(),sha256=digest(doc.read_bytes())))
with (P/'WORKLOG-APPEND.json').open('x',encoding='utf-8',newline='\n') as f:json.dump(receipt,f,ensure_ascii=False,indent=2);f.write('\n')
print(json.dumps(receipt,ensure_ascii=False))
