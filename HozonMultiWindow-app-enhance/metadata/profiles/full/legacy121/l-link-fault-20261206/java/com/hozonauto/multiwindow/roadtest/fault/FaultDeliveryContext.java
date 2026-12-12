package com.hozonauto.multiwindow.roadtest.fault;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
/** Carries immutable original-callback context across Activity.runOnUiThread.
 * No OEM admission, timer, callback, exception, or Binder operation is replaced. */
public final class FaultDeliveryContext {
  public static final int NON_REAR=1, WHEELS=2, REAR_LEFT=4, REAR_MIDDLE=8, REAR_RIGHT=16;
  public static final class Scope {
    final FaultSnapshotSource source;
    final FaultIdentityJournal.Snapshot before;
    final Scope parent;
    final FaultCallEpoch.Lease lease;
    Envelope emission;
    Scope(FaultSnapshotSource source,FaultIdentityJournal.Snapshot before,Scope parent,FaultCallEpoch.Lease lease){
      this.source=source;this.before=before;this.parent=parent;this.lease=lease;
    }
  }
  public static final class Envelope {
    public final boolean known, show;
    public final Set<String> admitted;
    public final FaultIdentityJournal.Snapshot snapshot;
    final FaultSnapshotSource source;
    final FaultCallEpoch.Lease lease;
    Envelope(boolean known,boolean show,Set<String> admitted,FaultSnapshotSource source,FaultIdentityJournal.Snapshot snapshot,FaultCallEpoch.Lease lease){
      this.known=known;this.show=show;this.admitted=Collections.unmodifiableSet(new HashSet<String>(admitted));
      this.source=source;this.snapshot=snapshot;this.lease=lease;
    }
  }
  private static final class Registry {
    static final ThreadLocal<Scope> INSPECTION=new ThreadLocal<Scope>();
    static final ThreadLocal<Envelope> ACTIVE=new ThreadLocal<Envelope>();
  }
  private FaultDeliveryContext(){}
  public static Scope begin(FaultSnapshotSource source){
    return begin(source,source);
  }
  public static Scope begin(FaultSnapshotSource source,Object utility){
    FaultCallEpoch.Lease lease=null;
    try {
      lease=FaultCallEpoch.enter(utility);
      Scope scope=new Scope(source,source==null?null:source.mwFaultSnapshot(),Registry.INSPECTION.get(),lease);
      Registry.INSPECTION.set(scope);return scope;
    } catch(Throwable ignored){FaultCallEpoch.leave(lease);clearInspection();return null;}
  }
  public static void end(Scope scope){
    if(scope==null)return;
    try {
      if(Registry.INSPECTION.get()!=scope){Registry.INSPECTION.remove();return;}
      if(scope.parent==null)Registry.INSPECTION.remove();else Registry.INSPECTION.set(scope.parent);
    } catch(Throwable ignored){clearInspection();}
    finally {FaultCallEpoch.leave(scope.lease);}
  }
  public static void prepare(int mask,boolean show){
    try {
      Scope scope=Registry.INSPECTION.get();if(scope==null)return;
      scope.emission=null;
      FaultIdentityJournal.Snapshot after=scope.source==null?null:scope.source.mwFaultSnapshot();
      boolean known=FaultCallEpoch.isCurrent(scope.lease) && mask>=0 && (mask&~31)==0 && scope.before!=null && scope.before.known
          && after!=null && after.known && after.generation==scope.before.generation;
      Set<String> admitted=new HashSet<String>();
      if(known && show){
        for(String identity:after.active){
          boolean rear=identity.startsWith("belt:rear-");
          if((!rear&&(mask&NON_REAR)!=0) || (identity.startsWith("wheel:")&&(mask&WHEELS)!=0)
              || (identity.startsWith("belt:rear-left@")&&(mask&REAR_LEFT)!=0)
              || (identity.startsWith("belt:rear-middle@")&&(mask&REAR_MIDDLE)!=0)
              || (identity.startsWith("belt:rear-right@")&&(mask&REAR_RIGHT)!=0))admitted.add(identity);
        }
      }
      scope.emission=new Envelope(known,show,admitted,scope.source,after,scope.lease);
    } catch(Throwable ignored){
      try{Scope scope=Registry.INSPECTION.get();if(scope!=null)scope.emission=null;}catch(Throwable nested){clearInspection();}
    }
  }
  /** The original small-card callback immediately follows its full-card
   * callback and may re-enter updateFaultState using the Activity's full show
   * value. It must carry that exact emission, never invent a new admission. */
  public static void prepareSmall(){}
  public static Envelope capture(){
    try {Scope scope=Registry.INSPECTION.get();return scope==null?Registry.ACTIVE.get():scope.emission;}catch(Throwable ignored){return null;}
  }
  public static Envelope current(){try{return Registry.ACTIVE.get();}catch(Throwable ignored){return null;}}
  public static boolean isCurrent(Envelope envelope){
    try {
      if(envelope==null || !envelope.known || envelope.snapshot==null || envelope.source==null || !FaultCallEpoch.isCurrent(envelope.lease))return false;
      FaultIdentityJournal.Snapshot now=envelope.source.mwFaultSnapshot();
      return now!=null && now.known && now.generation==envelope.snapshot.generation;
    } catch(Throwable ignored){return false;}
  }
  public static Runnable wrap(final Envelope envelope,final Runnable original){
    return new Runnable(){public void run(){
      Envelope previous=null;boolean entered=false;
      try {previous=Registry.ACTIVE.get();if(envelope==null)Registry.ACTIVE.remove();else Registry.ACTIVE.set(envelope);entered=true;}
      catch(Throwable ignored){}
      try {original.run();}
      finally {
        try {if(entered&&previous!=null)Registry.ACTIVE.set(previous);else Registry.ACTIVE.remove();}catch(Throwable ignored){}
      }
    }};
  }
  private static void clearInspection(){try{Registry.INSPECTION.remove();}catch(Throwable ignored){}}
}
