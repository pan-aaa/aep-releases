from pathlib import Path
import hashlib, json

OUT=Path(__file__).resolve().parent
SRC=OUT/'candidate/project/target/java/com/hozonauto/netahome/dockcard/media/sources'
def edit(name, edits):
    p=SRC/name
    t=p.read_text('utf-8')
    for before,after in edits:
        assert t.count(before)==1, (name, before[:140], t.count(before))
        t=t.replace(before,after)
    p.write_text(t,'utf-8')

def main():
    edit('SelectedObservationOwner.java',[
      ('import android.content.pm.PackageManager;', 'import android.content.pm.PackageManager;\nimport android.content.pm.PackageInfo;'),
      ('private long expectedUpdated=-1;', 'private long expectedUpdated=-1, expectedInstalled=-1;\n    private boolean packageRecheck;\n    private long packageCandidateUpdated=-1, packageCandidateAt;'),
      ('membership, updated;', 'membership, updated, installed;'),
      ('membership=owner.memberEpoch; updated=owner.expectedUpdated; origin=owner.origin;', 'membership=owner.memberEpoch; updated=owner.expectedUpdated; installed=owner.expectedInstalled; origin=owner.origin;'),
      ('final long updated;\n        final boolean explicitPublic;', 'final long updated, installed;\n        final boolean explicitPublic;'),
      ('''Seed(MediaController value, SelectionGuard.Stamp selected, int expected, long version, boolean qualified) {
            controller=value; stamp=selected; uid=expected; updated=version; explicitPublic=qualified;''', '''Seed(MediaController value, SelectionGuard.Stamp selected, int expected, long version, long firstInstall, boolean qualified) {
            controller=value; stamp=selected; uid=expected; updated=version; installed=firstInstall; explicitPublic=qualified;'''),
      ('''        expectedUid=-1; expectedUpdated=-1;
        try {
            expectedUid=context.getPackageManager().getApplicationInfo(value.packageName,0).uid;
            expectedUpdated=context.getPackageManager().getPackageInfo(value.packageName,0).lastUpdateTime;''', '''        expectedUid=-1; expectedUpdated=-1; expectedInstalled=-1;
        packageRecheck=false; packageCandidateUpdated=-1; packageCandidateAt=0;
        try {
            expectedUid=context.getPackageManager().getApplicationInfo(value.packageName,0).uid;
            PackageInfo info=context.getPackageManager().getPackageInfo(value.packageName,0);
            expectedUpdated=info.lastUpdateTime; expectedInstalled=info.firstInstallTime;'''),
      ('''        explicitPublic=false; invalidate(4,false); delegated=false; request(0L);
    }
    private void invalidate''','''        explicitPublic=false; invalidate(4,false); packageRecheck=true; delegated=false; request(0L);
    }
    /** Runs only after this selected package's change notification. Pure proof reads never rotate anchors. */
    private boolean recheckPackage() {
        if (!packageRecheck) return true;
        int uid=-1, signer=-1; long updated=-1, installed=-1;
        int kind=6;
        try {
            SourceAvailability available=SourceAvailability.inspect(context,entry);
            uid=available.uid;
            if (available.installed) {
                PackageInfo info=context.getPackageManager().getPackageInfo(entry.packageName,0);
                updated=info.lastUpdateTime; installed=info.firstInstallTime;
            }
            if (!current() || delegated || !available.installed || !available.enabled
                    || expectedUid<0 || expectedUpdated<0 || expectedInstalled<0) kind=6;
            else if (uid!=expectedUid) kind=3;
            else if (!(signer=SourceAvailability.knownSigner(context,entry)?1:0).equals(1)) kind=4;
            else if (installed!=expectedInstalled || updated<expectedUpdated) kind=5;
            else if (updated==expectedUpdated) {
                identityLog(2,uid,updated,installed,signer);
                packageRecheck=false; packageCandidateUpdated=-1; packageCandidateAt=0;
                return true;
            } else {
                long now=SystemClock.elapsedRealtime();
                if (packageCandidateUpdated!=updated) {
                    packageCandidateUpdated=updated; packageCandidateAt=now;
                    identityLog(0,uid,updated,installed,signer); request(150L); return false;
                }
                if (now-packageCandidateAt<150L) { request(150L); return false; }
                // Retire every old observation/StrictApp proof before advancing only the version anchor.
                invalidate(4,false); explicitPublic=false;
                identityLog(1,uid,updated,installed,signer);
                expectedUpdated=updated; packageRecheck=false;
                return true;
            }
        } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { kind=6; }
        packageCandidateUpdated=-1; packageCandidateAt=0;
        identityLog(kind,uid,updated,installed,signer); return false;
    }
    private void identityLog(int kind,int uid,long updated,long installed,int signer) {
        FollowDiagnostics.identity(kind,entry==null?0:entry.uiId,desktopEpoch,observationEpoch,
                expectedUid,uid,expectedUpdated,updated,expectedInstalled,installed,signer);
    }
    private void invalidate'''),
      ('observationEpoch++; trackEpoch++; delegated=false;\n        if (retire)', 'observationEpoch++; trackEpoch++; delegated=false; packageCandidateUpdated=-1; packageCandidateAt=0;\n        if (retire)'),
      ('expectedUid=-1; expectedUpdated=-1; explicitPublic=false; }', 'expectedUid=-1; expectedUpdated=-1; expectedInstalled=-1; packageRecheck=false; explicitPublic=false; }'),
      ('if (!permission()) { invalidate(3,false); log(43,3); return; }\n            if (sessions==null)', 'if (!permission()) { invalidate(3,false); log(43,3); return; }\n            if (!recheckPackage()) return;\n            if (sessions==null)'),
      ('&& proof.uid==expectedUid && proof.updated==expectedUpdated;', '&& proof.uid==expectedUid && proof.updated==expectedUpdated && proof.installed==expectedInstalled;'),
      ('''        if (expectedUid<0 || expectedUpdated<0) return 4;
        try {
            if (context.getPackageManager().getPackageInfo(entry.packageName,0).lastUpdateTime!=expectedUpdated) return 4;''', '''        if (expectedUid<0 || expectedUpdated<0 || expectedInstalled<0 || packageRecheck) return 4;
        try {
            PackageInfo info=context.getPackageManager().getPackageInfo(entry.packageName,0);
            if (info.lastUpdateTime!=expectedUpdated || info.firstInstallTime!=expectedInstalled) return 4;'''),
      ('final int uid; final long updated;', 'final int uid; final long updated, installed;'),
      ('int captured=-1; long version=-1;', 'int captured=-1; long version=-1, first=-1;'),
      ('version=context.getPackageManager().getPackageInfo(packageName,0).lastUpdateTime;', 'PackageInfo info=context.getPackageManager().getPackageInfo(packageName,0);\n                version=info.lastUpdateTime; first=info.firstInstallTime;'),
      ('uid=captured; updated=version;', 'uid=captured; updated=version; installed=first;'),
      ('if (replaced || uid<0 || updated<0) return false;', 'if (replaced || uid<0 || updated<0 || installed<0) return false;'),
      ('''return app.enabled && app.uid==uid && context.getPackageManager().getPackageInfo(packageName,0).lastUpdateTime==updated;''','''PackageInfo info=context.getPackageManager().getPackageInfo(packageName,0);
                return app.enabled && app.uid==uid && info.lastUpdateTime==updated && info.firstInstallTime==installed;'''),
    ])
    # Both seed consumers must compare the complete installation anchor.
    p=SRC/'SelectedObservationOwner.java'; t=p.read_text('utf-8')
    assert t.count('&& seed.uid==expectedUid && seed.updated==expectedUpdated)')==2
    t=t.replace('&& seed.uid==expectedUid && seed.updated==expectedUpdated)', '&& seed.uid==expectedUid && seed.updated==expectedUpdated && seed.installed==expectedInstalled)')
    t=t.replace('void cardDelegated(Seed seed) {\n        SelectionGuard.main();\n        if (!current()) return;',
                'void cardDelegated(Seed seed) {\n        SelectionGuard.main();\n        if (!current()) return;\n        if (packageRecheck) { request(0L); return; }')
    # Keep assignment and signer comparison primitive; no new class is introduced.
    t=t.replace('else if (!(signer=SourceAvailability.knownSigner(context,entry)?1:0).equals(1)) kind=4;', 'else if ((signer=SourceAvailability.knownSigner(context,entry)?1:0)!=1) kind=4;')
    p.write_text(t,'utf-8')
    edit('BrowserSession.java',[
      ('private final long expectedUpdated;', 'private final long expectedUpdated, expectedInstalled;'),
      ('expectedUid = SourceAvailability.inspect(context, entry).uid; expectedUpdated = packageUpdated();', 'expectedUid = SourceAvailability.inspect(context, entry).uid; expectedUpdated = packageUpdated(); expectedInstalled = packageInstalled();'),
      ('int previousUid, long previousUpdated)', 'int previousUid, long previousUpdated, long previousInstalled)'),
      ('expectedUid = previousUid; expectedUpdated = previousUpdated; recoveredSelection = true;', 'expectedUid = previousUid; expectedUpdated = previousUpdated; expectedInstalled = previousInstalled; recoveredSelection = true;'),
      ('long expectedUpdated() { return expectedUpdated; }', 'long expectedUpdated() { return expectedUpdated; }\n    long expectedInstalled() { return expectedInstalled; }'),
      ('''    BrowserSession(Context context, SourceCatalog.Entry entry, SelectionGuard.Stamp stamp, Sink sink,
                   int previousUid''','''    private long packageInstalled() {
        try { return context.getPackageManager().getPackageInfo(entry.packageName, 0).firstInstallTime; }
        catch (PackageManager.NameNotFoundException | RuntimeException unavailable) { return -1L; }
    }
    BrowserSession(Context context, SourceCatalog.Entry entry, SelectionGuard.Stamp stamp, Sink sink,
                   int previousUid'''),
      ('&& expectedUid >= 0 && expectedUpdated >= 0 && packageUpdated() == expectedUpdated', '&& expectedUid >= 0 && expectedUpdated >= 0 && packageUpdated() == expectedUpdated\n                && expectedInstalled >= 0 && packageInstalled() == expectedInstalled'),
      ('|| expectedUid!=proof.uid || expectedUpdated!=proof.updated)', '|| expectedUid!=proof.uid || expectedUpdated!=proof.updated || expectedInstalled!=proof.installed)'),
      ('new SelectedObservationOwner.Seed(null,stamp,expectedUid,expectedUpdated,true)', 'new SelectedObservationOwner.Seed(null,stamp,expectedUid,expectedUpdated,expectedInstalled,true)'),
      ('|| SourceAvailability.identityRejection(context,entry,expectedUid)!=null || packageUpdated()!=expectedUpdated)', '|| SourceAvailability.identityRejection(context,entry,expectedUid)!=null || packageUpdated()!=expectedUpdated\n                    || expectedInstalled<0 || packageInstalled()!=expectedInstalled)'),
      ('new SelectedObservationOwner.Seed(controller,stamp,expectedUid,expectedUpdated,publicRoute && !observedRoute)', 'new SelectedObservationOwner.Seed(controller,stamp,expectedUid,expectedUpdated,expectedInstalled,publicRoute && !observedRoute)'),
      ('if (recoveredSelection && (expectedUpdated < 0 || packageUpdated() != expectedUpdated))', 'if (expectedInstalled < 0 || packageInstalled() != expectedInstalled\n                || recoveredSelection && (expectedUpdated < 0 || packageUpdated() != expectedUpdated))'),
    ])
    edit('SourceRuntime.java',[
      ('int previousUid = browser.expectedUid(); long previousUpdated = browser.expectedUpdated();', 'int previousUid = browser.expectedUid(); long previousUpdated = browser.expectedUpdated(), previousInstalled = browser.expectedInstalled();'),
      ('new RecoverySink(), previousUid, previousUpdated)', 'new RecoverySink(), previousUid, previousUpdated, previousInstalled)'),
      ('new RecoverySink(),proof.uid,proof.updated)', 'new RecoverySink(),proof.uid,proof.updated,proof.installed)'),
    ])
    edit('PlaybackSourceFollower.java',[
      ('selected.uid!=proof.uid || selected.updated!=proof.updated || !proof.issuer.seedPermitted(proof)', 'selected.uid!=proof.uid || selected.updated!=proof.updated || selected.installed!=proof.installed || !proof.issuer.seedPermitted(proof)'),
      ('final String packageName; final int uid; final long updated;', 'final String packageName; final int uid; final long updated, installed;'),
      ('int identityUid = -1; long identityUpdated = -1;', 'int identityUid = -1; long identityUpdated = -1, identityInstalled = -1;'),
      ('identityUid = app.uid; identityUpdated = pkg.lastUpdateTime;', 'identityUid = app.uid; identityUpdated = pkg.lastUpdateTime; identityInstalled = pkg.firstInstallTime;'),
      ('uid = identityUid; updated = identityUpdated;', 'uid = identityUid; updated = identityUpdated; installed = identityInstalled;'),
      ('if (destroyed || replaced || uid < 0 || updated < 0)', 'if (destroyed || replaced || uid < 0 || updated < 0 || installed < 0)'),
      ('''                return app.uid == uid && app.enabled
                        && context.getPackageManager().getPackageInfo(packageName, 0).lastUpdateTime == updated;''','''                PackageInfo pkg = context.getPackageManager().getPackageInfo(packageName, 0);
                return app.uid == uid && app.enabled && pkg.lastUpdateTime == updated && pkg.firstInstallTime == installed;'''),
    ])
    edit('FollowDiagnostics.java',[
      ('private static final long[] COUNTS=new long[29], LAST=new long[29];', 'private static final long[] COUNTS=new long[29], LAST=new long[29];\n    private static final long[] IDENTITY_COUNTS=new long[7], IDENTITY_LAST=new long[7];'),
      ('''        try { QUEUE.execute(new Runnable(){@Override public void run(){
            try { RoadTestLog.ssLog("music_follow","v=1 pid="''', '''        append("music_follow","v=1 pid="'''),
      ('''null_index="+nullIndex+" null_uid="+nullUid+" null_updated="+nullUpdated)); }
            catch(Throwable ignored){DROPPED.incrementAndGet();}
        }}); } catch(RuntimeException busy){DROPPED.incrementAndGet();}
    }
}''','''null_index="+nullIndex+" null_uid="+nullUid+" null_updated="+nullUpdated));
    }
    /** Separate F10 schema; never consumes OfflineMusicDiagnostics stage/reason slots. */
    static synchronized void identity(int kind,int source,long desktop,long observation,int expectedUid,int actualUid,
                                      long expectedUpdated,long actualUpdated,long expectedInstalled,long actualInstalled,int signer) {
        try {
            if(kind<0 || kind>=IDENTITY_COUNTS.length) return;
            long n=IDENTITY_COUNTS[kind]; long count=n==Long.MAX_VALUE?n:n+1; IDENTITY_COUNTS[kind]=count;
            long now=SystemClock.elapsedRealtime();
            if(IDENTITY_LAST[kind]!=0 && now-IDENTITY_LAST[kind]<5000L) return;
            IDENTITY_LAST[kind]=now;
            SelectionGuard.Stamp stamp=SelectionGuard.current();
            append("music_identity","v=1 pid="+android.os.Process.myPid()+" mono_ms="+now+" kind="+kind
                    +" source="+source+" desktop="+desktop+" observation="+observation
                    +" selection="+stamp.selectionEpoch+" connection="+stamp.connectionEpoch
                    +" expected_uid="+expectedUid+" actual_uid="+actualUid
                    +" expected_updated="+expectedUpdated+" actual_updated="+actualUpdated
                    +" expected_installed="+expectedInstalled+" actual_installed="+actualInstalled
                    +" signer="+signer+" count="+count+" dropped="+DROPPED.get());
        } catch(Throwable ignored) { DROPPED.incrementAndGet(); }
    }
    private static void append(final String tag,final String row) {
        try { QUEUE.execute(new Runnable(){@Override public void run(){
            try { RoadTestLog.ssLog(tag,row); }
            catch(Throwable ignored){DROPPED.incrementAndGet();}
        }}); } catch(RuntimeException busy){DROPPED.incrementAndGet();}
    }
}'''),
    ])
    print('Updated five isolated Java files; no production mutation.')
if __name__=='__main__': main()
