"""Construct isolated source postimages and fixed input pins; never execute app code."""
from pathlib import Path
import difflib
import hashlib
import json

TASK = Path(__file__).resolve().parent
ROOT = TASK.parent.parent
assert TASK == Path('E:/muwindown/HozonMultiWindow-app-enhance/patches/coldstart-selection-intent-20261118-r2')
JAVA = 'target/java/com/hozonauto/netahome/dockcard/media/sources/'
R2 = 'patches/coldstart-closeout-20261118-r2/'
DIRECTORY = JAVA + 'SourceDirectory.java'
EXISTING = [DIRECTORY, JAVA+'SourceRuntime.java', JAVA+'FollowDiagnostics.java', 'scripts/f10_contract.py']
PINS = EXISTING + [JAVA+name+'.java' for name in (
    'SourceCatalog', 'SourceAvailability', 'SourceDiscovery', 'SourcePicker', 'SelectionGuard',
    'SelectedObservationOwner', 'PlaybackSourceFollower', 'BrowserSession')]
PINS += [R2+'before/SourceDirectory.java', R2+'candidate/SourceDirectory.java', R2+'candidate.diff', R2+'REPORT.md',
         R2+'INPUTS.json', R2+'VERIFY.json',
         'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali',
         'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaManager.smali',
         'target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java',
         'scripts/export_delegate.py', 'docs/music-external-membership.md',
         'docs/music-public-priority-policy.md', JAVA+'SourceBar.java',
         'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali',
         'patches/coldstart-member-mainline-20261118/APPLICATION.json']
EXTERNAL = [ROOT.parent/'specs/enhancement-roadmap/tickets/selected-source-observation-20261112.md',
            Path('C:/Users/W/.agents/skills/app-enhance/SKILL.md'),
            Path('C:/Users/W/.agents/skills/app-enhance/references/sop.md'),
            Path('C:/Users/W/.agents/skills/app-enhance/references/smali.md')]

def record(path):
    data = path.read_bytes()
    return {'path':str(path.resolve()).replace('\\','/'), 'bytes':len(data),
            'sha256':hashlib.sha256(data).hexdigest()}

def write(name, data):
    dest = TASK/name
    assert dest.resolve().is_relative_to(TASK)
    dest.parent.mkdir(parents=True, exist_ok=True)
    with dest.open('xb') as stream:
        stream.write(data)

def replace(text, old, new):
    if text.count(old) != 1:
        raise ValueError('Expected one exact source seam: '+old[:90])
    return text.replace(old, new)

def directory(text):
    text = replace(text, '    private static final String OEM_MEMBERS="oem_members_v3";',
                   '    private static final String OEM_MEMBERS="oem_members_v3", SELECTED_IDENTITY="selected_identity_v1";')
    text = replace(text, '''                for(String key:current) { SourceCatalog.Entry value=SourceCatalog.byKey(key);if(value!=null&&!value.external())nativeKeys.add(key); }''',
                   '''                if(preferences(c).contains(OEM_MEMBERS)) {
                    JSONArray savedNative=array(preferences(c).getString(OEM_MEMBERS,"[]"));
                    for(int i=0;i<savedNative.length();i++)nativeKeys.add(savedNative.optString(i));
                } else for(String key:current) { SourceCatalog.Entry value=SourceCatalog.byKey(key);if(value!=null&&!value.external())nativeKeys.add(key); }''')
    text = replace(text, '            boolean netease=netease(helper); LinkedHashSet<String> joined=members(c), keys=new LinkedHashSet<String>();',
                   '            pinSelectionIdentity(c);\n            boolean netease=netease(helper); LinkedHashSet<String> joined=members(c), keys=new LinkedHashSet<String>();')
    text = replace(text, '            JSONArray saved=array(preferences(c).getString(ORDER,"[]"));\n            for(int i=0;i<saved.length();i++) add(keys,c,SourceCatalog.byKey(saved.optString(i)),netease,joined,nativeKeys);',
                   '            LinkedHashSet<String> intent=orderedIntent(c);\n            for(String key:intent) add(keys,c,SourceCatalog.byKey(key),netease,joined,nativeKeys);')
    text = replace(text, '            set(helper,"iconList",beans); save(c,keys);',
                   '            set(helper,"iconList",beans); save(c,intent);\n            FollowDiagnostics.intent(1,0,0,SelectionGuard.current().uiId,intent.size(),keys.size(),suspended(intent,keys));')
    start = text.index('    static void persist(Object helper,int selectedId) {')
    end = text.index('    public static boolean bindIcon(', start)
    text = text[:start]+'''    /** Saved declarations retain invisible members; this set never grants runtime membership. */
    private static LinkedHashSet<String> declared(Context c) {
        LinkedHashSet<String> keys=new LinkedHashSet<String>();
        JSONArray nativeRows=array(preferences(c).getString(OEM_MEMBERS,"[]"));
        for(int i=0;i<nativeRows.length();i++) {
            SourceCatalog.Entry e=SourceCatalog.byKey(nativeRows.optString(i));
            if(e!=null && !e.external()) keys.add(e.key);
        }
        JSONArray rows=array(preferences(c).getString(MEMBERS,"[]"));
        for(int i=0;i<rows.length();i++) {
            JSONObject row=rows.optJSONObject(i); if(row==null) continue;
            String pkg=row.optString("package",""); if(!pkg.isEmpty()) keys.add("app:"+pkg);
        }
        return keys;
    }
    private static LinkedHashSet<String> orderedIntent(Context c) {
        LinkedHashSet<String> allowed=declared(c), keys=new LinkedHashSet<String>();
        JSONArray rows=array(preferences(c).getString(ORDER,"[]"));
        for(int i=0;i<rows.length();i++) {String key=rows.optString(i);if(allowed.contains(key))keys.add(key);}
        keys.addAll(allowed); return keys;
    }
    private static int suspended(Iterable<String> intent,java.util.Set<String> visible) {
        int count=0;for(String key:intent)if(!visible.contains(key))count++;return count;
    }
    /** Migrate from saved membership only, never from discovery or the currently installed signer. */
    private static void pinSelectionIdentity(Context c) {
        SharedPreferences p=preferences(c);String key=p.getString(SELECTED,"");
        if(!key.startsWith("app:") || p.contains(SELECTED_IDENTITY))return;
        String signer=null;JSONArray rows=array(p.getString(MEMBERS,"[]"));
        for(int i=0;i<rows.length();i++) {
            JSONObject row=rows.optJSONObject(i);if(row==null || !key.equals("app:"+row.optString("package","")))continue;
            String value=row.optString("signer","");
            if(signer!=null && !signer.equals(value)) {signer="";break;} signer=value;
        }
        p.edit().putString(SELECTED_IDENTITY,new JSONArray().put(key).put(signer==null?"":signer).toString()).apply();
    }
    private static boolean selectionIdentity(Context c,SourceCatalog.Entry entry) {
        if(!entry.external())return true;
        JSONArray identity=array(preferences(c).getString(SELECTED_IDENTITY,"[]"));
        return entry.key.equals(identity.optString(0)) && !entry.signerSha256.isEmpty()
                && entry.signerSha256.equals(identity.optString(1));
    }
    /** Only an actual explicit selection or an already qualified automatic follow may replace saved intent. */
    static void persist(Object helper,int selectedId,int origin) {
        SelectionGuard.main();
        if(origin!=SelectedObservationOwner.EXPLICIT && origin!=SelectedObservationOwner.AUTOMATIC)
            throw new IllegalArgumentException("Selection persistence requires a committed origin");
        try {
            Context c=(Context)field(helper,"mContext");LinkedHashSet<String> intent=orderedIntent(c), visible=actual(helper);
            SourceCatalog.Entry selected=SourceCatalog.byUi(selectedId);
            if(selectedId!=0 && (selected==null || !visible.contains(selected.key) || !intent.contains(selected.key))
                    || selectedId==0 && origin!=SelectedObservationOwner.EXPLICIT) {
                FollowDiagnostics.intent(3,9,selectedId,selectedId,intent.size(),visible.size(),suspended(intent,visible));return;
            }
            LinkedHashSet<String> ordered=new LinkedHashSet<String>();
            if(selected!=null)ordered.add(selected.key);ordered.addAll(intent);
            JSONArray rows=new JSONArray();for(String key:ordered)rows.put(key);
            JSONArray identity=new JSONArray();if(selected!=null && selected.external())identity.put(selected.key).put(selected.signerSha256);
            preferences(c).edit().putString(ORDER,rows.toString()).putString(SELECTED,selected==null?"":selected.key)
                    .putString(SELECTED_IDENTITY,identity.toString()).apply();
            FollowDiagnostics.intent(3,origin==SelectedObservationOwner.EXPLICIT?7:8,selectedId,selectedId,
                    ordered.size(),visible.size(),suspended(ordered,visible));
        }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
''' +text[end:]
    start = text.index('    public static int restoredId(Object helper,int fallback) {')
    end = text.index('    public static void refreshView(', start)
    text = text[:start]+'''    private static int resolved(Object helper,Context c,String key,int result,int next) throws ReflectiveOperationException {
        LinkedHashSet<String> intent=orderedIntent(c), visible=actual(helper);
        SourceCatalog.Entry desired=SourceCatalog.byKey(key);
        FollowDiagnostics.intent(2,result,desired==null?0:desired.uiId,next,intent.size(),visible.size(),suspended(intent,visible));
        return next;
    }
    public static int restoredId(Object helper,int fallback) {
        try{
            Context c=(Context)field(helper,"mContext");SharedPreferences p=preferences(c);pinSelectionIdentity(c);
            String key=p.getString(SELECTED,"");
            if(p.contains(SELECTED)) {
                if(key.isEmpty())return resolved(helper,c,key,2,0);
                if(!declared(c).contains(key)) {
                    p.edit().putString(SELECTED,"").putString(SELECTED_IDENTITY,"[]").apply();
                    return resolved(helper,c,key,6,0);
                }
                SourceCatalog.Entry saved=SourceCatalog.byKey(key);
                if(saved==null)return resolved(helper,c,key,4,0);
                if(!selectionIdentity(c,saved))return resolved(helper,c,key,5,0);
                if(joined(helper,saved)&&available(c,saved,netease(helper)))return resolved(helper,c,key,3,saved.uiId);
                return resolved(helper,c,key,4,0);
            }
            SourceCatalog.Entry e=SourceCatalog.byUi(fallback);
            if(e!=null&&joined(helper,e)&&available(c,e,netease(helper)))return resolved(helper,c,"",1,fallback);
            List<?> beans=(List<?>)field(helper,"iconList");
            return resolved(helper,c,"",1,beans.isEmpty()?0:(Integer)invoke(beans.get(0),"getMediaSource",new Class<?>[0]));
        }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
    }
''' +text[end:]
    return text

def runtime(text):
    text=replace(text, '''        if(fallback==null) { if(!SelectionGuard.emptySelected()) restoreSelection(0); return; }
        if(current==null && SelectionGuard.emptySelected() || current!=null && !keys.contains(current.key)) restoreSelection(fallback.uiId);''', '''        int fallbackId=current!=null && keys.contains(current.key)?current.uiId:fallback==null?0:fallback.uiId;
        int nextId=SourceDirectory.restoredId(directory,fallbackId);
        restoreSelection(nextId);''')
    text=replace(text, 'SourceDirectory.persist(h, nextId);', 'SourceDirectory.persist(h, nextId, SelectedObservationOwner.EXPLICIT);')
    text=replace(text, 'SourceDirectory.persist(h, entry.uiId);', 'SourceDirectory.persist(h, entry.uiId, SelectedObservationOwner.AUTOMATIC);')
    text=replace(text, '''    public static void restoreSelection(int nextId) {
        SelectionGuard.main(); if(!helperLeaseCurrent(cardLease)) return;''', '''    public static void restoreSelection(int nextId) {
        SelectionGuard.main(); if(!helperLeaseCurrent(cardLease)) {FollowDiagnostics.intent(4,12,nextId,nextId,0,0,0);return;}''')
    text=replace(text, '''            if(observation!=null) observation.selected(entry,SelectedObservationOwner.RESTORED);
            return;''', '''            if(observation!=null) observation.selected(entry,SelectedObservationOwner.RESTORED);
            FollowDiagnostics.intent(4,10,nextId,nextId,0,0,0);return;''')
    text=replace(text, '        Object directory=helper.get(); if(directory!=null) SourceDirectory.persist(directory,nextId);',
                 '        // A passive bind changes only the live projection; durable intent belongs to real selection commits.\n        FollowDiagnostics.intent(4,11,nextId,nextId,0,0,0);')
    text=replace(text, '            if (!SelectionGuard.emptySelected()) beforeSelect(0);',
                 '            beforeSelect(0); // A real empty-choice callback also supersedes a suspended saved intent.')
    return text

def diagnostics(text):
    return replace(text, '    private static void append(final String tag,final String row) {', '''    private static final long[] INTENT_COUNTS=new long[5*16], INTENT_LAST=new long[5*16],
            INTENT_SELECTION=new long[5*16], INTENT_CONNECTION=new long[5*16];
    private static final int[] INTENT_NEXT=new int[5*16];
    private static long intentWindow,intentSuppressed;private static int intentWindowRows;
    /** Selection/order projection evidence only. Uses the existing bounded queue and F10 writer. */
    static synchronized void intent(int event,int result,int desired,int next,int order,int visible,int suspended) {
        try {
            if(event<1 || event>4 || result<0 || result>12 || order<0 || visible<0 || suspended<0)return;
            int key=event*16+result;long n=INTENT_COUNTS[key];long count=n==Long.MAX_VALUE?n:n+1;INTENT_COUNTS[key]=count;
            long now=SystemClock.elapsedRealtime();SelectionGuard.Stamp stamp=SelectionGuard.current();
            if(INTENT_LAST[key]!=0 && now-INTENT_LAST[key]<5000L && INTENT_SELECTION[key]==stamp.selectionEpoch
                    && INTENT_CONNECTION[key]==stamp.connectionEpoch && INTENT_NEXT[key]==next) {
                if(intentSuppressed<Long.MAX_VALUE)intentSuppressed++;return;
            }
            if(intentWindow==0 || now-intentWindow>=10000L) {intentWindow=now;intentWindowRows=0;}
            if(intentWindowRows>=24) {if(intentSuppressed<Long.MAX_VALUE)intentSuppressed++;return;}
            INTENT_LAST[key]=now;INTENT_SELECTION[key]=stamp.selectionEpoch;INTENT_CONNECTION[key]=stamp.connectionEpoch;
            INTENT_NEXT[key]=next;intentWindowRows++;
            append("music_intent","v=1 pid="+android.os.Process.myPid()+" mono_ms="+now
                    +" event="+event+" result="+result+" desired="+desired+" next="+next+" selected="+stamp.uiId
                    +" selection="+stamp.selectionEpoch+" connection="+stamp.connectionEpoch+" card="+SourceRuntime.cardEpoch()
                    +" order="+order+" visible="+visible+" suspended="+suspended
                    +" count="+count+" suppressed="+intentSuppressed+" dropped="+DROPPED.get());
        } catch(Throwable ignored) { }
    }
    private static void append(final String tag,final String row) {''')

def contract(text):
    return replace(text, "('music_identity','music_route','music_follow','music_delegate')",
                   "('music_identity','music_route','music_follow','music_delegate','music_intent')")

def main():
    if (TASK/'INPUTS.json').exists() or (TASK/'candidate').exists():
        raise SystemExit('Refusing to replace an existing captured candidate')
    pins=[record(ROOT/name) for name in PINS]+[record(path) for path in EXTERNAL]
    production=(ROOT/DIRECTORY).read_bytes()
    r2=(ROOT/R2/'candidate/SourceDirectory.java').read_bytes()
    if hashlib.sha256(r2).hexdigest()!='cf6cfb2bae53e21933bd1adf74be2579036016b5e820c79ae4869c20dcec5a14':
        raise SystemExit('The reviewed fixed C01 r2 postimage drifted')
    if production!=r2:
        raise SystemExit('Production SourceDirectory does not equal the root-confirmed C01 r2 postimage')
    diffs=[]
    for name, edit in zip(EXISTING, (directory,runtime,diagnostics,contract)):
        before=r2 if name==DIRECTORY else (ROOT/name).read_bytes()
        normalized=before.decode('utf-8').replace('\r\n','\n')
        after=edit(normalized).replace('\n','\r\n' if b'\r\n' in before else '\n').encode('utf-8')
        write('before/'+name, before)
        write('candidate/'+name, after)
        diffs.append(''.join(difflib.unified_diff(before.decode('utf-8').splitlines(keepends=True),
                      after.decode('utf-8').splitlines(keepends=True),fromfile='a/'+name,tofile='b/'+name)))
    new_name='scripts/export_selection_intent.py'
    new_data=(TASK/'export_selection_intent.py').read_bytes()
    write('candidate/'+new_name,new_data)
    diffs.append(''.join(difflib.unified_diff([],new_data.decode('utf-8').splitlines(keepends=True),
                         fromfile='/dev/null',tofile='b/'+new_name)))
    write('candidate.diff',''.join(diffs).encode('utf-8'))
    write('INPUTS.json',(json.dumps({'date':'2026-11-18','declaredHead':'0bcf341563d84ad79a576a89b377c23f198d4e15',
        'gitQueried':False,'directoryBase':'fixed C01 r2 postimage; all other files use pinned production bytes',
        'inputs':pins},ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
    print(json.dumps({'capturedInputs':len(pins),'existingCandidateFiles':len(EXISTING),
                      'newCandidateFiles':1,'productionWrites':0,'appExecution':False}))

if __name__=='__main__':main()
