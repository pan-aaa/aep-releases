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
    .registers 7

    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 297
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    .line 298
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 301
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    .line 303
    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$300()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->root:Ljava/lang/ref/WeakReference;

    if-eqz p4, :cond_28

    const/4 p3, 0x1

    goto :goto_29

    :cond_28
    const/4 p3, 0x0

    :goto_29
    iput-boolean p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->hadRoot:Z

    .line 304
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->manager:Ljava/lang/ref/WeakReference;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->callback:Ljava/lang/ref/WeakReference;

    .line 305
    return-void
.end method
