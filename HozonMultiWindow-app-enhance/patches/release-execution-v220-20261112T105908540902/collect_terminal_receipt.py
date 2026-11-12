"""Collect actual terminal evidence after the single original entry exits; never rebuilds or signs."""
from pathlib import Path
from datetime import datetime,timezone,timedelta
import json,subprocess,hashlib,shutil,sys
ROOT=Path('E:/muwindown/HozonMultiWindow-app-enhance')
RUN=Path(__file__).resolve().parent
PYTHON='E:/WorkBuddy/resources/vendor/python/python.exe'
FREEZE=ROOT/'patches/three-bug-mainline-integration-r2-20261112/FREEZE.json'
EXPECTED='84824fec69cff9e5125f6ea557adfbd66a6c4d03695a33f569fd3e03b07e4c02'
def sha(path):
 h=hashlib.sha256()
 with Path(path).open('rb') as stream:
  for block in iter(lambda:stream.read(1024*1024),b''):h.update(block)
 return h.hexdigest()
def read(path):return json.loads(Path(path).read_bytes())
def describe(path):
 path=Path(path);return {'path':str(path),'size':path.stat().st_size,'sha256':sha(path)}
def write(name,data):
 with (RUN/name).open('x',encoding='utf-8') as stream:json.dump(data,stream,ensure_ascii=False,indent=2);stream.write('\n')
assert Path.cwd().resolve()==ROOT.resolve() and not sys.flags.optimize
execution=read(RUN/'EXECUTION-RESULT.json')
assert execution['buildInvocationCount']==1 and len(execution['newAuditDirectories'])==1
audit=Path(execution['newAuditDirectories'][0])
assert audit.parent==ROOT/'.work' and sha(FREEZE)==EXPECTED
command=[PYTHON,'-X','utf8','-B',str(FREEZE.parent/'freeze_inputs.py'),'--check']
with (RUN/'post-freeze-check.stdout.bin').open('xb') as stdout,(RUN/'post-freeze-check.stderr.bin').open('xb') as stderr:
 post=subprocess.run(command,cwd=ROOT,stdout=stdout,stderr=stderr)
copies=[]
destination=RUN/'entry-audit-receipts'/audit.name
destination.mkdir(parents=True,exist_ok=True)
for source in sorted(audit.iterdir()):
 if source.is_file() and source.suffix in ('.json','.log','.txt'):
  copy=destination/source.name
  if copy.exists():assert sha(copy)==sha(source),'Original audit changed: '+source.name
  else:shutil.copyfile(source,copy)
  copies.append({'original':describe(source),'copy':describe(copy)})
build_work=ROOT/'.work/aep-build-d9bescbf'
assert build_work.parent==ROOT/'.work'
build_log_copies=[]
build_destination=RUN/'build-step-logs'/build_work.name
build_destination.mkdir(parents=True,exist_ok=False)
for source in sorted(build_work.iterdir()):
 if source.is_file() and source.suffix in ('.log','.json','.txt'):
  copy=build_destination/source.name;shutil.copyfile(source,copy)
  build_log_copies.append({'original':describe(source),'copy':describe(copy)})
entry=read(audit/'entry-result.json') if (audit/'entry-result.json').is_file() else None
built=read(audit/'build-result.json') if (audit/'build-result.json').is_file() else None
final=read(audit/'final-verification.json') if (audit/'final-verification.json').is_file() else None
invocation=read(audit/'invocation.json') if (audit/'invocation.json').is_file() else None
success=(execution['build']['exitCode']==0 and post.returncode==0 and entry is not None
 and entry['buildExitCode']==0 and entry['finalVerificationExitCode']==0 and entry['exitCode']==0
 and built is not None and built['exitCode']==0 and built['historicalOutUnchanged'] and built['protectedHostsUnchanged']
 and final is not None and final['exitCode']==0 and final['independentStructureExitCode']==0)
artifacts=final['artifacts'] if final else execution['newArtifacts']
if success:
 assert len(artifacts)==4 and invocation is not None
 assert final['aepCreate']['payloadVerified'] and final['aepCreate']['apkSignatureVerified']
 assert final['independentStructure']['headerVerified'] and final['independentStructure']['loaderSchemaVerified']
 assert not final['independentStructure']['payloadVerified'] and not final['independentStructure']['envelopeVerified']
 assert not final['runtimeVerified'] and final['identityAndCompatibilityUnchanged']
 for item in artifacts:
  assert sha(item['path'])==item['sha256'] and Path(item['path']).stat().st_size==item['size']
receipt={'schemaVersion':1,'status':'passed' if success else 'failed-preserved',
 'at':datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'),
 'revision':'V2.0.20','buildId':invocation['buildId'] if invocation else None,
 'userComparisonBaseline':{'label':'1109-1433','revision':'V214',
 'buildId':'multiwindow-05.33.33-20261109-143339633',
 'aep':'多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1109-1433.aep',
 'preciseOldNewSignedApkComparisonOwner':'main thread; not performed by this build execution'},
 'sourceCommit':'7edcef47ed7c1f8857b1a016fcaeddb427561665','freeze':describe(FREEZE),
 'inputSetSha256':read(FREEZE)['inputSetSha256'],'inputCount':len(read(FREEZE)['inputs']),
 'executionDirectory':str(RUN),'originalAuditDirectory':str(audit),
 'actualEntryCommand':execution['build']['command'],'entryPid':execution['build']['pid'],
 'toolSession':read(RUN/'TOOL-SESSION.json'),
 'completeEntryInvocationCount':execution['buildInvocationCount'],
 'exitCodes':{'initialFreezeCheck':execution['freezeCheck']['exitCode'],
 'completeEntry':execution['build']['exitCode'],'buildAep':built['exitCode'] if built else None,
 'finalVerification':entry['finalVerificationExitCode'] if entry else None,
 'independentAepStructure':final['independentStructureExitCode'] if final else None,'postFreezeCheck':post.returncode},
 'artifacts':artifacts,'originalAuditCopies':copies,'buildStepLogCopies':build_log_copies,
 'rawOuterStdout':describe(RUN/'entry.stdout.bin'),'rawOuterStderr':describe(RUN/'entry.stderr.bin'),
 'postFreezeStdout':describe(RUN/'post-freeze-check.stdout.bin'),'postFreezeStderr':describe(RUN/'post-freeze-check.stderr.bin'),
 'launcher':describe(RUN/'run_once.py'),'collector':describe(Path(__file__)),
 'freezeUnchanged':sha(FREEZE)==EXPECTED,'historicalOutUnchanged':execution['oldArtifactsSizeAndMtimeUnchanged'],
 'fullBuildRerun':False,'resigned':False,'verificationRelaxed':False,
 'productionInputChanges':False,'gitOperations':False,'deviceOperations':False,'remotePublished':False,
 'runtimeVerified':False,'aepEnvelopeFullDecryptionVerified':False,
 'pendingDeviceValidation':['A -> B -> A playback/source/card following',
 'Explicitly select NETA once -> cleanup -> reopen and play without card click',
 'Netease timed lyrics -> pause >5/15/30 seconds -> resume/seek/switch without stale lyrics',
 'New music_diag stages and music_follow persist, capture, and offline-export on real device'],
 'remainingBoundaries':['Cold historical or auto-follow selections do not gain the new explicit same-package recovery authority',
 'Same-package multi-token, selected null/paused new state and identity changes still require reliable session evidence',
 'Direct lyric supply/disambiguation and continuity without a card remain follow-up research',
 'SR behavior was restored following user feedback; its original root cause is not proven']}
if final:
 receipt['finalVerificationReceipt']=describe(audit/'final-verification.json')
 receipt['verificationScopes']={
 'allFinalDex':final['allDexExtracted'],'finalComparedClassCount':len(final['comparisons']),
 'featureClassCount':len(final['finalFeatureClasses']),'originalNativeLibraryCount':len(final['nativeLibrariesUnchanged']),
 'buildChecks':final['buildChecks'],'runtime':final['runtime'],
 'aepCreate':{k:v for k,v in final['aepCreate'].items() if k in ('headerVerified','payloadVerified','envelopeVerified','apkSignatureVerified','verificationScope','activationMode','enhancementId','authorKeyFingerprint')},
 'aepStructure':{k:v for k,v in final['independentStructure'].items() if k in ('headerVerified','loaderSchemaVerified','payloadVerified','envelopeVerified','apkSignatureVerified','verificationScope')}}
write('RELEASE-RECEIPT.json',receipt)
lines=['# V2.0.20 三修同包发行收据','',
 '状态：'+receipt['status']+'。唯一完整入口执行一次，实际退出码：'+str(execution['build']['exitCode'])+'。',
 'build-id：'+str(receipt['buildId'])+'。冻结摘要：'+EXPECTED+'。','',
 '用户更新对比基线：1109-1433，即V214 / multiwindow-05.33.33-20261109-143339633 / 多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1109-1433.aep。精确旧新签名APK比较及自该基线以来完整通俗总结由主线接手；以下只描述本次紧急修复，不将它冒充全部跨版本差异。','',
 '本包修复：A→B成功绑定后释放旧手动抑制，使回到A可重新跟随；已明确选中的吒友在会话销毁后，依据同包唯一且确认播放的新会话恢复观察；修正网易有词暂停后的歌词保留/退休与显示失效路径。新增最小null定位及三修诊断，便于按真实进程、选择与连接关联。',
 '', ('APK/AEP静态检查已通过；这不表示实车修复已通过。' if success else '构建或最终核验失败，保留同成品及原审计，不可据此交付。')+'待驻车逐项验证：A→B→A；明确选吒友后清理重开不点卡片；网易有时间轴词暂停超过5/15/30秒再恢复/拖动/切曲切源；真实新诊断落盘和离线导出。',
 '', '应用增强身份、作者及原激活范围由完整入口核验；未发新码。冷历史/自动选择、同包多会话、所选会话状态不完整、卡片长期不存在、直接供词消歧及SR根因等边界未扩大承诺。',
 '', '四产物（路径、字节、SHA256）：','']
for item in artifacts:lines.append('- '+str(item['path'])+' | '+str(item.get('size',item.get('bytes')))+' | '+item['sha256'])
lines+=['','原始审计：'+str(audit)+'。原始stdout/stderr及审计收据副本保留于本执行目录。',
 'AEP生成自检与独立结构检查分别记录；未作full信封解密。未推车、未发布、未操作Git。']
(RUN/'RELEASE-NOTES.md').write_text('\n'.join(lines)+'\n',encoding='utf-8')
print(json.dumps({'status':receipt['status'],'buildId':receipt['buildId'],'exitCodes':receipt['exitCodes'],
 'releaseReceipt':str(RUN/'RELEASE-RECEIPT.json'),'releaseReceiptSha256':sha(RUN/'RELEASE-RECEIPT.json'),
 'artifacts':artifacts},ensure_ascii=False,indent=2))
sys.exit(0 if success else 1)
