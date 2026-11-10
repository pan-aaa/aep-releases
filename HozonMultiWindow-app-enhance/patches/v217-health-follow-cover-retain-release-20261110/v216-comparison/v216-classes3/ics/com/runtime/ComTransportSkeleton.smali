.class public abstract Lics/com/runtime/ComTransportSkeleton;
.super Ljava/lang/Object;
.source "ComTransportSkeleton.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract createEventNotifySession(I)Lics/com/runtime/ComTransportSession;
.end method

.method public abstract createFieldNotifySession(I)Lics/com/runtime/ComTransportSession;
.end method

.method public abstract createResponseSession(ILics/com/runtime/ComTransportSession;)Lics/com/runtime/ComTransportSession;
.end method

.method public abstract sendEventNotify(I[BLics/com/runtime/ComTransportSession;)I
.end method

.method public abstract sendFieldGetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I
.end method

.method public abstract sendFieldNotify(I[BLics/com/runtime/ComTransportSession;)I
.end method

.method public abstract sendFieldSetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I
.end method

.method public abstract sendMethodResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I
.end method

.method public abstract setCallback(Lics/com/runtime/ComTransportSkeletonCallback;)V
.end method

.method public abstract start()I
.end method

.method public abstract stop()V
.end method
