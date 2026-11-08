from pathlib import Path
import struct,json,hashlib
R=Path('E:/muwindown/HozonMultiWindow-app-enhance/target/decoded')
m=(R/'assets/bin/Data/Managed/Metadata/global-metadata.dat').read_bytes()
h=[struct.unpack_from('<II',m,8+8*i) for i in range(31)]
so,sn=h[2]
def ss(i):return m[so+i:m.index(b'\0',so+i,so+sn)].decode('utf-8')
print('HEADER',json.dumps({'magic':hex(struct.unpack_from('<I',m)[0]),'version':struct.unpack_from('<I',m,4)[0],'tables':h}))
print('TABLE20',struct.unpack_from('<10I',m,h[20][0]))
print('TABLE21',struct.unpack_from('<16I',m,h[21][0]))
targets={'ProcessPilotState','ProcessNNPState','ProcessNNP_State','UpdateLanes','LaneDataValid','ResetPilotLane','GetNNPLine'}
for j in range(h[5][1]//32):
 r=struct.unpack_from('<5iI4H',m,h[5][0]+32*j)
 if ss(r[0]) in targets:
  t=struct.unpack_from('<16i8H2I',m,h[19][0]+88*r[1])
  print('METHOD',j,ss(r[0]),r,'TYPE',r[1],ss(t[0]),ss(t[1]),t)
for i in range(h[19][1]//88):
 t=struct.unpack_from('<16i8H2I',m,h[19][0]+88*i)
 name=ss(t[0])
 if any(k.lower() in name.lower() for k in ['EnvironmentData','CarMapData','AdasSignal','CarAdasValue','SignalBean','ReceiveMessage','AndroidToUnity']):print('DTO_TYPE',i,name,ss(t[1]))
b=(R/'lib/arm64-v8a/libil2cpp.so').read_bytes()
eh=struct.unpack_from('<16sHHIQQQIHHHHHH',b)
print('ELF',eh[1:])
shoff,ents,num,si=eh[6],eh[11],eh[12],eh[13]
secs=[struct.unpack_from('<IIQQQQIIQQ',b,shoff+i*ents) for i in range(num)]
strings=b[secs[si][4]:secs[si][4]+secs[si][5]]
for i,s in enumerate(secs):
 name=strings[s[0]:strings.index(b'\0',s[0])].decode('utf-8')
 print('SECTION',i,name,s)
