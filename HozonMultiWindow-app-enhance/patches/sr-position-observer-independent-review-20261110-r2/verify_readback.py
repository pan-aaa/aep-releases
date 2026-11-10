"""Compare actual independent strict DEX readbacks, no compilation."""
from review_tools import ROOT,SNAPSHOT,save,sha,load

def inventory(base):
    return {p.relative_to(base).as_posix():p.read_bytes() for p in base.rglob('*.smali')}
one=inventory(ROOT/'readback-combined')
two=inventory(ROOT/'readback-generated')
assert len(one)==18 and one==inventory(SNAPSHOT/'build-r1/roundtrip')
assert len(two)==13 and two==inventory(SNAPSHOT/'build-r1/generated')
for name in ('strict-combined-readback','strict-generated-readback'):
    command=load(ROOT/'commands'/name/'COMMAND.json')
    assert command['exit']==0 and command['expectedResult']
reader=(SNAPSHOT/'build-r1/RuntimeDex.java').read_bytes()
assert reader==(SNAPSHOT/'inputs/.tools/app-enhance/scripts/RuntimeDex.java').read_bytes()
save('INDEPENDENT-READBACK.json',dict(status='passed',combinedClasses=18,generatedClasses=13,
     sourceSha256=sha(reader),compiledDriverSha256=sha((SNAPSHOT/'build-r1/driver/RuntimeDex.class').read_bytes()),
     strictReaderUnchanged=True,compilationRun=False,artRuntimeVerified=False,
     combined={name:sha(raw) for name,raw in one.items()},generated={name:sha(raw) for name,raw in two.items()}))
print('{"status":"passed","combinedClasses":18,"generatedClasses":13,"compilationRun":false}')
