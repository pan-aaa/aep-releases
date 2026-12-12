from pathlib import Path
import re,json,difflib,hashlib
ROOT=Path(__file__).resolve().parent
BASE=ROOT/'dex-evidence'
def methods(path):
    raw=path.read_text('utf-8')
    methods=raw.split('  Direct methods',1)[-1]
    result={}
    for chunk in re.split(r'(?=^    #\d+\s+:)',methods,flags=re.M):
        n=re.search(r"^      name\s+: '([^']+)'",chunk,re.M)
        t=re.search(r"^      type\s+: '([^']+)'",chunk,re.M)
        if not n or not t:continue
        rows=[]
        for line in chunk.splitlines():
            m=re.search(r'\|([0-9a-f]{4,}): (.+)',line)
            if m:
                value=re.sub(r' // (?:method|field|string|type)@[0-9a-f]+.*$','',m[2])
                rows.append(m[1]+': '+value)
            elif re.match(r'      (?:access|registers|ins |outs |insns size)',line):rows.append(line.strip())
        result[n[1]+t[1]]='\n'.join(rows)
    return result
report=[]
for version in ['v213','v215']:
    for p in sorted((BASE/version).rglob('*.txt')):
        rel=p.relative_to(BASE/version); other=BASE/'v216'/rel
        if not other.exists():continue
        before=methods(p);after=methods(other)
        changes=[]
        for name in sorted(set(before)|set(after)):
            if before.get(name)!=after.get(name):changes.append(name)
        report.append({'baseline':version,'class':rel.as_posix(),'methodsCompared':len(set(before)|set(after)),'changed':changes})
        if changes:
            out=ROOT/'method-diffs'/version/rel.with_suffix('.diff');out.parent.mkdir(parents=True,exist_ok=True)
            content=[]
            for name in changes:
                content.append('\nMETHOD '+name+'\n')
                content.extend(difflib.unified_diff(before.get(name,'').splitlines(True),after.get(name,'').splitlines(True),fromfile=version,tofile='v216'))
            out.write_text(''.join(content),encoding='utf-8')
(ROOT/'DEX-METHOD-COMPARISON.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
for row in report:
    if row['class'].endswith(('HistoricalLyricProvider$Run.txt','McLyricEngine.txt','SmallLyricView.txt','LyricProtocol$Session.txt','sources/BrowserSession.txt')):
        print(json.dumps(row),flush=True)
