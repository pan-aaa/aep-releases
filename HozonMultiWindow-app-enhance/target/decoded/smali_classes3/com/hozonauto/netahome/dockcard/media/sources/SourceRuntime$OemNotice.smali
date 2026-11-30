.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OemNotice"
.end annotation


# instance fields
.field final at:J

.field final callback:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

.field final displayRequired:Z

.field final explicitEpoch:J

.field final hadRoot:Z

.field final id:I

.field final manager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final root:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final traceSequence:J

.field final traceStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILandroid/view/View;)V
    .registers 12

    .line 732
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILandroid/view/View;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Z)V

    .line 733
    return-void
.end method

.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILandroid/view/View;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Z)V
    .registers 9

    .line 734
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 724
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    .line 735
    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iput-boolean p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->displayRequired:Z

    .line 736
    if-nez p5, :cond_14

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p6

    goto :goto_18

    :cond_14
    iget-object p6, p5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p6, p6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    :goto_18
    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 737
    if-nez p5, :cond_21

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    goto :goto_25

    :cond_21
    iget-object p6, p5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v0, p6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    :goto_25
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    .line 738
    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    if-nez p5, :cond_30

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1900()J

    move-result-wide p5

    goto :goto_34

    :cond_30
    iget-object p3, p5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide p5, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    :goto_34
    iput-wide p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->root:Ljava/lang/ref/WeakReference;

    if-eqz p4, :cond_41

    const/4 p3, 0x1

    goto :goto_42

    :cond_41
    const/4 p3, 0x0

    :goto_42
    iput-boolean p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->hadRoot:Z

    .line 739
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->manager:Ljava/lang/ref/WeakReference;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->callback:Ljava/lang/ref/WeakReference;

    .line 740
    return-void
.end method
