"""Seal final evidence/handoff. Refuses stale generation, validation or candidate hashes."""
from pathlib import Path
import hashlib,json,sys,datetime,shutil
P=Path(__file__).resolve().parent;R=P.parents[1]
assert len(sys.argv)==3
g=P/sys.argv[1];v=P/sys.argv[2]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
load=lambda p:json.loads(p.read_bytes())
f=P/'SOURCE-FREEZE-r3a.json';freeze=load(f);generation=load(g);validation=load(v)
assert generation['status']=='passed' and not generation['installed'] and generation['inputsUnchanged']
assert validation['status']=='passed' and validation['sourceGenerationSha256']==sha(g)
assert validation['strictGeneratedDebugOnlyReadbackEqual'] and validation['hostAllInstructionsAndOrderedExceptionCoverageEqual']
assert validation['hostDiagnosticFirstHandlerChecks'] and not validation['runtimeVerified']
assert all(sha(P/'candidate'/p)==h for p,h in freeze['candidateFiles'].items())
assert all(sha(R/x['path'])==x['sha256'] for x in generation['sources'])
assert generation['executionAdapter']['sha256']==sha(P/'run_generation.py')
baseline=load(P/'BASELINE.json')
assert all(sha(R/x['path'])==x['sha256'] for x in baseline['files'])
assert all(x['exitCode']==0 for x in generation['commands']+validation['commands'])
staging={}
for item in freeze['changedFiles']:
    if not item['relativePath'].endswith('.smali'):continue
    path=P/'candidate'/item['relativePath']
    relative=Path(item['relativePath']).relative_to('target/decoded/smali_classes3')
    staged=v.parent/'smali'/relative
    assert sha(staged)==item['sha256']==sha(path),'Staging host differs from frozen source'
    staging[str(staged)]=sha(staged)
assert len(staging)==2
scripts=['run_generation.py','validate_candidate.py','exception_topology.py','HostHandlerAudit.java','review_candidate.py','row_budget.py','sidecar_budget.py','edit_candidate.py','write_delivery.py']
evidence=['SOURCE-FREEZE-r3a.json','BASELINE.json','STATIC-REVIEW.json','SOURCE-EDITS.json','ROW-BUDGET.json','SIDECAR-BUDGET.json','candidate.patch']
def link(name,needle=None):
    path=P/name
    line=1
    if needle is not None:
        lines=path.read_text(encoding='utf-8').splitlines();line=next(i+1 for i,s in enumerate(lines) if needle in s)
    return '['+path.name+':'+str(line)+']('+path.as_posix()+':'+str(line)+')'
J='candidate/target/java/com/hozonauto/netahome/dockcard/media/sources/'
C=lambda needle:link(J+'RouteChainDiagnostics.java',needle)
D=lambda needle:link(J+'FollowDiagnostics.java',needle)
S=lambda needle:link(J+'SourceRuntime.java',needle)
M=lambda needle:link(J+'OemMetadataSnapshot.java',needle)
responses=[
('r1 P1入口expire/旧链替换及等snapshot',C('static void route(')+' 与 '+C('static void maintenance('),'入场不回收；原同次替换reason6先完成，回调finally才维护。正常终态优先；未知链两阶段censored恢复，非业务超时。反例：10秒边缘A被B替换，A记录306而不是900；commit0等snapshot不被10秒入口回收。'),
('r1 P1 tryLock/损失归因',C('static void loss(')+'、'+D('static void chainTask'),'无tryLock；锁内固定标量/小数组，锁外原16槽排队/worker拼串；损失category、seq、cause同锁写入，最后四项完整tuple，旧历史可覆盖。反例：并发metadata/registration不能因抢不到诊断锁直接吞掉终态；队满仍可损失并可归因，非无损。'),
('r1 P1 snapshot13与replay失败',C('boolean terminal=')+'、'+C('c.snapshotSeq=seq'),'reason13不闭链，worker_early=1持续到既有真实终态；event10/reason1且真实parent闭链。反例：worker13之后timeout1仍同seq总结；invoke失败不等不存在的timeout。'),
('r1 P2 selected/snapshot/root/follower/成员',C('c.endSelection=')+'、'+S('RouteChainDiagnostics.delivery(notice.traceSequence')+'、'+S('RouteChainDiagnostics.member(notice.traceSequence,catalog'),'实际入/终selected与epoch，真实snapshot子seq/parent；root仅原比较已执行才记notice_root_match，否则-1；follower仅原分支结论；catalog miss=0。公共成功投影独立correlation_only。'),
('r1 P2 controller引用不是token',link(J+'PlaybackSourceFollower.java','boolean acceptsOem(int id, boolean externalSelected,')+'、'+C('old_token_state=-1'),'PlaybackSourceFollower恢复原像，SHA af7b84f6001a540997e7983ae8fca7b4844c1c748115f41f4bf2c381c3b1a592；无新增controller扫描/token/getter。旧精确token状态和playing身份unknown，总sessions/playing沿原采样。'),
('r1 P2期限采样',S('long remaining = OEM_PENDING_MS')+'、'+S('int staleReason='),'remaining/fresh/staleReason均先于新增delivery旁记；原表达式和postDelayed remaining保留。不能承诺插桩零调度开销。'),
('r1 P2 metadata时间/发布',M('int diagnosticGate=-1')+'、'+M('} finally {'),'新增gate旁记在finally，原Packet时间戳/发布/主线程deliverNative完成及退出原monitor之后执行，所有旁记异常隔离。getter旁行与gate旁行不代表严格先后；拒绝门不补读getter。'),
('r1 P2窗口/注册槽/1024',C('if(window==0')+'、'+C('if(r==null){registrationDrop++')+'、'+D('String complete=row+'),'固定10秒窗口、4活动观察槽；非滚动窗口。4注册owner不回收，饱和drop/unknown；identityHash仅本机匿名提示，provenance_unknown。完整music_chain1006，最后追加queue_drop后检查1024；health976保守上界。'),
('r1实际宿主DEX/ABI',link(str(v.relative_to(P)))+'、'+link(str((v.parent/'logs/actual-host-handler-audit.stdout.txt').relative_to(P))),'真实SDK/宿主解析、API28汇编、DEX回读；五处诊断首handler Throwable，原注册首handler RemoteException，handler入口move-exception。生成类原严格比较；宿主完整非catch行+逐边界有序异常覆盖等值，仅try分组语法归一化，raw差异保留。'),
('r2 P1生命周期开放槽/有界恢复',S('RouteChainDiagnostics.lifecycleGap();')+'、'+C('static void lifecycleGap(')+'、'+C('static void maintenance('),'保留原针对实际pending的reason11；原清理后标gap2，仅相关缺口，不能认证并发被删seq。30秒无阶段先gap1，至少再10秒未进展才censored1/terminal-1；真实阶段清gap。入口finally与既有tick触发；无触发不主动恢复，超窗晚到不补记。健康open=seq:event:reason:age:gap。'),
('r2 P2健康快照/下游损失',C('values=new long[17]')+'、'+D('String complete=row+'),'入口、metadata、分类loss、环、cursor、open同锁取快照，worker只用快照；errors是该点原子读。queue_drop是worker格式化时全局读，非同一时刻。ssLog无接收回执，须结合现有perf_health的全局DROP_BUSY/RATE/FULL/ERROR等；零D1计数不能证明落盘。'),
('r2 P2公共投影成功预算',C('if(reason!=8||publicRows>=4)'),'仅post-projection reason8消耗4行成功预算；省略attempt/拒绝/第5个成功累计drop并保留最后seq/reason。旧丢失历史仍可被后续省略覆盖；projection始终parent0/correlation_only。'),
('r3唯一P1锁外gap取时',C('c.gapAt=Math.max(now,c.lastAt)'),'r3a相对r3仅此一行。既有诊断LOCK内取时并max当前lastAt，消除gapAt旧于lastAt永久不恢复的交错；不修改业务锁/时钟/排程。')]
review='# D1最终逐项响应（r3a）\n\n只读源码反例与静态验证，不是设备复现。独立审查结论由主线读取，本文件不自行宣称独审通过。\n\n'
for title,where,result in responses:review+='- **'+title+'**：'+where+'。'+result+'\n\n'
(P/'REVIEW-RESPONSE.md').write_text(review,encoding='utf-8',newline='\n')
commands=[dict(stage='generation',**x) for x in generation['commands']]+[dict(stage='validation',**x) for x in validation['commands']]
sizes={}
for name in ['before','candidate','generation','host-methods']:
    sizes[name]=sum(x.stat().st_size for x in (P/name).rglob('*') if x.is_file())
delivery=dict(schema='media-follow-D1-r3a-delivery-v1',at=datetime.datetime.now().astimezone().isoformat(),
    status='candidate_ready_for_mainline_review_not_installed',candidateAggregateSha256=freeze['candidateAggregateSha256'],
    freeze=dict(path=str(f),sha256=sha(f)),baseline=dict(path=str(P/'BASELINE.json'),sha256=sha(P/'BASELINE.json'),pinnedInputs=len(baseline['files']),productionInputsUnchanged=True),
    changedFiles=freeze['changedFiles'],toolAndEvidenceSha256={name:sha(P/name) for name in scripts+evidence+['REVIEW-RESPONSE.md','REVIEW-RESPONSE-r3a.md']},
    generation=dict(path=str(g),sha256=sha(g),status=generation['status']),validation=dict(path=str(v),sha256=sha(v),status=validation['status'],
    strictGeneratedDebugOnlyReadbackEqual=True,strictWholeClosureDebugOnlyReadbackEqual=validation['strictDebugOnlyReadbackEqual'],
    hostOrderedExceptionTopologyEqual=True,hostDiagnosticFirstHandlerChecks=True,assembledDexSha256=validation['assembledDexSha256']),
    actualStagingHostSha256=staging,
    commands=commands,spaceBytes=sizes,freeEBytes=shutil.disk_usage(P).free,
    budgets=dict(activeChains=4,admissionsPerFixed10000ms=4,metadataRowsPerFixed10000ms=4,projectionSuccessRowsPerFixed10000ms=4,registrationRowsPerFixed10000ms=4,
      registrationOwners=4,lossHistory=4,existingQueueWaitingSlots=16,existingQueueWorkers=1,musicChainMaxChars=1006,healthMaxChars=976,finalRowLimit=1024),
    runtimeVerified=False,unitTestsRun=False,syntheticEvents=False,deviceOperations=0,fullApkBuilt=False,productionWrites=False,gitOperations=0,
    limitations=['Fixed windows are not rolling windows','No trigger means no active recovery','Censored late terminal not reconstructed','Last four loss tuples overwrite older history','F10 downstream has no ack; consult perf_health global counters','No authenticated registration/event provenance or token identity','No route/pending/member/schedule changes; C1 remains'])
(P/'DELIVERY.json').write_text(json.dumps(delivery,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
handoff='''D1最终候选为r3a，仅供主线复核和后续集成。本会话未合生产、未Git、未出完整APK/AEP、未设备、未单测或合成事件，也未宣称独审通过。\n\n'''
handoff+='冻结总摘要：'+freeze['candidateAggregateSha256']+'。'+link('SOURCE-FREEZE-r3a.json')+' 列57文件逐项SHA及6个实际差异；'+link('BASELINE.json')+' 冻结157生产输入，本次交付时全部重新核对一致。宿主前像及三方法前后片段见host-methods，精确补丁 '+link('candidate.patch')+'；Java移除旁记后/宿主移除D1块后原代码投影一致，见 '+link('STATIC-REVIEW.json')+' 和 '+link('SOURCE-EDITS.json')+'。PlaybackSourceFollower与before字节相同。\n\n'
handoff+='同源生成：'+link(str(g.relative_to(P)))+' SHA '+sha(g)+'；'+str(len(generation['commands']))+'条真实命令全exit0。宿主核验：'+link(str(v.relative_to(P)))+' SHA '+sha(v)+'；'+str(len(validation['commands']))+'条命令全exit0。SDK/真实宿主ABI、参数字数、API28汇编、实际DEX handler均通过静态检查。生成类全部保持既有严格debug归一化比较；仅宿主$2的嵌套try源区间被DEX拆分，raw比较并非完全相等，保留RAW-READBACK-MISMATCHES.json。两宿主采用完整非catch规范化行及每个边界的有序异常覆盖向量比较，绝不忽略指令、分支、异常类型/目标/优先级。审计实录 '+link(str((v.parent/'logs/actual-host-handler-audit.stdout.txt').relative_to(P)))+'。所有完整argv/退出码、adapter/validator/异常拓扑/driver SHA在 '+link('DELIVERY.json')+'。\n\n'
handoff+='以前失败保留：f-i7qo5frq/f-o78h37qo为沙箱目录权限；validation-r2为报告读取权限；validation-r2-elevated1为Windows反斜杠路径比较，修复只统一Path.as_posix并保留等值断言；validation-r2-elevated2三命令exit0后仅宿主$2原始try分组严格比较不等；validation-r3-final为审计driver namespace不匹配固定apktool（已据RuntimeDex修复）。旧r1/r2/r3成功生成均非最终r3a验收。失败日志/报告保留，不删除失败检查。\n\n'
handoff+='本次只实现四条有界通知链旁记，复用原16等待槽/一个worker/F10出口，无新文件/线程/常驻扫描/媒体文字/业务查询。真实terminal与观测censored分开：旧pending同次替换优先；snapshot13等原timeout，replay失败闭链；未知生命周期/无进展先gap再至少10秒宽限，仅观察槽恢复。完整行1006/health976，上限都在追加queue_drop后检查1024；每事件槽只保留最后reason/dt，dt封顶10000，worker_early单列。实际时间可由at/end/gap_at及健康age分析，非合成数据。\n\n'
handoff+='容量与损失：4活动链、每固定10秒最多4准入；meta4、公共实际成功4、注册4，各自固定10秒；注册owner4不回收；健康至多每10秒一行且仅已有入口/turn触发。固定窗口边界可能相邻跨窗突发，非任意滚动限额。最后4条loss=(seq,kind,cause)同锁完整记录并快照；kind0链/1metadata/2projection/3注册/4健康，cause1拒队/2格式化或任务异常/3超长/4可传播sink异常/5route观察异常。超过四条历史可覆盖，分类累计值保留。严重VM错误不保证诊断；健康任务自身也可丢。queue_drop是格式化时旧全局读，不能当该链因果计数。ssLog无回执，静默下游丢失不在D1可精确归因范围，需合读既有perf_health全局busy/rate/full/error与writer计数；任何零计数/缺行都不能单独解释未收到。\n\n'
handoff+='未知与身份：selected/epoch来自当前已有stamp；root仅原比较实际执行才记；session/playing沿原读数，旧token/playing身份unknown。metadata和公共投影仅correlation_only，不能制造OEM parent；registered仅observed_registration+provenance_unknown，本地identityHash可能碰撞，既非来源认证也非全局唯一发声证明。latest_observed仅引用比较，不是C1提交原子检查；成员/不可读/PLAYING门及手动规则均未动，不自动加回音源。\n\n'
handoff+='一次获授权的自然现场只回答：一条被准入且未被censored/损失遮挡的真实OEM通知，从入口到最终显示跟随究竟停在原路径哪一阶段/理由，以及提交后是否有独立公共成功投影覆盖。若该条未准入、被截断或F10损失，则结论仍为证据缺口，不能写“通知没到”。本轮用户已下车，不要求复测。\n\n'
handoff+='全部r1/r2/r3审查逐项响应与精确绝对路径/行号见 '+link('REVIEW-RESPONSE.md')+'。集成只能取最终冻结文件及其同源生成闭包，原生产冻结须由主线复核后才处理；本候选不含C1修复。空间实测和限额在DELIVERY；D1常驻状态固定4链/4注册/4损失，原队列最多16等待+1运行，任务仅持标量/有界链记录，不持媒体对象。按字段估算为KB量级而非ART实测，瞬时分配和日志下游内存归原有实现，不声称零开销。\n'
(P/'HANDOFF.md').write_text(handoff,encoding='utf-8',newline='\n')
print(json.dumps(dict(delivery=str(P/'DELIVERY.json'),handoff=str(P/'HANDOFF.md'),aggregate=freeze['candidateAggregateSha256'],allPinnedProductionInputsUnchanged=True,generationCommands=len(generation['commands']),validationCommands=len(validation['commands']))))
