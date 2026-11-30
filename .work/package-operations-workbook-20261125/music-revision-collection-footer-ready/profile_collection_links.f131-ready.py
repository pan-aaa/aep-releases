"""Only the missing native hyperlink API; reuse M1/M23 baseline URI preservation."""
from pathlib import Path
from xml.etree import ElementTree as E
from urllib.parse import unquote,urlparse
import copy,hashlib,io,json,posixpath,sys,zipfile
from collections import Counter
S='{http://schemas.openxmlformats.org/spreadsheetml/2006/main}'
R='{http://schemas.openxmlformats.org/officeDocument/2006/relationships}'
PK='http://schemas.openxmlformats.org/package/2006/relationships'
HT='http://schemas.openxmlformats.org/officeDocument/2006/relationships/hyperlink'
def sha(raw):return hashlib.sha256(raw).hexdigest()
def parse(z,n):return E.fromstring(z.read(n))
def norm(n):return(n.tag,tuple(sorted(n.attrib.items())),n.text or '',tuple(norm(c) for c in n))
def relname(n):
    folder,base=posixpath.split(n);return posixpath.join(folder,'_rels',base+'.rels')
def relations(z,n):
    key=relname(n)
    if key not in z.namelist():return {}
    nodes=list(parse(z,key));assert len({x.attrib['Id'] for x in nodes})==len(nodes),'Duplicate native relationship ID'
    return {x.attrib['Id']:(x.attrib['Type'],x.attrib['Target'],x.attrib.get('TargetMode','')) for x in nodes}
def sheetnames(z):
    rel=relations(z,'xl/workbook.xml');out={}
    for s in parse(z,'xl/workbook.xml').find(S+'sheets'):
        p=rel[s.attrib[R+'id']][1];out[s.attrib['name']]=p.lstrip('/') if p.startswith('/') else posixpath.normpath(posixpath.join('xl',p))
    return out
def semantic(z,n):
    node=parse(z,n);rr=relations(z,n)
    for item in node.iter():
        for k,v in list(item.attrib.items()):
            if k.startswith(R):item.attrib[k]=repr(rr[v])
    return norm(node)
def number_format(doc,index):
    nodes=list(doc.find(S+'numFmts')) if doc.find(S+'numFmts') is not None else []
    assert len({x.attrib['numFmtId'] for x in nodes})==len(nodes),'Duplicate custom number format ID'
    matches=[x for x in nodes if x.attrib['numFmtId']==str(index)]
    if matches:
        n=copy.deepcopy(matches[0]);n.attrib.pop('numFmtId');return ('format',norm(n))
    assert int(index)<164,'Missing custom number format definition'
    # Known builtin codes used for the exact two appended numeric columns.
    code={0:'General',1:'0',3:'#,##0'}.get(int(index))
    return ('format',(S+'numFmt',(('formatCode',code),),'',())) if code is not None else ('builtin',str(index))
def style_xf(doc,node,with_parent=True):
    n=copy.deepcopy(node)
    n.attrib['numFmtId']=repr(number_format(doc,n.attrib.get('numFmtId','0')))
    for key,block in [('fontId','fonts'),('fillId','fills'),('borderId','borders')]:
        if key in n.attrib:n.attrib[key]=repr(norm(doc.find(S+block)[int(n.attrib[key])]))
    if 'xfId' in n.attrib:
        assert with_parent,'Cyclic base style reference'
        n.attrib['xfId']=repr(style_xf(doc,doc.find(S+'cellStyleXfs')[int(n.attrib['xfId'])],False))
    return norm(n)
def styles(z,index):
    doc=parse(z,'xl/styles.xml');return style_xf(doc,doc.find(S+'cellXfs')[int(index)])
def style_document(z):
    doc=parse(z,'xl/styles.xml');original=copy.deepcopy(doc)
    # cellXfs may be deduplicated/reindexed; individual old cells are compared
    # through full resolved semantics. The only permitted new codes are exact 0/#,##0.
    for label in ('numFmts','cellXfs','cellStyleXfs'):
        node=doc.find(S+label)
        if node is not None:doc.remove(node)
    for n in doc.iter():
        if 'xfId' in n.attrib:n.attrib['xfId']=repr(style_xf(original,original.find(S+'cellStyleXfs')[int(n.attrib['xfId'])],False))
        if 'numFmtId' in n.attrib:n.attrib['numFmtId']=repr(number_format(original,n.attrib['numFmtId']))
    base=Counter(style_xf(original,n,False) for n in original.find(S+'cellStyleXfs'))
    return norm(doc),base
def value(z,n):
    n=copy.deepcopy(n);n.attrib.pop('s',None);n.attrib.pop('r',None)
    if n.attrib.get('t')=='s':
        strings=parse(z,'xl/sharedStrings.xml');v=n.find(S+'v');n.attrib['t']='resolvedString';v.text=repr(norm(strings[int(v.text)]))
    return norm(n)
def text(z,cell):
    if cell is None:return ''
    v=cell.find(S+'v')
    if cell.attrib.get('t')=='s':return ''.join(parse(z,'xl/sharedStrings.xml')[int(v.text)].itertext())
    if cell.attrib.get('t')=='inlineStr':return ''.join(cell.find(S+'is').itertext())
    return '' if v is None else v.text
def footer_destination(row,footer,tail_end=None):
    if footer and row==footer['before']:return footer['after']
    if footer and tail_end is not None and footer['after']<=row<=tail_end:return row+1
    return row
def fixed_padding_tail(req,old):
    fixed=(req['profile']=='music-enhancement' and req['slot']=='music'
           and req['enhancementId']=='com.hozonauto.multiwindow.music-enhancement'
           and req['buildId']=='multiwindow-music-revision-1.2.1-20261129-050000'
           and req['beforeSha256']=='246aa6aaf199638f87064c259606af375f733e8f6fe0c9b6fa16c5be3eb296e9')
    if not fixed:
        history={
            'multiwindow-full-stock30814-20261128-071501':('full','full','com.hozonauto.multiwindow'),
            'multiwindow-sr-stock30814-20261128-071500':('sr-sample','sr','com.hozonauto.multiwindow.sr-sample'),
            'multiwindow-music-stock30814-20261128-052605':('music-enhancement','music','com.hozonauto.multiwindow.music-enhancement'),
        }
        formal={'multiwindow-full-stock30814-20261130-153600': ('full', 'full', 'com.hozonauto.multiwindow'), 'multiwindow-sr-stock30814-20261130-153601': ('sr-sample', 'sr', 'com.hozonauto.multiwindow.sr-sample'), 'multiwindow-music-stock30814-20261130-153602': ('music-enhancement', 'music', 'com.hozonauto.multiwindow.music-enhancement')}
        is_f131=req['buildId']=='multiwindow-full-05.33.33-20261130-204000000'
        if is_f131:formal[req['buildId']]=('full','full','com.hozonauto.multiwindow')
        is_formal=req['buildId'] in formal
        expected=formal.get(req['buildId'],history.get(req['buildId']))
        if expected is None:return None
        assert (req['profile'],req['slot'],req['enhancementId'])==expected,'Historical manual profile identity differs'
        rows=list(parse(old,sheetnames(old)['产物']).find(S+'sheetData'));last=len(rows)
        assert (last==51 if is_f131 else 48<=last<=50 if is_formal else 45<=last<=47) and [int(r.attrib['r']) for r in rows]==list(range(1,last+1)),'Historical original row inventory differs'
        assert req['footer']=={'before':last-24,'after':last-23},'Historical exact footer/tail differs'
        for row in rows[req['footer']['after']-1:]:
            n=int(row.attrib['r'])
            assert row.attrib=={'r':str(n),'ht':'18.75','customHeight':'1'},'Historical padding row metadata differs'
            assert [c.attrib.get('r') for c in row]==[chr(c)+str(n) for c in range(ord('A'),ord('K')+1)],'Historical padding cell inventory differs'
            assert all(set(c.attrib)=={'r','s'} and len(c)==0 and not(c.text or '') for c in row),'Historical padding content/formula differs'
        return last
    assert req['footer']=={'before':20,'after':21},'Exact failed footer transaction required'
    rows=list(parse(old,sheetnames(old)['产物']).find(S+'sheetData'))
    assert [int(r.attrib['r']) for r in rows]==list(range(1,45)),'Original exact product row inventory differs'
    for row in rows[20:]:
        n=int(row.attrib['r'])
        assert row.attrib=={'r':str(n),'ht':'18.75','customHeight':'1'},'Padding row metadata differs'
        assert [c.attrib.get('r') for c in row]==[chr(c)+str(n) for c in range(ord('A'),ord('K')+1)],'Padding cell inventory differs'
        assert all(c.attrib=={'r':c.attrib['r'],'s':'2'} and len(c)==0 and not(c.text or '') for c in row),'Padding content/formula/style differs'
    return 44
def structural_sheet(z,name,label,footer,remove_rows=(),approved_links=(),tail_end=None):
    n=parse(z,name);rr=relations(z,name)
    data=n.find(S+'sheetData')
    for row in list(data):
        if int(row.attrib['r']) in remove_rows:data.remove(row);continue
        if label=='产物' and footer:row.attrib['r']=str(footer_destination(int(row.attrib['r']),footer,tail_end))
        for cell in list(row):row.remove(cell)
    merges=n.find(S+'mergeCells')
    if label=='产物' and footer and merges is not None:
        for m in merges:
            if m.attrib['ref']==f"A{footer['before']}:K{footer['before']}":m.attrib['ref']=f"A{footer['after']}:K{footer['after']}"
    dimension=n.find(S+'dimension')
    if dimension is not None:n.remove(dimension)  # Covered by exact cells/allowed append rows.
    hs=n.find(S+'hyperlinks')
    if hs is not None:
        for h in list(hs):
            if h.attrib.get('ref') in approved_links:hs.remove(h)
        if not list(hs):n.remove(hs)
    for item in n.iter():
        for k,v in list(item.attrib.items()):
            if k.startswith(R):item.attrib[k]=repr(rr[v])
    return norm(n)
def hyperlink_nodes(z,name):
    hs=parse(z,name).find(S+'hyperlinks');rr=relations(z,name)
    if hs is None:return Counter()
    result=[]
    for h in hs:
        n=copy.deepcopy(h)
        if R+'id' in n.attrib:n.attrib[R+'id']=repr(rr[n.attrib[R+'id']])
        result.append(norm(n))
    return Counter(result)
def run(request):
    req=json.loads(Path(request).read_bytes());work=Path(req['work']);baseline=work/'ledger.before.xlsx';candidate=work/'ledger.candidate.footer-height-ready.xlsx'
    assert sha(baseline.read_bytes())==req['beforeSha256']
    assert len(req['links'])==4 and len({x['cell'] for x in req['links']})==4
    with zipfile.ZipFile(baseline) as old:
        tail_end=fixed_padding_tail(req,old)
        names=sheetnames(old);pc={x.attrib['r']:x for x in parse(old,names['产物']).iter(S+'c')}
        ac={x.attrib['r']:x for x in parse(old,names['附件摘要']).iter(S+'c')}
        product_rows=[int(addr[1:]) for addr,c in pc.items() if addr.startswith('B') and text(old,c)==req['buildId']]
        if not product_rows:
            tables=[parse(old,n) for n in old.namelist() if n.startswith('xl/tables/') and n.endswith('.xml')]
            refs={x.attrib['name']:x.attrib['ref'] for x in tables};lastp=int(refs['ReleaseRegister'].split(':')[1][1:]);lasta=int(refs['AssetRegister'].split(':')[1][1:])
            assert req['footer']=={'before':lastp+1,'after':lastp+2},'Unapproved footer relocation'
            assert [x['cell'] for x in req['links']]==['D'+str(lasta+i+1) for i in range(4)],'Unapproved new hyperlink cells'
        else:
            assert len(product_rows)==1 and req['footer'] is None
            for link,f in zip(req['links'],req['artifacts']):
                row=link['cell'][1:];assert link['cell'].startswith('D') and text(old,ac.get('B'+row))==req['buildId'] and text(old,ac.get('D'+row))==Path(f['path']).name
        assert all(link['path']==f['path'] for link,f in zip(req['links'],req['artifacts']))
    export=work/'ledger.artifact-export.footer-height-ready.xlsx';output=io.BytesIO()
    with zipfile.ZipFile(baseline) as old,zipfile.ZipFile(export) as new:
        oldnames,newnames=sheetnames(old),sheetnames(new);assert oldnames.keys()==newnames.keys()
        replacements={};native_preserved=0
        for label,n in newnames.items():
            doc=parse(new,n);key=relname(n);rr=parse(new,key) if key in new.namelist() else E.Element('{'+PK+'}Relationships')
            links=doc.find(S+'hyperlinks');oldlinks=parse(old,oldnames[label]).find(S+'hyperlinks');oldrels=relations(old,oldnames[label])
            if req['buildId']=='multiwindow-full-05.33.33-20261130-204000000' and label=='附件摘要':
                assert req['beforeSha256']=='62bee7d3064aee91db9dfff6cd06c56834488b1aa3c689a21e590baeb9b282d7','Exact inline preservation preimage differs'
                prior_cells={x.attrib['r']:x for x in parse(old,oldnames[label]).iter(S+'c')}
                current_cells={x.attrib['r']:x for x in doc.iter(S+'c')}
                for address in ('D43','D51','D55','D76','D80','D84'):
                    before_cell=prior_cells[address];after_cell=current_cells[address]
                    stripped=copy.deepcopy(after_cell)
                    old_t=before_cell.find(S+'is/'+S+'t');new_t=stripped.find(S+'is/'+S+'t')
                    assert before_cell.attrib.get('t')=='inlineStr' and old_t is not None and new_t is not None
                    assert not old_t.attrib and new_t.attrib=={'{http://www.w3.org/XML/1998/namespace}space':'preserve'},'Only export xml:space normalization is permitted'
                    new_t.attrib.clear()
                    assert norm(before_cell)==norm(stripped),'Old inline content/style/formula changed'
                    row=next(row for row in doc.find(S+'sheetData') if after_cell in list(row))
                    index=list(row).index(after_cell);row.remove(after_cell);row.insert(index,copy.deepcopy(before_cell))
            # All prior links across all sheets retain their exact encoded URI, not only music.
            for h in [] if oldlinks is None else oldlinks:
                assert links is not None;hits=[x for x in links if x.attrib['ref']==h.attrib['ref']];assert len(hits)==1
                rel=next(x for x in rr if x.attrib['Id']==hits[0].attrib[R+'id']);prior=oldrels[h.attrib[R+'id']]
                assert rel.attrib['Type']==prior[0] and rel.attrib.get('TargetMode','')==prior[2]
                assert unquote(rel.attrib['Target'])==unquote(prior[1]);rel.attrib['Target']=prior[1];native_preserved+=1
            if tail_end is not None and oldlinks is not None and len(oldlinks):
                # Keep the fixed preimage's hyperlink sequence; never remove unrecognized exported nodes.
                prior_refs=[h.attrib['ref'] for h in oldlinks]
                assert len(set(prior_refs))==len(prior_refs),'Duplicate original hyperlink cell'
                prior_nodes=[next(x for x in links if x.attrib['ref']==ref) for ref in prior_refs]
                links[:]=prior_nodes+[x for x in links if x.attrib['ref'] not in set(prior_refs)]
            if label=='附件摘要':
                if links is None:
                    links=E.Element(S+'hyperlinks');at=next((i for i,x in enumerate(doc) if x.tag in {S+'pageMargins',S+'tableParts',S+'extLst'}),len(doc));doc.insert(at,links)
                for i,row in enumerate(req['links']):
                    assert not any(x.attrib['ref']==row['cell'] for x in links),'Existing build already linked; use completed checkpoint'
                    rid='rIdCollected'+row['cell'];assert not any(x.attrib['Id']==rid for x in rr)
                    u=urlparse(row['uri']);assert u.scheme=='file' and not u.netloc and not u.query and not u.fragment
                    assert Path(unquote(u.path).lstrip('/'))==Path(row['path']) and Path(row['path']).is_file()
                    E.SubElement(rr,'{'+PK+'}Relationship',{'Id':rid,'Type':HT,'Target':row['uri'],'TargetMode':'External'})
                    E.SubElement(links,S+'hyperlink',{'ref':row['cell'],R+'id':rid})
            if links is not None:
                replacements[n]=E.tostring(doc,encoding='utf-8',xml_declaration=True)
                replacements[key]=E.tostring(rr,encoding='utf-8',xml_declaration=True)
        with zipfile.ZipFile(output,'w',compression=zipfile.ZIP_DEFLATED) as z:
            for item in new.infolist():z.writestr(item,replacements.pop(item.filename,new.read(item.filename)))
            for k,v in replacements.items():z.writestr(k,v)
    if len(sys.argv)<3 or sys.argv[2]!='verify':candidate.write_bytes(output.getvalue())
    with zipfile.ZipFile(baseline) as old,zipfile.ZipFile(candidate) as new:
        oldnames,newnames=sheetnames(old),sheetnames(new);checked=0
        assert set(old.namelist())==set(new.namelist()),'Unexpected native package part change'
        before_styles,after_styles=parse(old,'xl/styles.xml'),parse(new,'xl/styles.xml')
        assert style_document(old)==style_document(new),'Unrelated native styles document changed'
        original_xfs={style_xf(before_styles,x) for x in before_styles.find(S+'cellXfs')}
        candidate_xfs={style_xf(after_styles,x) for x in after_styles.find(S+'cellXfs')}
        assert original_xfs<=candidate_xfs,'Original complete cell-format definition changed/removed'
        allowed_xfs=set()
        for source in before_styles.find(S+'cellXfs'):
            for code in ('1','3'):
                changed=copy.deepcopy(source);changed.attrib['numFmtId']=code
                allowed_xfs.add(style_xf(before_styles,changed))
                # Exact artifact-tool number-format setter representation: the
                # referenced font/fill/border still resolve to the old definitions.
                for flag in ('applyNumberFormat','applyFont','applyFill','applyBorder'):changed.attrib[flag]='1'
                allowed_xfs.add(style_xf(before_styles,changed))
        assert candidate_xfs-original_xfs<=allowed_xfs,'Unapproved new complete cell-format definition'
        old_formats=Counter(number_format(before_styles,n.attrib['numFmtId']) for n in ([] if before_styles.find(S+'numFmts') is None else before_styles.find(S+'numFmts')))
        new_formats=Counter(number_format(after_styles,n.attrib['numFmtId']) for n in ([] if after_styles.find(S+'numFmts') is None else after_styles.find(S+'numFmts')))
        assert not(old_formats-new_formats),'Original custom format definition changed/removed'
        allowed_formats={number_format(E.Element(S+'styleSheet'),'1'),number_format(E.Element(S+'styleSheet'),'3')}
        assert all(fmt in allowed_formats for fmt in new_formats-old_formats),'Unapproved new custom number format'
        for label,n in oldnames.items():
            before=parse(old,n);after=parse(new,newnames[label]);cells={x.attrib['r']:x for x in after.iter(S+'c')}
            expected_links=hyperlink_nodes(old,n)
            if label=='附件摘要':
                for row in req['links']:
                    approved=E.Element(S+'hyperlink',{'ref':row['cell'],R+'id':repr((HT,row['uri'],'External'))});expected_links[norm(approved)]+=1
            assert hyperlink_nodes(new,newnames[label])==expected_links,'Unapproved hyperlink node/change beyond exact four links'
            mapped=set()
            for cell in before.iter(S+'c'):
                addr=cell.attrib['r'];dest=addr
                if label=='产物' and req['footer']:
                    letters=''.join(x for x in addr if x.isalpha());row=int(addr[len(letters):])
                    dest=letters+str(footer_destination(row,req['footer'],tail_end))
                assert dest not in mapped,'Old cell mapping destination collision'
                assert dest in cells and value(old,cell)==value(new,cells[dest]),'Old cell value/formula changed'
                assert styles(old,cell.attrib.get('s','0'))==styles(new,cells[dest].attrib.get('s','0')),'Old native cell style changed'
                checked+=1;mapped.add(dest)
            added=set();newrows=[]
            if req['footer'] and label=='产物':
                newrows=[req['footer']['before']];added={chr(c)+str(newrows[0]) for c in range(ord('A'),ord('K')+1)}
                # copyFrom of the exact merged footer may materialize empty B:K cells.
                for c in range(ord('B'),ord('K')+1):
                    address=chr(c)+str(req['footer']['after'])
                    if address in cells and address not in mapped:
                        assert len(cells[address])==0 and set(cells[address].attrib)=={'r'},'Unexpected footer content/style'
                        added.add(address)
            if req['footer'] and label=='附件摘要':
                newrows=sorted(int(x['cell'][1:]) for x in req['links']);added={chr(c)+str(r) for c in range(ord('A'),ord('J')+1) for r in newrows}
            assert set(cells)<=mapped|added,'Unexpected additional native cell'
            if label in ('产物','附件摘要'):
                allowed=[x['cell'] for x in req['links']] if label=='附件摘要' else ()
                assert structural_sheet(old,n,label,req['footer'],tail_end=tail_end)==structural_sheet(new,newnames[label],label,None,newrows,allowed),'Unrelated register sheet structure changed'
            if label not in ('产物','附件摘要'):
                # In particular, no authorization-sheet structure, metadata or relation drift.
                a,b=copy.deepcopy(before),copy.deepcopy(after)
                for z,doc in [(old,a),(new,b)]:
                    for x in doc.iter(S+'c'):
                        x.attrib['s']=repr(styles(z,x.attrib.get('s','0')))
                        if x.attrib.get('t')=='s':
                            v=x.find(S+'v');v.text=repr(norm(parse(z,'xl/sharedStrings.xml')[int(v.text)]));x.attrib['t']='resolvedString'
                    rr=relations(z,n if z is old else newnames[label])
                    for x in doc.iter():
                        for k,v in list(x.attrib.items()):
                            if k.startswith(R):x.attrib[k]=repr(rr[v])
                assert norm(a)==norm(b),'Unrelated sheet XML changed'
        for part in old.namelist():
            if part.endswith('.rels'):
                before=[tuple(sorted((k,v) for k,v in x.attrib.items() if k!='Id')) for x in parse(old,part)]
                after=[tuple(sorted((k,v) for k,v in x.attrib.items() if k!='Id')) for x in parse(new,part)]
                if part==relname(newnames['附件摘要']):
                    before += [tuple(sorted({'Type':HT,'Target':x['uri'],'TargetMode':'External'}.items())) for x in req['links']]
                assert sorted(before)==sorted(after),'Unrelated native relationship changed'
            elif part.startswith('xl/tables/') and part.endswith('.xml'):
                a,b=parse(old,part),parse(new,part)
                if a.attrib.get('name') in ('ReleaseRegister','AssetRegister') and req['footer']:
                    count=1 if a.attrib['name']=='ReleaseRegister' else 4
                    def extend(ref):
                        first,last=ref.split(':');letters=''.join(x for x in last if x.isalpha());return first+':'+letters+str(int(last[len(letters):])+count)
                    a.attrib['ref']=extend(a.attrib['ref'])
                    af=a.find(S+'autoFilter')
                    if af is not None:af.attrib['ref']=extend(af.attrib['ref'])
                a.attrib.pop('id',None);b.attrib.pop('id',None)
                assert norm(a)==norm(b),'Unrelated table definition changed'
            elif part.startswith('xl/') and part.endswith('.xml') and part not in oldnames.values() and part not in ('xl/sharedStrings.xml','xl/styles.xml'):
                a,b=parse(old,part),parse(new,part)
                if part=='xl/workbook.xml':
                    for doc in (a,b):
                        calc=doc.find(S+'calcPr')
                        if calc is not None:doc.remove(calc)
                    for z,doc in [(old,a),(new,b)]:
                        rr=relations(z,part)
                        for item in doc.iter():
                            for k,v in list(item.attrib.items()):
                                if k.startswith(R):item.attrib[k]=repr(rr[v])
                assert norm(a)==norm(b),'Unrelated native workbook feature changed'
        # Every old link remains exactly once with its native encoded Target.
        for label,n in oldnames.items():
            oldlinks=parse(old,n).find(S+'hyperlinks');newlinks=parse(new,newnames[label]).find(S+'hyperlinks');a=relations(old,n);b=relations(new,newnames[label])
            for h in [] if oldlinks is None else oldlinks:
                hits=[x for x in newlinks if x.attrib['ref']==h.attrib['ref']];assert len(hits)==1 and b[hits[0].attrib[R+'id']]==a[h.attrib[R+'id']]
        label='附件摘要';doc=parse(new,newnames[label]);rr=relations(new,newnames[label]);links=doc.find(S+'hyperlinks')
        assetcells={x.attrib['r']:x for x in doc.iter(S+'c')}
        for row,f in zip(req['links'],req['artifacts']):
            hits=[x for x in links if x.attrib['ref']==row['cell']];assert len(hits)==1
            assert rr[hits[0].attrib[R+'id']]==(HT,row['uri'],'External')
            if req['footer']:
                n=row['cell'][1:];kind='AEPJSON' if f['path'].endswith('.aep.json') else Path(f['path']).suffix[1:].upper()
                expected=[req['enhancementRevision'],req['buildId'],kind,Path(f['path']).name,str(f['size']),f['sha256'],'','','本地在册','本地验包通过']
                assert [text(new,assetcells.get(chr(c)+n)) for c in range(ord('A'),ord('J')+1)]==expected,'New attachment row differs from accepted four-file set'
        if req['footer']:
            pcells={x.attrib['r']:x for x in parse(new,newnames['产物']).iter(S+'c')};n=str(req['footer']['before'])
            label={'full':('套餐一（色带+三方音源及歌词）' if req['buildId'] in ('multiwindow-full-stock30814-20261130-153600','multiwindow-full-05.33.33-20261130-204000000') else '完整增强＋采集'),'sr-sample':'SR增强','music-enhancement':'音乐增强'}[req['profile']]
            expected=[req['enhancementRevision'],req['buildId'],label,req['enhancementId'],'保留两件','4','未归档','','','本地验包通过','未验收']
            assert [text(new,pcells.get(chr(c)+n)) for c in range(ord('A'),ord('K')+1)]==expected,'New product row differs from accepted identity'
            assert number_format(after_styles,after_styles.find(S+'cellXfs')[int(pcells['F'+n].attrib.get('s','0'))].attrib.get('numFmtId','0'))==number_format(E.Element(S+'styleSheet'),'1'),'Approved product integer number format changed'
            for link in req['links']:
                c=assetcells['E'+link['cell'][1:]]
                assert number_format(after_styles,after_styles.find(S+'cellXfs')[int(c.attrib.get('s','0'))].attrib.get('numFmtId','0'))==number_format(E.Element(S+'styleSheet'),'3'),'Approved attachment byte-count format changed'
    result={'preserved':True,'oldCellsNativeChecked':checked,'existingLinksPreserved':native_preserved,'newExactLinks':4,'canonicalWritten':False}
    (work/'NATIVE-CHECK.footer-height-ready.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8');print(json.dumps(result))
if __name__=='__main__':run(sys.argv[1])
