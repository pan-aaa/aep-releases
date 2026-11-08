from pathlib import Path
from local_formats import Metadata,Elf
import json
R=Path('E:/muwindown/HozonMultiWindow-app-enhance/target/decoded')
m=Metadata(R/'assets/bin/Data/Managed/Metadata/global-metadata.dat');e=Elf(R/'lib/arm64-v8a/libil2cpp.so')
targets={'ProcessPilotState','ProcessNNPState','ProcessNNP_State','UpdateLanes','LaneDataValid','ResetPilotLane','GetNNPLine'}
for j,r in enumerate(m.methods):
 if m.ss(r[0]) in targets:print('IMAGE',j,m.ss(r[0]),m.image(r[1]))
for name in ['Assembly-CSharp.dll','EP40_EnvironmentSim.dll','EnvironmentSim.dll','UnityAndroid.dll','RichFrame.dll']:
 for va in e.exact(name):
  refs=e.reverse.get(va,[]);print('NAME',name,hex(va),'REFS',[hex(x) for x in refs])
  for ref in refs:
   print('STRUCT',hex(ref),[hex(e.ptr(ref+i*8)) for i in range(18)])
   count=e.u32(ref+8);ptr=e.ptr(ref+16)
   if 0<count<40000:
    vals=[e.ptr(ptr+i*8) for i in range(min(count,8))];print('METHODS',count,hex(ptr),[hex(x) for x in vals],[e.executable(x) for x in vals])
print('RELOC',e.relocKinds)
for i,r in enumerate(m.images):
 if m.ss(r[0]) in ['Assembly-CSharp.dll','EP40_EnvironmentSim.dll','EnvironmentSim.dll','UnityAndroid.dll','RichFrame.dll']:print('IMAGE_ROW',i,m.ss(r[0]),r,'ASSEMBLY',m.assemblies[r[1]])
