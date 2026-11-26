package com.hozonauto.multiwindow.collection;

import android.car.Car;
import android.car.hardware.CarPropertyConfig;
import android.car.hardware.CarPropertyValue;
import android.car.hardware.property.CarPropertyManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.ServiceConnection;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.SystemClock;
import java.util.ArrayDeque;
import org.json.JSONArray;
import org.json.JSONObject;

/** Read-only diagnostic client. OEM Car, manager, callback and lifecycle are never borrowed. */
public final class SteeringProbe {
    public static final int TURN=0x2140087d, HAZARD=0x21400590, ANGLE=0x2160087b;
    private static final int[] IDS={TURN,HAZARD,ANGLE};
    private static final int MAX_Q=64, MAX_EVENTS=16, MAX_BYTES=16384;
    private static final long PERIOD_MS=30000;
    private static final long MIN_EMIT_MS=1000;
    private static final Object LOCK=new Object();
    private static final ArrayDeque<Event> Q=new ArrayDeque<Event>();
    private static final Property[] PROPS={new Property(TURN),new Property(HAZARD),new Property(ANGLE)};
    private static HandlerThread thread;
    private static Handler handler;
    private static Context app;
    private static Runnable wake;
    private static Attempt active;
    private static boolean enabled, connected, wakeQueued, retryQueued;
    private static long generation, control, epoch, sequence, attemptSequence;
    private static long received, dropped, discarded, staleCallbacks, rejectedEvents;
    private static long attempted, written, writeFailures, lifecycleFailures, cleanupFailures, callbackErrors;
    private static long healthVersion, healthAcknowledged, writeRetryAt, nextEmissionAt;
    private static String state="disabled", lastError="none";

    private static final class Property {
        final int id;
        String config="not_checked", registration="not_attempted", error="none", type="unknown";
        String lastFailure="none";
        int access=-1, mode=-1, areaCount=-1;
        long attempts, events, errors, registrationFailures, configRejections;
        Property(int value){id=value;}
        void reset(){config="not_checked";registration="not_attempted";error="none";type="unknown";access=-1;mode=-1;areaCount=-1;}
    }

    /** Each object owns exactly one Car and exactly one callback. Never reused after retirement. */
    private static final class Attempt implements ServiceConnection, CarPropertyManager.CarPropertyEventCallback {
        final long revision, gen, number;
        final boolean[] touched=new boolean[3], registered=new boolean[3];
        Car car;
        CarPropertyManager manager;
        IBinder binder;
        boolean retired, readyReceived, lifeQueued, configured;
        final Runnable life=new Runnable(){public void run(){handleLife(Attempt.this);}};
        final Runnable timeout=new Runnable(){public void run(){lose(Attempt.this,"connect_timeout");}};
        Attempt(long rev,long g,long n){revision=rev;gen=g;number=n;}
        public void onServiceConnected(ComponentName name,IBinder remote){
            if(remote==null){lose(this,"service_binder_changed_or_null");return;}
            boolean post=false, changed=false;
            synchronized(LOCK){
                if(!liveLocked(this)){staleCallbacks++;return;}
                if(readyReceived){changed=binder!=remote;}
                else {readyReceived=true;binder=remote;if(!lifeQueued){lifeQueued=true;post=true;}}
            }
            if(changed){lose(this,"service_binder_changed_or_null");return;}
            if(post)postLife(this);
        }
        public void onServiceDisconnected(ComponentName name){lose(this,"service_disconnected");}
        public void onChangeEvent(CarPropertyValue value){accept(this,value);}
        public void onErrorEvent(int id,int area){propertyError(this,id,area,-1);}
        public void onErrorEvent(int id,int area,int code){propertyError(this,id,area,code);}
    }

    private static final class Event {
        final int id,area,status;
        final Object raw;
        final String type;
        final long source,elapsed,wall,seq,connection;
        Event(CarPropertyValue value,long s,long e){
            id=value.getPropertyId();area=value.getAreaId();status=value.getStatus();
            Object v=value.getValue();type=v==null?"null":bounded(v.getClass().getName());
            raw=v instanceof Integer||v instanceof Float?v:null;
            source=value.getTimestamp();elapsed=SystemClock.elapsedRealtime();wall=System.currentTimeMillis();seq=s;connection=e;
        }
    }

    private static int index(int id){for(int i=0;i<IDS.length;i++)if(IDS[i]==id)return i;return -1;}
    private static String bounded(String text){return text==null?"null":text.substring(0,Math.min(128,text.length()));}
    private static String failure(Throwable x){return bounded(x.getClass().getName());}
    private static boolean liveLocked(Attempt a){return enabled&&active==a&&!a.retired&&a.revision==control&&a.gen==generation;}

    public static void setWake(Runnable r){synchronized(LOCK){wake=r;}}
    public static long pending(long gen){synchronized(LOCK){return enabled&&gen==generation?Q.size()+(healthVersion>healthAcknowledged?1:0):0;}}

    /** Repeated collection(true,same generation) does not reconnect or re-register. */
    public static void collection(Context context,boolean on,long gen){
        Context application=null;
        try{if(context!=null)application=context.getApplicationContext();}catch(Throwable x){synchronized(LOCK){lastError=failure(x);lifecycleFailures++;}}
        boolean post=false;
        synchronized(LOCK){
            if(application!=null)app=application;
            boolean changed=enabled!=on||generation!=gen;
            if(changed){enabled=on;generation=gen;control++;discarded+=Q.size();Q.clear();connected=false;healthVersion++;writeRetryAt=0;nextEmissionAt=0;state=on?"starting":"disabled";if(handler!=null)handler.removeCallbacks(WAKE);wakeQueued=false;}
            if(on){
                try{ensureThreadLocked();post=changed||(active==null&&!retryQueued);}
                catch(Throwable x){state="owner_start_failed";lastError=failure(x);lifecycleFailures++;}
            } else post=handler!=null&&changed;
        }
        if(post){handler.removeCallbacks(RECONCILE);handler.post(RECONCILE);}
        requestWake();
    }

    private static void ensureThreadLocked(){
        if(thread!=null&&thread.isAlive())return;
        thread=new HandlerThread("SteeringPropertyProbe");thread.start();handler=new Handler(thread.getLooper());
        handler.postDelayed(TICK,PERIOD_MS);
    }
    private static final Runnable RECONCILE=new Runnable(){public void run(){reconcile();}};
    private static final Runnable RETRY=new Runnable(){public void run(){synchronized(LOCK){retryQueued=false;}reconcile();}};
    private static final Runnable TICK=new Runnable(){public void run(){
        Attempt a;
        synchronized(LOCK){if(enabled)healthVersion++;a=active;}
        if(a!=null){boolean configure;synchronized(LOCK){configure=liveLocked(a)&&a.configured&&connected;}if(configure)configure(a);}
        else {boolean start;synchronized(LOCK){start=enabled&&!retryQueued;}if(start)reconcile();}
        requestWake();handler.postDelayed(this,PERIOD_MS);
    }};
    private static final Runnable WAKE=new Runnable(){public void run(){
        Runnable r;
        synchronized(LOCK){
            long delay=Math.max(writeRetryAt,nextEmissionAt)-SystemClock.elapsedRealtime();
            if(enabled&&delay>0){if(!handler.postDelayed(this,delay))wakeQueued=false;return;}
            wakeQueued=false;r=enabled?wake:null;
        }
        if(r!=null)try{r.run();}catch(Throwable ignored){}
    }};
    /** Collector lock is acquired only after LOCK is released. At most one queued wake. */
    private static void requestWake(){
        Runnable direct=null;
        synchronized(LOCK){
            if(!enabled)return;
            if(handler==null)direct=wake;
            else {
                if(wakeQueued)return;
                long delay=Math.max(0,Math.max(writeRetryAt,nextEmissionAt)-SystemClock.elapsedRealtime());
                wakeQueued=handler.postDelayed(WAKE,delay);
            }
        }
        if(direct!=null)try{direct.run();}catch(Throwable ignored){}
    }

    /** Owner looper only. No SDK or Binder call is made while LOCK is held. */
    private static void reconcile(){
        Attempt previous;Context context;long rev,gen;
        synchronized(LOCK){
            if(active!=null&&liveLocked(active))return;
            previous=active;active=null;context=app;rev=control;gen=generation;
        }
        dispose(previous);
        synchronized(LOCK){
            if(!enabled||rev!=control||gen!=generation)return;
            if(context==null){state="context_missing";scheduleRetryLocked();return;}
        }
        final Attempt a;
        synchronized(LOCK){
            if(!enabled||rev!=control||gen!=generation)return;
            a=new Attempt(rev,gen,++attemptSequence);active=a;epoch++;connected=false;
            discarded+=Q.size();Q.clear();state="connecting";for(Property p:PROPS)p.reset();
        }
        try{
            a.car=Car.createCar(context,a,handler);
            boolean live;synchronized(LOCK){live=liveLocked(a);}
            if(!live){dispose(a);return;}
            if(a.car==null)throw new IllegalStateException("createCar_null");
            a.car.connect();
            handler.postDelayed(a.timeout,PERIOD_MS);
        }catch(Throwable x){synchronized(LOCK){lastError=failure(x);lifecycleFailures++;}lose(a,"connect_failed");}
        requestWake();
    }
    private static void postLife(Attempt a){if(!handler.post(a.life))synchronized(LOCK){lastError="owner_post_failed";lifecycleFailures++;}}
    private static void lose(Attempt a,String reason){
        boolean post=false;
        synchronized(LOCK){
            if(active!=a||a.revision!=control||a.gen!=generation||a.retired){staleCallbacks++;return;}
            a.retired=true;connected=false;epoch++;state=reason;discarded+=Q.size();Q.clear();
            if(!a.lifeQueued){a.lifeQueued=true;post=true;}
        }
        if(post)postLife(a);
        requestWake();
    }
    private static void handleLife(Attempt a){
        boolean usable;
        synchronized(LOCK){a.lifeQueued=false;usable=liveLocked(a)&&a.readyReceived;}
        if(!usable){
            boolean retry;
            synchronized(LOCK){retry=active==a&&enabled&&a.revision==control&&a.gen==generation;if(active==a)active=null;}
            dispose(a);
            synchronized(LOCK){if(retry&&enabled&&a.revision==control&&a.gen==generation)scheduleRetryLocked();}
            requestWake();return;
        }
        handler.removeCallbacks(a.timeout);
        if(a.configured)return;
        try{
            a.manager=(CarPropertyManager)a.car.getCarManager(Car.PROPERTY_SERVICE);
            if(a.manager==null)throw new IllegalStateException("manager_null");
            synchronized(LOCK){if(liveLocked(a)){connected=true;state="configuring";}}
            a.configured=true;configure(a);
        }catch(Throwable x){synchronized(LOCK){lastError=failure(x);lifecycleFailures++;}lose(a,"manager_failed");}
        requestWake();
    }
    /** One retry at most, 30s; disconnect never changes desired enabled intent. */
    private static void scheduleRetryLocked(){
        if(!enabled||retryQueued)return;
        retryQueued=true;handler.postDelayed(RETRY,PERIOD_MS);
    }
    private static void configure(Attempt a){
        for(int i=0;i<IDS.length;i++){
            synchronized(LOCK){if(!liveLocked(a)||!connected)return;if(a.registered[i])continue;}
            CarPropertyConfig<?> config;boolean valid;int access=-1,mode=-1,areas=-1;String type="unknown";
            try{
                config=a.manager.getCarPropertyConfig(IDS[i]);valid=validConfig(config,IDS[i]);
                if(config!=null){access=config.getAccess();mode=config.getChangeMode();areas=config.getAreaCount();Class<?> cls=config.getPropertyType();type=bounded(cls==null?"null":cls.getName());}
            }
            catch(Throwable x){synchronized(LOCK){PROPS[i].config="exception";PROPS[i].error=failure(x);PROPS[i].lastFailure=failure(x);lastError=failure(x);lifecycleFailures++;}continue;}
            synchronized(LOCK){
                Property p=PROPS[i];p.config=valid?"accepted":"rejected";
                p.access=access;p.mode=mode;p.areaCount=areas;p.type=type;
                if(!liveLocked(a))return;
                if(!valid){p.configRejections++;p.lastFailure="config_rejected";continue;}
                a.touched[i]=true;p.attempts++;attempted++;p.registration="attempting";
            }
            boolean ok=false;String error="none";
            try{ok=a.manager.registerCallback(a,IDS[i],0f);}catch(Throwable x){error=failure(x);}
            synchronized(LOCK){a.registered[i]=ok;PROPS[i].registration=ok?"registered":error.equals("none")?"returned_false":"exception";PROPS[i].error=error;if(!ok){PROPS[i].registrationFailures++;PROPS[i].lastFailure=error.equals("none")?"returned_false":error;lastError=PROPS[i].lastFailure;}}
            if(!ok){
                boolean cleaned=unregister(a,i);
                if(!cleaned){lose(a,"registration_cleanup_failed");return;}
            }
        }
        synchronized(LOCK){
            if(liveLocked(a)){
                int count=0;for(boolean ok:a.registered)if(ok)count++;
                state=count==3?"subscribed":count>0?"partially_subscribed":"subscription_unavailable";
            }
        }
        requestWake();
    }
    private static boolean validConfig(CarPropertyConfig<?> c,int id){
        if(c==null||c.getPropertyId()!=id||(c.getAccess()&1)==0||c.getChangeMode()!=1||!c.isGlobalProperty())return false;
        Class<?> type=c.getPropertyType();if(id==ANGLE?type!=Float.class:type!=Integer.class)return false;
        int[] areas=c.getAreaIds();return c.getAreaCount()==1&&areas!=null&&areas.length==1&&areas[0]==0;
    }
    private static boolean unregister(Attempt a,int i){
        try{a.manager.unregisterCallback(a,IDS[i]);a.touched[i]=false;a.registered[i]=false;return true;}
        catch(Throwable x){synchronized(LOCK){cleanupFailures++;lastError=failure(x);PROPS[i].error=failure(x);PROPS[i].lastFailure=failure(x);}return false;}
    }
    private static void dispose(Attempt a){
        if(a==null)return;
        synchronized(LOCK){a.retired=true;}
        handler.removeCallbacks(a.timeout);handler.removeCallbacks(a.life);
        if(a.manager!=null)for(int i=0;i<IDS.length;i++)if(a.touched[i])unregister(a,i);
        if(a.car!=null)try{a.car.disconnect();}catch(Throwable x){synchronized(LOCK){cleanupFailures++;lastError=failure(x);}}
        a.manager=null;a.car=null;
    }
    private static void accept(Attempt a,CarPropertyValue value){
        try{
            synchronized(LOCK){
                if(!liveLocked(a)||!connected){staleCallbacks++;return;}
                int i=value==null?-1:index(value.getPropertyId());
                if(i<0||!a.registered[i]){rejectedEvents++;return;}
                Event e=new Event(value,++sequence,epoch);
                if(Q.size()>=MAX_Q){Q.removeFirst();dropped++;}
                Q.addLast(e);received++;PROPS[i].events++;
            }
        }catch(Throwable x){synchronized(LOCK){rejectedEvents++;lastError=failure(x);}}
        requestWake();
    }
    private static void propertyError(Attempt a,int id,int area,int code){
        synchronized(LOCK){
            if(!liveLocked(a)){staleCallbacks++;return;}
            callbackErrors++;int i=index(id);if(i>=0){PROPS[i].errors++;PROPS[i].error="callback_error_area_"+area+"_code_"+code;PROPS[i].lastFailure=PROPS[i].error;}
        }
        requestWake();
    }

    public static final class Emission {
        public final String text;
        final long gen,ep,revision,health;
        final long[] seqs;
        Emission(String value,long g,long e,long c,long h,long[] s){text=value;gen=g;ep=e;revision=c;health=h;seqs=s;}
    }
    /** Existing writer only. Empty-event health is real diagnostic state, never a vehicle sample. */
    public static Emission record(String session,long gen,long sample,long callbackMs){
        synchronized(LOCK){
            long now=SystemClock.elapsedRealtime();
            if(!enabled||gen!=generation||now<Math.max(writeRetryAt,nextEmissionAt)||(Q.isEmpty()&&healthVersion<=healthAcknowledged))return null;
            try{
                JSONArray events=new JSONArray();int count=Math.min(MAX_EVENTS,Q.size());long[] seqs=new long[count];int n=0;
                for(Event e:Q){if(n>=count)break;events.put(eventJson(e,now));seqs[n++]=e.seq;}
                JSONArray properties=new JSONArray();
                for(Property p:PROPS)properties.put(new JSONObject().put("property_id",p.id).put("config",p.config).put("access",p.access).put("change_mode",p.mode).put("area_count",p.areaCount).put("property_type",p.type).put("registration",p.registration).put("registration_attempts",p.attempts).put("registration_failures",p.registrationFailures).put("config_rejections",p.configRejections).put("events_received",p.events).put("callback_errors",p.errors).put("last_error",p.error).put("last_failure",p.lastFailure));
                JSONObject out=new JSONObject();
                out.put("schema_version",2).put("kind","vehicle_properties_diag").put("contract_version",2).put("session",session).put("generation",gen).put("connection_epoch",epoch).put("probe_token",control).put("attempt",active==null?0:active.number).put("source_epoch","unknown").put("state",state).put("desired_enabled",enabled).put("connected",connected).put("last_error",lastError).put("snapshot_elapsed_ms",now).put("elapsed_ms",now).put("sample_seq",sample).put("sr_callback_ms",callbackMs).put("sr_associated",sample!=0).put("health_period_ms",PERIOD_MS).put("min_emission_interval_ms",MIN_EMIT_MS).put("queue_capacity",MAX_Q).put("queue_depth",Q.size()).put("received",received).put("queue_dropped",dropped).put("discarded_old_run",discarded).put("stale_callbacks",staleCallbacks).put("rejected_events",rejectedEvents).put("diagnostic_write_failures",writeFailures).put("records_written",written).put("register_attempted",attempted).put("lifecycle_failures",lifecycleFailures).put("cleanup_failures",cleanupFailures).put("callback_errors",callbackErrors).put("permission_check","registration_enforced_not_prequeried").put("acquisition","registerCallback_on_change").put("properties",properties).put("events",events);
                String text=out.toString()+"\n";
                // NavLogStore also accepts SR records at 16KiB. Do not enlarge that shared contract.
                while(text.getBytes("UTF-8").length>MAX_BYTES&&count>0){
                    count--;events=new JSONArray();seqs=new long[count];n=0;
                    for(Event e:Q){if(n>=count)break;events.put(eventJson(e,now));seqs[n++]=e.seq;}
                    out.put("events",events);text=out.toString()+"\n";
                }
                if(text.getBytes("UTF-8").length>MAX_BYTES)throw new IllegalStateException("record_budget");
                if(count==0&&!Q.isEmpty())throw new IllegalStateException("event_budget");
                nextEmissionAt=now+MIN_EMIT_MS;
                return new Emission(text,gen,epoch,control,healthVersion,seqs);
            }catch(Throwable x){writeFailures++;lastError=failure(x);writeRetryAt=now+PERIOD_MS;return null;}
        }
    }
    private static JSONObject eventJson(Event e,long now)throws Exception{
        boolean finite=!(e.raw instanceof Float)||(!Float.isNaN((Float)e.raw)&&!Float.isInfinite((Float)e.raw));
        boolean type=e.id==ANGLE?e.raw instanceof Float:e.raw instanceof Integer;
        boolean usable=e.status==0&&e.area==0&&type&&finite;
        String semantic="unknown";
        if(usable){if(e.id==TURN){int v=(Integer)e.raw;semantic=v==0?"off":v==1?"left":v==2?"right":"unknown";}else if(e.id==HAZARD)semantic=((Integer)e.raw)==1?"on":"off";else {float v=(Float)e.raw;semantic=v>0?"left":v<0?"right":"center";}}
        return new JSONObject().put("event_seq",e.seq).put("connection_epoch",e.connection).put("property_id",e.id).put("area",e.area).put("status",e.status).put("raw_type",e.type).put("raw_value",e.raw==null||!finite?JSONObject.NULL:e.raw).put("raw_value_encoding",e.raw==null?"unsupported_object_omitted":!finite?"nonfinite_float_bits":"full_scalar").put("float_bits",e.raw instanceof Float?Float.floatToRawIntBits((Float)e.raw):JSONObject.NULL).put("source_timestamp_raw",e.source).put("received_elapsed_ms",e.elapsed).put("received_wall_ms",e.wall).put("age_ms",now-e.elapsed).put("acquisition","registerCallback_on_change").put("usable",usable).put("semantic",semantic).put("unit","unknown");
    }
    public static boolean currentEmission(Emission e){synchronized(LOCK){return e!=null&&enabled&&e.gen==generation&&e.ep==epoch&&e.revision==control;}}
    public static void written(Emission e,boolean attemptedWrite,boolean ok){
        boolean more=false;
        synchronized(LOCK){
            if(e==null||!attemptedWrite)return;
            if(!currentEmission(e))return;
            if(!ok){writeFailures++;writeRetryAt=SystemClock.elapsedRealtime()+PERIOD_MS;more=true;}
            else {
                for(long seq:e.seqs)while(!Q.isEmpty()&&Q.peekFirst().seq<=seq)Q.removeFirst();
                healthAcknowledged=Math.max(healthAcknowledged,e.health);written++;writeRetryAt=0;more=!Q.isEmpty();
            }
        }
        if(more)requestWake();
    }
    private SteeringProbe(){}
}
