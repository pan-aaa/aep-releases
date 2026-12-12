package com.hozonauto.multiwindow.roadtest.fault;
import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.os.Looper;
import android.view.MotionEvent;
import android.view.View;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;
/** Narrow MAIN-owned Android adapter. Infrastructure failure falls back to OEM;
 * the original Runnable, callback, dispatch and exception execute outside catch. */
public final class FaultActivityHooks {
 private static final class Registry {
  static final WeakHashMap<Activity,State> STATES=new WeakHashMap<Activity,State>();
  static final WeakHashMap<View,Layout> LAYOUTS=new WeakHashMap<View,Layout>();
  static final WeakHashMap<Object,Fling> FLINGS=new WeakHashMap<Object,Fling>();
 }
 private static final class State {
  final FaultPresentationSession presentation=new FaultPresentationSession();
  WeakReference<View> current=new WeakReference<View>(null);
  FaultDeliveryContext.Envelope envelope, preparedEnvelope;
 }
 private static final class Layout {
  final State state;final long generation;
  long touch,pending;int action=MotionEvent.ACTION_CANCEL;
  Layout(State s,long g){state=s;generation=g;}
 }
 private static final class Fling {
  final WeakReference<View> view;final long generation,ticket;
  Fling(View v,long g,long t){view=new WeakReference<View>(v);generation=g;ticket=t;}
 }
 private FaultActivityHooks(){}
 private static boolean main(){return Looper.myLooper()==Looper.getMainLooper();}
 private static Activity activity(View v){
  Context c=v.getContext();for(int i=0;i<8;i++){
   if(c instanceof Activity)return (Activity)c;
   if(!(c instanceof ContextWrapper))return null;
   Context next=((ContextWrapper)c).getBaseContext();if(next==c)return null;c=next;
  }return null;
 }
 private static State state(Activity a){
  State s=Registry.STATES.get(a);if(s==null){s=new State();Registry.STATES.put(a,s);}return s;
 }
 private static Layout bind(View v){
  Activity a=activity(v);if(a==null)return null;State s=state(a);
  Layout l=Registry.LAYOUTS.get(v);
  if(s.current.get()!=v||l==null||l.state!=s){
   l=new Layout(s,s.presentation.attachLayout());Registry.LAYOUTS.put(v,l);s.current=new WeakReference<View>(v);
  }return l;
 }
 private static Layout current(View v){
  Layout l=Registry.LAYOUTS.get(v);return l!=null&&l.state.current.get()==v?l:null;
 }
 public static void runOnUiThread(Activity a,Runnable original){
  Runnable dispatch=original;
  try{dispatch=FaultDeliveryContext.wrap(FaultDeliveryContext.capture(),original);}catch(Throwable ignored){}
  a.runOnUiThread(dispatch); // original business exception must propagate; no retry.
 }
 public static void noteActivity(Activity a,boolean show){
  try{
   if(!main()||a==null)return;State s=state(a);FaultDeliveryContext.Envelope e=FaultDeliveryContext.current();
   boolean known=FaultDeliveryContext.isCurrent(e)&&e.show==show;
   s.preparedEnvelope=null;s.envelope=e;
   s.presentation.update(e==null?null:e.source,known,e==null||e.snapshot==null?null:e.snapshot.active,e==null?null:e.admitted,show);
  }catch(Throwable ignored){try{State s=Registry.STATES.get(a);if(s!=null)s.envelope=null;}catch(Throwable nested){}}
 }
 public static int prepareForce(View v){
  try{
   if(!main()||!(v instanceof FaultLayoutSource))return -1;Layout l=bind(v);if(l==null)return -1;
   if(!FaultDeliveryContext.isCurrent(l.state.envelope))return -1;
   l.state.preparedEnvelope=l.state.envelope;
   return l.state.presentation.prepare(l.generation);
  }catch(Throwable ignored){return -1;}
 }
 /** Called on already-at-target path or after original setOverridePage returns.
  * Read back both the selected page and its semantic index; a normal return is not proof. */
 public static void commitPresented(Activity a,int ticket,int expectedPage){
  try{
   if(!main()||a==null||ticket<=0)return;State s=Registry.STATES.get(a);if(s==null)return;
   if(s.preparedEnvelope!=s.envelope||!FaultDeliveryContext.isCurrent(s.envelope))return;
   View v=s.current.get();if(!(v instanceof FaultLayoutSource))return;
   Layout l=current(v);if(l==null||l.state!=s)return;FaultLayoutSource source=(FaultLayoutSource)v;
   if(source.mwFaultPageIndex()!=expectedPage||source.mwFaultCurrentPage()!=expectedPage)return;
   s.presentation.commit(l.generation,ticket);
  }catch(Throwable ignored){}
 }
 public static void touch(View v,MotionEvent e){
  try{
   if(!main())return;Layout l=current(v);if(l==null)return;
   l.action=e.getActionMasked();
   if(l.action==MotionEvent.ACTION_DOWN){l.pending=0;l.touch=l.state.presentation.down(l.generation);}
  }catch(Throwable ignored){cancel(v);}
 }
 public static void accepted(View v){
  try{Layout l=current(v);if(main()&&l!=null)l.state.presentation.accepted(l.generation,l.touch);}catch(Throwable ignored){cancel(v);}
 }
 /** Called only on the original shouldIntercept UP/CANCEL branch before start. */
 public static void release(View v){
  try{Layout l=current(v);if(main()&&l!=null){l.pending=l.state.presentation.release(l.generation,l.touch,l.action!=MotionEvent.ACTION_UP);l.touch=0;}}
  catch(Throwable ignored){cancel(v);}
 }
 public static void flingStarted(Object runnable,View v){
  try{Layout l=current(v);if(main()&&l!=null){Registry.FLINGS.put(runnable,new Fling(v,l.generation,l.pending));l.pending=0;}}
  catch(Throwable ignored){cancel(v);}
 }
 public static void flingTerminal(Object runnable){
  try{
   if(!main())return;Fling f=Registry.FLINGS.remove(runnable);if(f==null)return;View v=f.view.get();
   if(!(v instanceof FaultLayoutSource))return;Layout l=current(v);if(l==null||l.generation!=f.generation)return;
   FaultLayoutSource source=(FaultLayoutSource)v;
   l.state.presentation.settled(l.generation,f.ticket,true,source.mwFaultCurrentPage()==source.mwFaultPageIndex());
  }catch(Throwable ignored){}
 }
 public static void cancel(View v){
  try{Layout l=current(v);if(main()&&l!=null){l.touch=0;l.pending=0;l.state.presentation.programmatic(l.generation);}}
  catch(Throwable ignored){}
 }
 /** Call before the original changeToBig/Small mutation; keeps semantic choice. */
 public static void rebuilding(View v){
  try{Layout l=current(v);if(main()&&l!=null){l.touch=0;l.pending=0;l.state.presentation.rebuilding(l.generation);}}
  catch(Throwable ignored){}
 }
 public static void layoutReady(View v){
  try{
   if(!main()||!(v instanceof FaultLayoutSource))return;Layout l=current(v);if(l==null)return;
   // Consume once even when context is stale; no later restoration from old callback.
   FaultPagePolicy.Action a=l.state.presentation.layoutReady(l.generation);
   if(a!=FaultPagePolicy.Action.RESTORE_FAULT||!FaultDeliveryContext.isCurrent(l.state.envelope))return;
   FaultLayoutSource source=(FaultLayoutSource)v;int page=source.mwFaultPageIndex();
   if(source.mwFaultCurrentPage()!=page)source.mwFaultRestorePage(page);
  }catch(Throwable ignored){}
 }
 public static void detached(View v){
  try{Layout l=Registry.LAYOUTS.remove(v);if(main()&&l!=null){l.state.presentation.detached(l.generation);if(l.state.current.get()==v)l.state.current.clear();}}
  catch(Throwable ignored){}
 }
 public static void destroyed(Activity a){try{if(main())Registry.STATES.remove(a);}catch(Throwable ignored){}}
}
