"""Read public/protected member descriptors from the pinned SDK classfiles, without executing them."""
import struct

def contract(data):
    offset=0
    def take(n):
        nonlocal offset
        result=data[offset:offset+n];offset+=n;return result
    def u1():return take(1)[0]
    def u2():return struct.unpack('>H',take(2))[0]
    def u4():return struct.unpack('>I',take(4))[0]
    if u4()!=0xcafebabe:raise ValueError('Invalid classfile')
    take(4)
    count=u2();pool=[None]*count;i=1
    while i<count:
        tag=u1()
        if tag==1:pool[i]=take(u2()).decode('utf-8',errors='replace')
        elif tag in (3,4):take(4)
        elif tag in (5,6):take(8);i+=1
        elif tag in (7,8,16,19,20):pool[i]=u2()
        elif tag in (9,10,11,12,17,18):take(4)
        elif tag==15:take(3)
        else:raise ValueError('Unknown classfile constant tag: '+str(tag))
        i+=1
    def owner(index):return 'L'+pool[pool[index]]+';' if index else None
    access=u2();name=owner(u2());parent=owner(u2());interfaces=[owner(u2()) for _ in range(u2())]
    def attributes():
        for _ in range(u2()):u2();take(u4())
    def flags(value):
        return ' '.join(word for bit,word in [(1,'public'),(2,'private'),(4,'protected'),(8,'static'),
          (16,'final'),(64,'bridge'),(256,'native'),(1024,'abstract'),(4096,'synthetic')] if value&bit)
    fields={}
    for _ in range(u2()):
        value=u2();member=pool[u2()]+':'+pool[u2()];attributes();fields[member]=flags(value)+' '+member
    methods={}
    for _ in range(u2()):
        value=u2();member=pool[u2()]+pool[u2()];attributes()
        methods[member]={'declaration':'.method '+flags(value)+' '+member,'text':''}
    return {'owner':name,'super':parent,'interfaces':interfaces,'fields':fields,'methods':methods,
            'declaration':'.class '+flags(access)+' '+name}
