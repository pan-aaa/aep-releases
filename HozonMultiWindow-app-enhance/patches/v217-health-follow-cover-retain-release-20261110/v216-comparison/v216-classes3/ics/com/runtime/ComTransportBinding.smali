.class public abstract Lics/com/runtime/ComTransportBinding;
.super Ljava/lang/Object;
.source "ComTransportBinding.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract loadManifest(Ljava/lang/String;Lics/com/runtime/ComTransportManifest;)V
.end method

.method public abstract makeMonitor(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportMonitor;
.end method

.method public abstract makeProxy(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportProxy;
.end method

.method public abstract makeSkeleton(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportSkeleton;
.end method
