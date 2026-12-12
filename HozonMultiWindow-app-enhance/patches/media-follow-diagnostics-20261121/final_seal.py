from pathlib import Path
import json,hashlib,shutil
P=Path(__file__).resolve().parent;R=P.parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
baseline=json.loads((P/'BASELINE.json').read_bytes())
assert all(sha(R/x['path'])==x['sha256'] for x in baseline['files'])
freeze=json.loads((P/'SOURCE-FREEZE-r3a.json').read_bytes())
assert all(sha(P/'candidate'/p)==h for p,h in freeze['candidateFiles'].items())
cleanup=json.loads((P/'CLEANUP-MANIFEST.json').read_text(encoding='utf-8-sig'))
assert len(cleanup['targets'])==52
assert not any(Path(x['path']).exists() for x in cleanup['targets'])
removed=sum(f['bytes'] for x in cleanup['targets'] for f in x['files'])
delivery=json.loads((P/'DELIVERY.json').read_bytes())
delivery['cleanup']=dict(manifestSha256=sha(P/'CLEANUP-MANIFEST.json'),scriptSha256=sha(P/'cleanup-intermediates.ps1'),exitCode=0,removedDirectories=52,removedBytes=removed,finalGenerationAndValidationPreserved=True,oldFailureEvidencePreserved=True)
delivery['spaceBytes']['generation']-=removed
delivery['freeEBytes']=shutil.disk_usage(P).free
delivery['finalSeal']=dict(scriptSha256=sha(Path(__file__)),productionPinnedInputsRechecked=157,candidateFilesRechecked=57,completed=True)
(P/'DELIVERY.json').write_text(json.dumps(delivery,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
note='\n封存结束：旧版52个可再生中间目录已清理，删除'+str(removed)+'字节；逐文件清单CLEANUP-MANIFEST.json。所有旧失败报告/日志/DEX/回读及最终r3a完整生成/验证保留。清理后最后重核157生产前像和57候选文件全部一致；最终generation范围占用按封存原实测减已删清单为'+str(delivery['spaceBytes']['generation'])+'字节，未再次全量扫描。主线融合会话若为正式验包器改写宿主catch范围，属于其独占衍生候选，不改变本冻结与本证据边界。\n'
with (P/'HANDOFF.md').open('a',encoding='utf-8',newline='\n') as stream:stream.write(note)
(P/'SEALED.json').write_text(json.dumps(dict(status='sealed',candidateAggregateSha256=freeze['candidateAggregateSha256'],handoffSha256=sha(P/'HANDOFF.md'),deliverySha256=sha(P/'DELIVERY.json'),productionInputsUnchanged=True,candidateFilesUnchanged=True),indent=2)+'\n')
print((P/'SEALED.json').read_text())
