from pathlib import Path
import datetime as dt
import hashlib
import json
import subprocess
import sys

OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
JDK=Path("C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin")
JAR=ROOT/".tools/apktool/apktool-2.12.1.jar"
PKG="Lcom/hozonauto/netahome/dockcard/"
V221=ROOT/"out/multiwindow-05.33.33-20261112-162212652.apk"
OEM=ROOT/"input/original.apk"
expected="6759773f4dd202cb2d2a3b578b4a6f7220ff3371808162f3e9b660f8e15b4ddd"
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def run(label, argv):
    base=label
    suffix=1
    while (OUT/"bytecode"/(label+".receipt.json")).exists():
        label=base+"-"+str(suffix)
        suffix+=1
    started=dt.datetime.now().astimezone().isoformat()
    r=subprocess.run([str(s) for s in argv],capture_output=True,text=True,encoding="utf-8",errors="replace")
    (OUT/"bytecode"/(label+".stdout.txt")).write_text(r.stdout,encoding="utf-8")
    (OUT/"bytecode"/(label+".stderr.txt")).write_text(r.stderr,encoding="utf-8")
    receipt={"argv":[str(s) for s in argv],"started":started,"ended":dt.datetime.now().astimezone().isoformat(),"exit":r.returncode}
    (OUT/"bytecode"/(label+".receipt.json")).write_text(json.dumps(receipt,indent=2)+"\n",encoding="utf-8")
    print(label,r.returncode,r.stdout.splitlines()[-1:] if r.stdout else r.stderr[:500])
    if r.returncode: raise SystemExit(r.returncode)
(OUT/"bytecode").mkdir(exist_ok=True)
assert sha(V221)==expected,"V221 APK digest mismatch"
provenance={"v221":{"path":str(V221),"bytes":V221.stat().st_size,"sha256":sha(V221)},"original":{"path":str(OEM),"bytes":OEM.stat().st_size,"sha256":sha(OEM)},"reader_jar":{"path":str(JAR),"sha256":sha(JAR)}}
(OUT/"bytecode/APK-INPUTS.json").write_text(json.dumps(provenance,indent=2)+"\n",encoding="utf-8")
if len(sys.argv)>1 and sys.argv[1]=="v221-oem":
    run("read-v221-oem",[JDK/"java.exe","-cp",str(JAR)+";"+str(OUT/"bytecode/reader"),"ReadSelectedDex",V221,OUT/"bytecode/v221-oem",PKG+"media/MediaManager,"+PKG+"media/MediaStatusManager,"+PKG+"media/DockCardMediaHolder,"+PKG+"media/voiceanim/SoundIconViewHelper,"+PKG+"media/sources/OemMetadataSnapshot"])
    raise SystemExit(0)
if len(sys.argv)>1 and sys.argv[1]=="extra":
    run("read-original-extra",[JDK/"java.exe","-cp",str(JAR)+";"+str(OUT/"bytecode/reader"),"ReadSelectedDex",OEM,OUT/"bytecode/original-extra",PKG+"media/DockCardMediaHolder,Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface,Lof/mediaserver/hz/IAudioSourceInfoInterface"])
    raise SystemExit(0)
run("compile-reader",[JDK/"javac.exe","--release","11","-encoding","UTF-8","-proc:none","-cp",JAR,"-d",OUT/"bytecode/reader",OUT/"ReadSelectedDex.java"])
run("read-v221",[JDK/"java.exe","-cp",str(JAR)+";"+str(OUT/"bytecode/reader"),"ReadSelectedDex",V221,OUT/"bytecode/v221",PKG+"media/sources/SelectedObservationOwner,"+PKG+"media/sources/SourceRuntime,"+PKG+"media/sources/PlaybackSourceFollower,"+PKG+"media/sources/BrowserSession,"+PKG+"media/sources/SourceAvailability,"+PKG+"media/sources/SourceCatalog,"+PKG+"media/sources/SourceDirectory,"+PKG+"media/sources/SourceDiscovery,"+PKG+"media/sources/SelectionGuard"])
run("read-original",[JDK/"java.exe","-cp",str(JAR)+";"+str(OUT/"bytecode/reader"),"ReadSelectedDex",OEM,OUT/"bytecode/original",PKG+"media/MediaManager,"+PKG+"media/MediaStatusManager,"+PKG+"media/voiceanim/SoundIconViewHelper,"+PKG+"holder/"])
