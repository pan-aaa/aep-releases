.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OemDisplayEvent"
.end annotation


# instance fields
.field final binder:Landroid/os/IBinder;

.field final callback:Ljava/lang/Object;

.field final controller:Ljava/lang/Object;

.field final ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

.field final remote:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/os/IBinder;)V
    .registers 6

    .line 393
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 394
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->binder:Landroid/os/IBinder;

    .line 395
    return-void
.end method
