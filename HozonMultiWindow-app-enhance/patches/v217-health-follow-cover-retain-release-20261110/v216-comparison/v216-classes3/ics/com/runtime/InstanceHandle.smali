.class public Lics/com/runtime/InstanceHandle;
.super Ljava/lang/Object;
.source "InstanceHandle.java"


# instance fields
.field public instanceId:Ljava/lang/String;

.field public serviceInfo:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    .line 8
    iput-object p2, p0, Lics/com/runtime/InstanceHandle;->instanceId:Ljava/lang/String;

    return-void
.end method
