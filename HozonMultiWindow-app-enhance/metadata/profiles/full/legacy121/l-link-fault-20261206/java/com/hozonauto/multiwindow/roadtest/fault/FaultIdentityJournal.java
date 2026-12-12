package com.hozonauto.multiwindow.roadtest.fault;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
/** Raw source history, not admission, timers, severity, or vehicle control.
 * CarStatusInfo calls this while holding its existing source lock after every
 * warning setter, including clears which never reach a presentation callback. */
public final class FaultIdentityJournal {
  private static final String[] BOOLEAN_NAMES={
    "door:lf","door:rf","door:lb","door:rb","cover:front","cover:back",
    "wheel:lf:pressure-abnormal","wheel:lf:temperature-abnormal","wheel:lf:low-battery","wheel:lf:leak",
    "wheel:lf:pressure-invalid","wheel:lf:temperature-invalid","wheel:lf:sensor","wheel:lf:not-learn",
    "wheel:rf:pressure-abnormal","wheel:rf:temperature-abnormal","wheel:rf:low-battery","wheel:rf:leak",
    "wheel:rf:pressure-invalid","wheel:rf:temperature-invalid","wheel:rf:sensor","wheel:rf:not-learn",
    "wheel:lb:pressure-abnormal","wheel:lb:temperature-abnormal","wheel:lb:low-battery","wheel:lb:leak",
    "wheel:lb:pressure-invalid","wheel:lb:temperature-invalid","wheel:lb:sensor","wheel:lb:not-learn",
    "wheel:rb:pressure-abnormal","wheel:rb:temperature-abnormal","wheel:rb:low-battery","wheel:rb:leak",
    "wheel:rb:pressure-invalid","wheel:rb:temperature-invalid","wheel:rb:sensor","wheel:rb:not-learn"
  };
  private static final String[] SEAT_NAMES={"belt:front-left","belt:front-right","belt:rear-left","belt:rear-middle","belt:rear-right"};
  public static final class Snapshot {
    public final boolean known;
    public final long generation;
    public final Set<String> active;
    private Snapshot(boolean known,long generation,Set<String> active){
      this.known=known;this.generation=generation;
      this.active=Collections.unmodifiableSet(new HashSet<String>(active));
    }
  }
  private final boolean[] active=new boolean[43];
  private final long[] onsets=new long[43];
  private long generation;
  private boolean failed;
  private Snapshot last;
  public synchronized Snapshot capture(boolean[] flags,int[] seats){
    if(failed || flags==null || flags.length!=38 || seats==null || seats.length!=5)
      return new Snapshot(false,generation,Collections.<String>emptySet());
    boolean[] now=new boolean[43];
    System.arraycopy(flags,0,now,0,38);
    for(int i=0;i<5;i++)now[38+i]=seats[i]==1 || seats[i]==2;
    boolean changed=last==null;
    for(int i=0;i<43;i++)changed|=now[i]!=active[i];
    if(!changed)return last;
    if(generation==Long.MAX_VALUE){failed=true;return new Snapshot(false,generation,Collections.<String>emptySet());}
    Set<String> identities=new HashSet<String>();
    for(int i=0;i<43;i++){
      if(now[i]&&!active[i]){
        if(onsets[i]==Long.MAX_VALUE){failed=true;return new Snapshot(false,generation,Collections.<String>emptySet());}
        onsets[i]++;
      }
      if(now[i])identities.add((i<38?BOOLEAN_NAMES[i]:SEAT_NAMES[i-38])+"@"+onsets[i]);
    }
    System.arraycopy(now,0,active,0,43);
    generation++;
    last=new Snapshot(true,generation,identities);
    return last;
  }
}
