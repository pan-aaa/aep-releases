package com.hozonauto.multiwindow.roadtest.fault;
import java.util.Set;
/** MAIN-owned presentation state. Layout generation is independent of raw warning onset. */
public final class FaultPresentationSession {
 private FaultPagePolicy policy=new FaultPagePolicy();
 private FaultGestureTracker gestures=new FaultGestureTracker();
 private Object source;
 private long layout;
 private boolean live, restore;
 private int serial, prepared;
 private long preparedLayout;
 private boolean exhausted;
 private FaultPagePolicy.Action latest=FaultPagePolicy.Action.OEM;
 public FaultPagePolicy.Action update(Object owner,boolean known,Set<String> raw,Set<String> admitted,boolean show){
  prepared=0;preparedLayout=0;
  if(known && owner!=null && owner!=source){source=owner;policy=new FaultPagePolicy();gestures.programmaticOverride();restore=false;}
  latest=policy.observe(known&&owner!=null,raw,admitted,show);return latest;
 }
 public FaultPagePolicy.Action latest(){return latest;}
 /** 0=KEEP, -1=OEM force without committing known identity, positive=one prepare ticket. */
 public int prepare(long owner){
  prepared=0;preparedLayout=0;
  if(!current(owner))return -1;
  if(latest==FaultPagePolicy.Action.KEEP)return 0;
  if(latest!=FaultPagePolicy.Action.FORCE_FAULT||exhausted)return -1;
  if(serial==Integer.MAX_VALUE){exhausted=true;latest=FaultPagePolicy.Action.OEM;return -1;}
  prepared=++serial;preparedLayout=owner;return prepared;
 }
 public boolean commit(long owner,int ticket){
  if(ticket<=0||ticket!=prepared||owner!=preparedLayout||!current(owner)
      ||latest!=FaultPagePolicy.Action.FORCE_FAULT)return false;
  prepared=0;preparedLayout=0;return policy.commitPresentation();
 }
 public long attachLayout(){
  if(layout==Long.MAX_VALUE){live=false;latest=FaultPagePolicy.Action.OEM;return 0;}
  prepared=0;preparedLayout=0;layout++;live=true;restore=false;gestures.layoutRebuilt();return layout;
 }
 private boolean current(long owner){return live&&owner!=0&&owner==layout;}
 public long down(long owner){return current(owner)?gestures.down():0;}
 public void accepted(long owner,long token){if(current(owner))gestures.acceptedHorizontalDrag(token);}
 public long release(long owner,long token,boolean cancel){return current(owner)?gestures.release(token,cancel):0;}
 public boolean settled(long owner,long token,boolean terminal,boolean faultPage){
  if(!current(owner)||!gestures.settled(token,terminal))return false;
  prepared=0;preparedLayout=0;policy.manualSettled(faultPage);return true;
 }
 public void programmatic(long owner){if(current(owner))gestures.programmaticOverride();}
 public void rebuilding(long owner){if(current(owner)){prepared=0;preparedLayout=0;gestures.layoutRebuilt();restore=true;}}
 public FaultPagePolicy.Action layoutReady(long owner){
  if(!current(owner)||!restore)return FaultPagePolicy.Action.KEEP;
  restore=false;return policy.layoutRebuilt();
 }
 public void detached(long owner){if(current(owner)){prepared=0;preparedLayout=0;live=false;gestures.layoutRebuilt();restore=false;}}
}
