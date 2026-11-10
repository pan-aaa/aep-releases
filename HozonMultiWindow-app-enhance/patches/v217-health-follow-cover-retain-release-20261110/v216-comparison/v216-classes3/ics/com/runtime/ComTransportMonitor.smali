.class public abstract Lics/com/runtime/ComTransportMonitor;
.super Ljava/lang/Object;
.source "ComTransportMonitor.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract query()[Lics/com/runtime/InstanceHandle;
.end method

.method public abstract start(Lics/com/runtime/FindHandleCallback;)I
.end method

.method public abstract stop()V
.end method
