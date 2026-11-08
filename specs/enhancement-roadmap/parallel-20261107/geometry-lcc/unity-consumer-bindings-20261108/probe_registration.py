from pathlib import Path
from local_formats import Metadata,Elf
import struct,json
R=Path('E:/muwindown/HozonMultiWindow-app-enhance/target/decoded')
m=Metadata(R/'assets/bin/Data/Managed/Metadata/global-metadata.dat');e=Elf(R/'lib/arm64-v8a/libil2cpp.so')
for va in e.exact('EnvironmentSim.dll'):
 for ref in e.reverse.get(va,[]):print('ENVSIM',hex(va),hex(ref),[hex(e.ptr(ref+i*8)) for i in range(18)])
for s in e.sections:
 if s['name'] not in ['.data','.data.rel.ro']:continue
 for o in range(s['offset'],s['offset']+s['size']-32,8):
  if struct.unpack_from('<Q',e.b,o)[0]!=len(m.types) or struct.unpack_from('<Q',e.b,o+16)[0]!=len(m.types):continue
  va=e.va(o);base=va-80
  print('META_REG_CANDIDATE',hex(base),[hex(e.ptr(base+i*8)) for i in range(16)])
  types=e.ptr(base+56);count=e.u64(base+48)
  if 0<count<100000:
   for idx in [m.types[4736][2],m.types[4874][2],26663,20967,20144]:
    p=e.ptr(types+8*idx);print('TYPE',idx,hex(p),[hex(e.ptr(p)),hex(e.u64(p+8))])
