package com.hozonauto.multiwindow.roadtest.fault;
import java.util.IdentityHashMap;
import java.util.WeakHashMap;
/** Observes overlapping original utility calls; does not serialize them.
 * This monitor is released before any OEM getter/callback/timer/vehicle call. */
public final class FaultCallEpoch {
  private static final class Registry {
    static final WeakHashMap<Object,Entry> ENTRIES=new WeakHashMap<Object,Entry>();
  }
  private static final class Active {final long generation;int depth=1;Active(long g){generation=g;}}
  private static final class Entry {
    long generation;boolean failed;
    final IdentityHashMap<Thread,Active> active=new IdentityHashMap<Thread,Active>();
  }
  public static final class Lease {
    final Entry entry;final Thread owner;final long generation;boolean left;
    Lease(Entry e,Thread t,long g){entry=e;owner=t;generation=g;}
  }
  private FaultCallEpoch(){}
  public static synchronized Lease enter(Object utility){
    try {
      if(utility==null)return null;
      Entry entry=Registry.ENTRIES.get(utility);
      if(entry==null){entry=new Entry();Registry.ENTRIES.put(utility,entry);}
      if(entry.failed)return null;
      Thread thread=Thread.currentThread();Active active=entry.active.get(thread);
      if(active==null){
        if(entry.generation==Long.MAX_VALUE){entry.failed=true;return null;}
        active=new Active(++entry.generation);entry.active.put(thread,active);
      }else active.depth++;
      return new Lease(entry,thread,active.generation);
    }catch(Throwable ignored){return null;}
  }
  public static synchronized void leave(Lease lease){
    try {
      if(lease==null || lease.left)return;
      lease.left=true;Active active=lease.entry.active.get(lease.owner);
      if(active==null || active.generation!=lease.generation){lease.entry.failed=true;return;}
      if(--active.depth==0)lease.entry.active.remove(lease.owner);
    }catch(Throwable ignored){if(lease!=null)lease.entry.failed=true;}
  }
  public static synchronized boolean isCurrent(Lease lease){
    try {
      if(lease==null || lease.entry.failed || lease.entry.generation!=lease.generation)return false;
      if(lease.entry.active.isEmpty())return true;
      if(lease.entry.active.size()!=1)return false;
      Active active=lease.entry.active.get(Thread.currentThread());
      return active!=null && active.generation==lease.generation;
    }catch(Throwable ignored){return false;}
  }
}
