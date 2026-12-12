"""Read signed APK DEX using the installed SDK dexdump; no compilation or app execution."""
from pathlib import Path
import subprocess,zipfile,re,hashlib,json
ROOT=Path(__file__).resolve().parent
RAW=ROOT/'.local'
TOOL=r'C:/Users/W/AppData/Local/Android/Sdk/build-tools/36.1.0/dexdump.exe'
OUT=ROOT/'dex-evidence';OUT.mkdir(exist_ok=True)
commands=[]
selected=['McLyricEngine','SmallLyricView','NativeLyricAdapter','LyricHost','HistoricalLyricProvider','LyricProtocol','ExternalLyrics','MediaManager','MediaStatusManager','DockCardMediaHolder','sources/BrowserSession','sources/SourceCard','sources/SourceCatalog','sources/SourceDiscovery']
selector=re.compile(r'^Lcom/hozonauto/netahome/dockcard/media/('+ '|'.join(selected)+r')(?:\$[^;]+)?;$')
def dump(label,dex,select):
    dest=RAW/(label+'-all-dexdump.txt')
    with dest.open('wb') as f:
        p=subprocess.run([TOOL,'-d','-f',str(dex)],stdout=f,stderr=subprocess.PIPE,timeout=90)
    assert p.returncode==0,(label,p.stderr)
    text=dest.read_text('utf-8',errors='replace')
    count=0
    for block in re.split(r'(?=^Class #\d+)',text,flags=re.M):
        m=re.search(r"Class descriptor\s*:\s*'([^']+)'",block)
        if m and select.search(m[1]):
            path=OUT/label/(m[1][1:-1]+'.txt');path.parent.mkdir(parents=True,exist_ok=True);path.write_text(block,encoding='utf-8');count+=1
    commands.append({'label':label,'args':[TOOL,'-d','-f',str(dex)],'exit':p.returncode,'classesExtracted':count,'dexSha256':hashlib.sha256(dex.read_bytes()).hexdigest(),'allDumpSha256':hashlib.sha256(dest.read_bytes()).hexdigest()})
    (ROOT/'DEX-COMMANDS.json').write_text(json.dumps(commands,ensure_ascii=False,indent=2),encoding='utf-8')
    print(label,'selected',count,flush=True)
for version in ['v213','v215','v216']: dump(version,RAW/version/'classes3.dex',selector)
apk=RAW/'io.neta.music.apk'
with zipfile.ZipFile(apk) as z:
    for name in z.namelist():
        if re.fullmatch(r'classes\d*\.dex',name):
            p=RAW/'zhayou'/name;p.parent.mkdir(exist_ok=True);p.write_bytes(z.read(name))
            dump('zhayou-'+p.stem,p,re.compile(r'^Lio/neta/music/(playback|.+[Rr]epeat|.+[Ff]avor|.+[Ss]huffle)'))
