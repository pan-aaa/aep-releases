package com.hozonauto.multiwindow.roadtest;
import java.util.concurrent.atomic.AtomicIntegerArray;
/** Passive request observations only. No Android, Binder, UI, property, or ADAS writes. */
public final class AdasUiDiagnostics {
    private static final AtomicIntegerArray attempts = new AtomicIntegerArray(7);
    private AdasUiDiagnostics() {}
    private static String text(String value) {
        if(value==null)return "<null>";
        return value.substring(0,Math.min(96,value.length())).replace('\n',' ').replace('\r',' ');
    }
    private static void log(int channel,String message) {
        try {
            int n=attempts.get(channel);
            if(n>=129 || !attempts.compareAndSet(channel,n,n+1))return;
            RoadTestLog.ssLog("adas_ui_observe",n==128 ? "budget_exhausted channel="+channel+" channel_limit=128 delivery=unknown visual=unknown" : message+" delivery=unknown visual=unknown");
        } catch(Throwable ignored) { /* A diagnostic sink must never alter host flow. */ }
    }
    public static void initGate(boolean config,boolean connected) {
        log(0,"event=init_gate config="+config+" dispatcher_connected="+connected);
    }
    public static void button(boolean enabled) {
        log(1,"event=button always_on="+enabled);
    }
    public static void connection(Object remote) {
        log(2,"event=client_reference_changed client_reference="+(remote!=null));
    }
    public static void clientStatus(Object remote,String type,String status) {
        log(3,"event=status_request type="+text(type)+" status="+text(status)+" client_reference="+(remote!=null));
    }
    public static void clientVisible(Object remote,String type,boolean visible) {
        log(4,"event=visibility_request type="+text(type)+" visible="+visible+" client_reference="+(remote!=null));
    }
    public static void clientSpeed(Object remote,String type,int speed) {
        log(5,"event=speed_request type="+text(type)+" speed="+speed+" client_reference="+(remote!=null));
    }
    public static void clientContainer(Object remote,boolean visible) {
        log(6,"event=container_request visible="+visible+" client_reference="+(remote!=null));
    }
}


