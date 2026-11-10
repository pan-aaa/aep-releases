"""Read-only raw DEX, inventory and frozen-audit checks; no release entry execution."""
from pathlib import Path
import ast
import datetime
import hashlib
import json
import struct
import sys
import zipfile
import zlib

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
TARGET = ROOT / 'patches/v218-final-method-mismatch-independent-20261110'
AUDIT = ROOT / '.work/release-20261110T204757016'


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def save(name, value):
    assert not (HERE / 'SEAL.json').exists()
    p = HERE / name
    assert p.resolve().is_relative_to(HERE)
    with p.open('x', encoding='utf-8', newline='\n') as f:
        f.write(json.dumps(value, ensure_ascii=False, indent=2) + '\n')


class SelectedDexReader:
    """Independent table lookup and selected code_item read; no full disassembly."""
    def __init__(self, data):
        self.data = data
        assert data[:8] in (b'dex\n035\0', b'dex\n037\0', b'dex\n038\0', b'dex\n039\0')
        assert self.u32(32) == len(data) and self.u32(36) == 112 and self.u32(40) == 0x12345678
        assert data[12:32] == hashlib.sha1(data[32:]).digest()
        assert self.u32(8) == zlib.adler32(data[12:]) & 0xffffffff
        self.strings = self.u32(60)
        self.types = self.u32(68)
        self.protos = self.u32(76)
        self.methods = self.u32(92)

    def u16(self, offset):
        return struct.unpack_from('<H', self.data, offset)[0]

    def u32(self, offset):
        return struct.unpack_from('<I', self.data, offset)[0]

    def leb(self, offset, signed=False):
        value = shift = 0
        for _ in range(5):
            unit = self.data[offset]
            offset += 1
            value |= (unit & 127) << shift
            shift += 7
            if unit < 128:
                if signed and unit & 64: value -= 1 << shift
                return value, offset
        raise ValueError('Invalid selected DEX leb')

    def string(self, index):
        assert 0 <= index < self.u32(56)
        _, at = self.leb(self.u32(self.strings + index * 4))
        end = self.data.index(0, at)
        return self.data[at:end].decode('ascii')

    def type(self, index):
        assert 0 <= index < self.u32(64)
        return self.string(self.u32(self.types + index * 4))

    def method(self, index):
        assert 0 <= index < self.u32(88)
        at = self.methods + index * 8
        owner, proto = self.type(self.u16(at)), self.u16(at+2)
        name = self.string(self.u32(at+4))
        assert proto < self.u32(72)
        pt = self.protos + proto * 12
        params = self.u32(pt+8)
        args = '' if not params else ''.join(self.type(self.u16(params+4+2*i)) for i in range(self.u32(params)))
        return owner, name + '(' + args + ')' + self.type(self.u32(pt+4))

    def selected(self, owner, signature):
        records = []
        for i in range(self.u32(96)):
            at = self.u32(100) + i * 32
            if self.type(self.u32(at)) == owner: records.append(self.u32(at+24))
        assert len(records) == 1 and records[0]
        at = records[0]
        counts = []
        for _ in range(4):
            count, at = self.leb(at)
            counts.append(count)
        for _ in range(counts[0]+counts[1]):
            _,at = self.leb(at)
            _,at = self.leb(at)
        matches = []
        for count in counts[2:]:
            index = 0
            for _ in range(count):
                delta,at = self.leb(at)
                access,at = self.leb(at)
                code,at = self.leb(at)
                index += delta
                if self.method(index) == (owner,signature): matches.append((index,access,code))
        assert len(matches) == 1
        index,access,at = matches[0]
        regs,incoming,outgoing,tries,debug,size = struct.unpack_from('<HHHHII',self.data,at)
        units = list(struct.unpack_from('<'+'H'*size,self.data,at+16))
        region = at+16+size*2+(2 if tries and size & 1 else 0)
        handlers = region+tries*8
        table=[]
        for i in range(tries):
            begin,length,offset = struct.unpack_from('<IHH',self.data,region+i*8)
            count,pos = self.leb(handlers+offset,True)
            targets=[]
            for _ in range(abs(count)):
                ty,pos = self.leb(pos)
                target,pos = self.leb(pos)
                targets.append(dict(type=self.type(ty),target=target))
            if count<=0:
                target,pos=self.leb(pos)
                targets.append(dict(type=None,target=target))
            table.append(dict(start=begin,length=length,handlers=targets))
        return dict(methodIndex=index,accessFlags=access,codeOffset=at,registers=regs,incoming=incoming,
                    outgoing=outgoing,debugOffset=debug,codeUnits=units,tryRegions=table)


def main():
    assert sys.dont_write_bytecode and not sys.flags.optimize
    pins={r['path']:r for r in load(TARGET/'SOURCE-PINS.json')['sources']}
    def fixed(relative):
        row=pins[relative]
        data=(TARGET/row['snapshot']).read_bytes()
        assert sha(data)==row['sha256']
        return data
    dex_bytes=fixed('.work/release-20261110T204757016/final-extracted/classes2.dex')
    record=json.loads(fixed('out/multiwindow-05.33.33-20261110-204843727.json'))
    apk=ROOT/'out'/record['apk']
    assert apk.stat().st_size==207284230 and sha(apk.read_bytes())==record['sha256']=='2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e'
    with zipfile.ZipFile(apk) as z:
        assert z.read('classes2.dex')==dex_bytes
    assert sha(dex_bytes)=='23ee85f62875d8920b593588b8dabe7935bf600c8e38ac32f0ff12d52f73bc02'
    reader=SelectedDexReader(dex_bytes)
    owner='Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;'
    terminal_owner='Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;'
    rows=[]
    for cls,sig,value,reg,const_at,invoke_at in [(owner,'sPositionRequest()V',1,0,0,1),
        (owner,'sPositionLayout()V',3,0,0,1),(terminal_owner,'sPositionTerminal()V',2,1,2,3)]:
        code=reader.selected(cls,sig)
        units=code['codeUnits']
        word=units[const_at]
        literal=(word>>12)&15
        signed=literal-16 if literal&8 else literal
        assert word&255==0x12 and (word>>8)&15==reg and signed==value
        assert code['accessFlags']==2 and code['outgoing']==2 and code['incoming']==1
        assert reader.method(units[invoke_at+1])==(owner,'sPosition(I)V')
        assert units[invoke_at]==0x206e
        if cls==owner:
            assert code['registers']==2 and len(units)==7
            assert units[3:]==[1,14,13,14]
            assert code['tryRegions']==[dict(start=0,length=4,handlers=[dict(type='Ljava/lang/Throwable;',target=5)])]
            saved=load(TARGET/'DEX-METHODS.json')['methods'][sig]
        else:
            assert code['registers']==3 and len(units)==9 and units[0]==0x2054
            assert units[5:]==[0x10,14,13,14]
            field_index=units[1]
            assert field_index<reader.u32(80)
            field_at=reader.u32(84)+8*field_index
            assert (reader.type(reader.u16(field_at)),reader.type(reader.u16(field_at+2)),reader.string(reader.u32(field_at+4)))==(terminal_owner,owner,'this$0')
            assert code['tryRegions']==[dict(start=0,length=6,handlers=[dict(type='Ljava/lang/Throwable;',target=7)])]
            saved=load(TARGET/'DEX-TERMINAL.json')['code']
        for key,value0 in code.items():assert saved[key]==value0
        rows.append(dict(owner=cls,signature=sig,const4Opcode=hex(word&255),register='v'+str(reg),
                         signedNibbleValue=signed,rawWord=hex(word),code=code))
    save('INDEPENDENT-DEX-REVIEW.json',dict(status='passed',dexSha256=sha(dex_bytes),apkDexEqual=True,
        headerSha1AndAdler32Verified=True,selectedMethods=rows,reader='Independent local struct/table reader',
        fullDisassemblyRun=False,deviceRun=False))
    print(json.dumps(dict(check='three-real-dex-methods',status='passed',values=[1,3,2])),flush=True)
    # Full original audit map, without opening any of its files for writes.
    tree=load(HERE/'preparation-inputs/fixed-audit/ORIGINAL-AUDIT-TREE.json')
    expected_map=load(HERE/'preparation-inputs/fixed-audit/ORIGINAL-AUDIT-FILES.json')
    actual_map={}
    byte_count=0
    for p in sorted(AUDIT.rglob('*')):
        if p.is_file():
            raw=p.read_bytes()
            actual_map[p.relative_to(AUDIT).as_posix()]=sha(raw)
            byte_count+=len(raw)
    assert actual_map==expected_map
    digest=sha(json.dumps(actual_map,sort_keys=True,separators=(',',':')).encode())
    assert dict(sha256=digest,files=len(actual_map))==tree['originalAuditTree'] and byte_count==245096516
    save('INDEPENDENT-AUDIT-TREE.json',dict(status='passed',originalAudit=tree['originalAudit'],
        originalAuditTree=dict(sha256=digest,files=len(actual_map)),bytes=byte_count,
        everyFileRehashedHere=True,originalAuditWritten=False))
    print(json.dumps(dict(check='original-audit-tree',status='passed',files=len(actual_map),bytes=byte_count)),flush=True)
    # Match the actual inventory to the original base before projecting only the two tools.
    base=json.loads(fixed('patches/v218-mainline-integration-20261110/FREEZE.json'))
    actual={}
    decoded=ROOT/'target/decoded'
    for p in sorted(decoded.rglob('*')):
        if p.is_file() and not any(s in {'build','dist','__pycache__'} for s in p.relative_to(decoded).parts):
            actual[p.relative_to(ROOT).as_posix()]=sha(p.read_bytes())
    for name,pattern in [('target/java','*.java'),('scripts','*.py'),('metadata','*.json')]:
        for p in sorted((ROOT/name).rglob(pattern)):
            actual[p.relative_to(ROOT).as_posix()]=sha(p.read_bytes())
    assert actual==base['inputs']
    projected=load(TARGET/'PROJECTED-INPUTS.json')
    for row in load(TARGET/'CANDIDATE-r2.json')['targets']:
        actual[row['target']]=row['afterSha256']
    assert actual==projected
    save('INDEPENDENT-INVENTORY.json',dict(status='passed',inventoryItems=len(actual),
        actualOriginalInventoryMatchesBaseFreeze=True,afterOnlyTwoProjectedDigestsMatchesFullReviewInputs=True,
        inputSetSha256=sha(json.dumps(projected,sort_keys=True,separators=(',',':')).encode()),
        productionChanged=False,validateV218Executed=False))
    print(json.dumps(dict(check='actual-original-and-projected-inventory',status='passed',items=len(actual))),flush=True)
    build=json.loads(fixed('.work/release-20261110T204757016/build-result.json'))
    draft=load(TARGET/'VERIFICATION-FREEZE-DRAFT.json')
    assert build['artifacts']==draft['artifacts'] and len(build['artifacts'])==4
    artifacts=[]
    for row in build['artifacts']:
        p=Path(row['path'])
        assert p.parent==ROOT/'out'
        raw=p.read_bytes()
        assert len(raw)==row['size'] and sha(raw)==row['sha256']
        artifacts.append(dict(path=str(p),bytes=len(raw),sha256=sha(raw)))
    save('INDEPENDENT-ORIGINAL-ARTIFACTS.json',dict(status='passed',artifacts=artifacts,artifactsWritten=False))
    # Export exact source anchors for static review without executing the new gate.
    source=(TARGET/'candidate-r2/scripts/reverify_release.py').read_text(encoding='utf-8')
    module=ast.parse(source)
    function=next(n for n in module.body if isinstance(n,ast.FunctionDef) and n.name=='validate_v218')
    guards=[]
    for n in ast.walk(function):
        if isinstance(n,ast.Call) and isinstance(n.func,ast.Name) and n.func.id=='require':
            guards.append(dict(line=n.lineno,condition=ast.unparse(n.args[0]),message=ast.unparse(n.args[1])))
    save('V218-GATE-SOURCE-ANCHORS.json',dict(snapshot='formal-inputs/candidate-r2/scripts/reverify_release.py',
        sourceSha256=sha((TARGET/'candidate-r2/scripts/reverify_release.py').read_bytes()),
        functionStart=function.lineno,functionEnd=function.end_lineno,guards=sorted(guards,key=lambda n:n['line']),
        validateV218Executed=False))
    print(json.dumps(dict(status='fixed-contract-evidence-completed',artifacts=4,gateGuards=len(guards),
                         originalAuditUnchanged=True,productionUnchanged=True)),flush=True)


if __name__=='__main__':main()
