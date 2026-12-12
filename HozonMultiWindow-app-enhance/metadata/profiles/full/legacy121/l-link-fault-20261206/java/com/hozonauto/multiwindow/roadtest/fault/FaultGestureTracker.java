package com.hozonauto.multiwindow.roadtest.fault;
/** MAIN-owned provenance. Generic pageChanged/requestLayout never starts or
 * settles a gesture. The adapter supplies only real dispatch/interception and
 * terminal Fling callbacks; cancellation remains separate from completion. */
public final class FaultGestureTracker {
  private long generation;
  private long touch;
  private long pending;
  private boolean dragging;
  private boolean disabled;
  public long down(){
    invalidate();
    if(disabled)return 0;
    if(generation==Long.MAX_VALUE){disabled=true;return 0;}
    touch=++generation;return touch;
  }
  public void acceptedHorizontalDrag(long token){
    if(token!=0 && token==touch)dragging=true;
  }
  public long release(long token,boolean cancelled){
    if(token==0 || token!=touch)return 0;
    if(cancelled || !dragging){invalidate();return 0;}
    pending=touch;touch=0;dragging=false;return pending;
  }
  public boolean settled(long token,boolean terminal){
    if(!terminal || token==0 || token!=pending)return false;
    pending=0;return true;
  }
  public void programmaticOverride(){invalidate();}
  public void layoutRebuilt(){invalidate();}
  private void invalidate(){touch=0;pending=0;dragging=false;}
}
