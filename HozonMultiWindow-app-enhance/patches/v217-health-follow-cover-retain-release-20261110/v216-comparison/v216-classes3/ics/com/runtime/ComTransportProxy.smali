.class public abstract Lics/com/runtime/ComTransportProxy;
.super Ljava/lang/Object;
.source "ComTransportProxy.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract createFieldGetSession(I)Lics/com/runtime/ComTransportSession;
.end method

.method public abstract createFieldSetSession(I)Lics/com/runtime/ComTransportSession;
.end method

.method public abstract createMethodSession(I)Lics/com/runtime/ComTransportSession;
.end method

.method public abstract sendFieldGetRequest(I[BLics/com/runtime/ComTransportSession;)I
.end method

.method public abstract sendFieldSetRequest(I[BLics/com/runtime/ComTransportSession;)I
.end method

.method public abstract sendMethodRequest(I[BZLics/com/runtime/ComTransportSession;)I
.end method

.method public abstract setCallback(Lics/com/runtime/ComTransportProxyCallback;)V
.end method

.method public abstract start()I
.end method

.method public abstract stop()V
.end method

.method public abstract subscribeEvent(I)V
.end method

.method public abstract subscribeField(I)V
.end method

.method public abstract unsubscribeEvent(I)V
.end method

.method public abstract unsubscribeField(I)V
.end method
