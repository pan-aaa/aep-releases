"""Read-only metadata-v27 and ELF64 little-endian structure primitives."""
from pathlib import Path
import struct
class Metadata:
 def __init__(self,p):
  self.path=Path(p);self.b=self.path.read_bytes();assert struct.unpack_from('<II',self.b)==(0xFAB11BAF,27)
  self.h=[struct.unpack_from('<II',self.b,8+8*i) for i in range(31)]
  assert all(o+n<=len(self.b) for o,n in self.h)
  self.types=self.table(19,'<16i8H2I');self.methods=self.table(5,'<5iI4H');self.fields=self.table(11,'<iiI');self.params=self.table(10,'<iIi')
  self.images=self.table(20,'<10i');self.assemblies=self.table(21,'<16i')
 def table(self,index,fmt):
  o,n=self.h[index];size=struct.calcsize(fmt);assert n%size==0
  return [struct.unpack_from(fmt,self.b,o+i*size) for i in range(n//size)]
 def ss(self,i):
  o,n=self.h[2];assert 0<=i<n;return self.b[o+i:self.b.index(b'\0',o+i,o+n)].decode('utf-8')
 def image(self,ti):
  found=[(i,r) for i,r in enumerate(self.images) if r[2]<=ti<r[2]+r[3]];assert len(found)==1
  i,r=found[0];return {'index':i,'name':self.ss(r[0]),'assemblyIndex':r[1],'typeStart':r[2],'typeCount':r[3]}
class Elf:
 def __init__(self,p):
  self.path=Path(p);self.b=self.path.read_bytes();e=struct.unpack_from('<16sHHIQQQIHHHHHH',self.b)
  assert e[0][:6]==b'\x7fELF\x02\x01' and e[1]==3 and e[2]==183
  self.header=e;self.sections=[];self.loads=[]
  for i in range(e[10]):
   r=struct.unpack_from('<IIQQQQQQ',self.b,e[5]+i*e[9]);
   if r[0]==1:self.loads.append(r)
  rows=[struct.unpack_from('<IIQQQQIIQQ',self.b,e[6]+i*e[11]) for i in range(e[12])]
  st=self.b[rows[e[13]][4]:rows[e[13]][4]+rows[e[13]][5]]
  for r in rows:
   name=st[r[0]:st.index(b'\0',r[0])].decode('utf-8');self.sections.append({'name':name,'type':r[1],'flags':r[2],'va':r[3],'offset':r[4],'size':r[5],'link':r[6],'entsize':r[9]})
  self.reloc={};self.reverse={};self.relocKinds={}
  for s in self.sections:
   if s['type']!=4:continue
   assert s['entsize']==24
   for off in range(s['offset'],s['offset']+s['size'],24):
    target,info,add=struct.unpack_from('<QQq',self.b,off);kind=info&0xffffffff
    self.relocKinds[kind]=self.relocKinds.get(kind,0)+1
    if kind==1027:
     self.reloc[target]=add;self.reverse.setdefault(add,[]).append(target)
 def offset(self,va,size=1):
  for r in self.loads:
   if r[3]<=va and va+size<=r[3]+r[5]:return r[2]+va-r[3]
  raise ValueError('VA not file-backed '+hex(va))
 def va(self,offset):
  for r in self.loads:
   if r[2]<=offset<r[2]+r[5]:return r[3]+offset-r[2]
  raise ValueError('Offset not loaded '+hex(offset))
 def u64(self,va):return struct.unpack_from('<Q',self.b,self.offset(va,8))[0]
 def u32(self,va):return struct.unpack_from('<I',self.b,self.offset(va,4))[0]
 def ptr(self,va):return self.reloc.get(va,self.u64(va))
 def executable(self,va):return any(r[1]&1 and r[3]<=va<r[3]+r[6] for r in self.loads)
 def cstr(self,va):
  o=self.offset(va);end=self.b.index(b'\0',o,o+512);return self.b[o:end].decode('utf-8')
 def exact(self,text):
  pattern=text.encode('utf-8')+b'\0';at=0;out=[]
  while True:
   at=self.b.find(pattern,at)
   if at<0:return out
   out.append(self.va(at)) # ELF string pooling may reference a suffix of a longer string.
   at+=1
