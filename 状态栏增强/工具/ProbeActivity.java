package com.srdiag.statusbarprobe;
import android.app.Activity;import android.content.*;import android.os.*;import android.util.Log;
/** Isolated, disposable display visibility test; display-only acc_off status; no vehicle controls. */
public final class ProbeActivity extends Activity {
 private IBinder remote;private boolean bound,changed;private final Handler handler=new Handler(Looper.getMainLooper());
 private static final String TAG="SRBindProbe",DESCRIPTOR="com.hozonauto.systemuilib.ISystemUIAidlInterface";
 private void send(int code,String type,boolean visible)throws Exception{
  Parcel data=Parcel.obtain(),reply=Parcel.obtain();try{
   data.writeInterfaceToken(DESCRIPTOR);if(type!=null)data.writeString(type);data.writeInt(visible?1:0);
   if(!remote.transact(code,data,reply,0))throw new Exception("unsupported transaction "+code);reply.readException();
   Log.i(TAG,"ACK code="+code+" type="+type+" visible="+visible);
  }finally{reply.recycle();data.recycle();}
 }
 private void displayOffArtwork()throws Exception{
  Parcel data=Parcel.obtain(),reply=Parcel.obtain();try{
   data.writeInterfaceToken(DESCRIPTOR);data.writeString("type_acc");data.writeString("acc_off");
   if(!remote.transact(3,data,reply,0))throw new Exception("unsupported status transaction");reply.readException();
   Log.i(TAG,"ACK code=3 type=type_acc displayStatus=acc_off; rendering probe only, not live ADAS");
  }finally{reply.recycle();data.recycle();}
 }
 private void restore(){
  try{if(changed&&remote!=null){send(5,"type_acc",false);send(6,null,false);Log.i(TAG,"RESTORED hidden baseline");changed=false;}}
  catch(Throwable e){Log.e(TAG,"RESTORE_ERROR",e);}
  try{if(bound){unbindService(connection);bound=false;}}catch(Throwable e){Log.e(TAG,"UNBIND_ERROR",e);}
 }
 private final ServiceConnection connection=new ServiceConnection(){
  public void onServiceConnected(ComponentName name,IBinder binder){
   remote=binder;try{
    String descriptor=binder.getInterfaceDescriptor();Log.i(TAG,"CONNECTED "+name+" descriptor="+descriptor);
    if(!DESCRIPTOR.equals(descriptor))throw new Exception("descriptor mismatch");
    changed=true;displayOffArtwork();send(5,"type_acc",true);send(6,null,true);
    Log.i(TAG,"DISPLAY_WINDOW 30 sec; display-only acc_off, no speed/property/control writes");
    handler.postDelayed(()->{restore();finish();},30000);
   }catch(Throwable e){Log.e(TAG,"PROBE_ERROR",e);restore();finish();}
  }
  public void onServiceDisconnected(ComponentName name){Log.i(TAG,"DISCONNECTED "+name);}
 };
 public void onCreate(Bundle saved){super.onCreate(saved);
  try{bound=bindService(new Intent("hozon.intent.bind.SYSTEMUILIBSERVICE").setPackage("com.hozonauto.systemui"),connection,BIND_AUTO_CREATE);
   Log.i(TAG,"BIND_RESULT "+bound);if(!bound)finish();
   handler.postDelayed(()->{if(remote==null){Log.e(TAG,"CONNECT_TIMEOUT");restore();finish();}},10000);
  }catch(Throwable e){Log.e(TAG,"BIND_ERROR",e);finish();}
 }
 public void onDestroy(){restore();super.onDestroy();}
}
