.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
.super Ljava/lang/Object;
.source "OemMetadataSnapshot.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field final at:J

.field final binder:Landroid/os/IBinder;

.field final callback:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final directory:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field volatile expired:Z

.field final follower:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;",
            ">;"
        }
    .end annotation
.end field

.field final getter:Ljava/lang/reflect/Method;

.field final manager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

.field final owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final remote:Ljava/lang/Object;

.field revision:Ljava/lang/Object;

.field final root:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final timeout:Ljava/lang/Runnable;

.field final traceSequence:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 375
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 357
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    .line 362
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    .line 364
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    .line 376
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->follower:Ljava/lang/ref/WeakReference;

    .line 377
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->owner:Ljava/lang/ref/WeakReference;

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->root:Ljava/lang/ref/WeakReference;

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->directory:Ljava/lang/ref/WeakReference;

    .line 378
    iget-object p2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->manager:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->manager:Ljava/lang/ref/WeakReference;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->callback:Ljava/lang/ref/WeakReference;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->callback:Ljava/lang/ref/WeakReference;

    .line 379
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->callback:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    .line 380
    if-eqz p1, :cond_a4

    if-eqz p2, :cond_a4

    const-string p3, "mIAudioSourceCallback"

    invoke-static {p1, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, p2, :cond_a4

    .line 381
    const-string p2, "mediaConnected"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_a4

    .line 382
    const-string p2, "mIMediaSourceCommonCMDAidlInterface"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->remote:Ljava/lang/Object;

    .line 383
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->remote:Ljava/lang/Object;

    check-cast p1, Landroid/os/IInterface;

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->binder:Landroid/os/IBinder;

    .line 384
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->binder:Landroid/os/IBinder;

    if-eqz p1, :cond_9e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->binder:Landroid/os/IBinder;

    invoke-interface {p1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p1

    if-eqz p1, :cond_9e

    .line 385
    const-string p1, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Class;

    const/4 p3, 0x0

    sget-object p4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p4, p2, p3

    const/4 p3, 0x1

    sget-object p4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p4, p2, p3

    const-string p3, "getMediaInfo"

    invoke-virtual {p1, p3, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->getter:Ljava/lang/reflect/Method;

    .line 386
    return-void

    .line 384
    :cond_9e
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 381
    :cond_a4
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method


# virtual methods
.method deliver(Ljava/lang/Object;Z)V
    .registers 20

    .line 402
    move-object/from16 v1, p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 404
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 405
    :try_start_a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$900()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    move-result-object v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v0, v1, :cond_26

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    if-nez v0, :cond_26

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->revision:Ljava/lang/Object;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$600()[Ljava/lang/Object;

    move-result-object v5

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v6, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    aget-object v5, v5, v6

    if-ne v0, v5, :cond_26

    move v0, v3

    goto :goto_27

    :cond_26
    move v0, v4

    .line 406
    :goto_27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$900()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    move-result-object v5

    if-ne v5, v1, :cond_31

    const/4 v5, 0x0

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$902(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    .line 407
    :cond_31
    iput-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1300()Landroid/os/Handler;

    move-result-object v3

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 408
    monitor-exit v2
    :try_end_3d
    .catchall {:try_start_a .. :try_end_3d} :catchall_1cc

    .line 409
    const/16 v2, 0x1c

    if-eqz v0, :cond_1b0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0xbb8

    cmp-long v0, v5, v7

    if-gez v0, :cond_1b0

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->follower:Ljava/lang/ref/WeakReference;

    .line 410
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v8

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/view/View;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->directory:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v10

    invoke-static/range {v5 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->snapshotCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_78

    goto/16 :goto_1b0

    .line 415
    :cond_78
    const/16 v3, 0x1a

    :try_start_7a
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->callback:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    .line 416
    if-eqz v0, :cond_173

    if-eqz v6, :cond_173

    const-string v5, "mIAudioSourceCallback"

    invoke-static {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v6, :cond_173

    const-string v5, "mIMediaSourceCommonCMDAidlInterface"

    .line 417
    invoke-static {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->remote:Ljava/lang/Object;

    if-ne v5, v7, :cond_173

    const-string v5, "mediaConnected"

    .line 418
    invoke-static {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_173

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->binder:Landroid/os/IBinder;

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-nez v0, :cond_b4

    goto/16 :goto_173

    .line 422
    :cond_b4
    if-nez p2, :cond_156

    if-nez p1, :cond_ba

    goto/16 :goto_156

    .line 426
    :cond_ba
    invoke-static/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1400(Ljava/lang/Object;)I

    move-result v0

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    if-eq v0, v5, :cond_e2

    .line 427
    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v13, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v11, 0xd

    const/16 v12, 0xa

    move-wide v15, v5

    invoke-static/range {v7 .. v16}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 428
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v2, v0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 431
    :cond_e2
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_e7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_7a .. :try_end_e7} :catch_192
    .catch Ljava/lang/RuntimeException; {:try_start_7a .. :try_end_e7} :catch_190

    .line 432
    :try_start_e7
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->revision:Ljava/lang/Object;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$600()[Ljava/lang/Object;

    move-result-object v7

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v8, v8, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    aget-object v7, v7, v8

    if-ne v0, v7, :cond_135

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-nez v0, :cond_fe

    goto :goto_135

    .line 436
    :cond_fe
    iget-wide v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    move-object/from16 v7, p1

    invoke-static/range {v6 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1500(Ljava/lang/Object;Ljava/lang/Object;JJILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)Z

    move-result v0

    if-nez v0, :cond_116

    monitor-exit v5

    return-void

    .line 437
    :cond_116
    monitor-exit v5
    :try_end_117
    .catchall {:try_start_e7 .. :try_end_117} :catchall_153

    .line 438
    :try_start_117
    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v10, 0xd

    const/4 v11, 0x2

    invoke-static/range {v6 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 439
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    const/16 v2, 0x19

    invoke-static {v2, v0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V
    :try_end_134
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_117 .. :try_end_134} :catch_192
    .catch Ljava/lang/RuntimeException; {:try_start_117 .. :try_end_134} :catch_190

    .line 443
    goto :goto_1af

    .line 433
    :cond_135
    :goto_135
    :try_start_135
    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v10, 0xd

    const/16 v11, 0xb

    invoke-static/range {v6 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 434
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v2, v0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    monitor-exit v5

    return-void

    .line 437
    :catchall_153
    move-exception v0

    monitor-exit v5
    :try_end_155
    .catchall {:try_start_135 .. :try_end_155} :catchall_153

    :try_start_155
    throw v0

    .line 423
    :cond_156
    :goto_156
    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v10, 0xd

    const/16 v11, 0x9

    invoke-static/range {v6 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 424
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v3, v0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 419
    :cond_173
    :goto_173
    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v9, 0xd

    const/16 v10, 0x8

    invoke-static/range {v5 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 420
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v2, v0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V
    :try_end_18f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_155 .. :try_end_18f} :catch_192
    .catch Ljava/lang/RuntimeException; {:try_start_155 .. :try_end_18f} :catch_190

    return-void

    .line 440
    :catch_190
    move-exception v0

    goto :goto_193

    :catch_192
    move-exception v0

    .line 441
    :goto_193
    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v9, 0xd

    const/16 v10, 0xc

    invoke-static/range {v5 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 442
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v3, v0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 444
    :goto_1af
    return-void

    .line 411
    :cond_1b0
    :goto_1b0
    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v9, 0xd

    const/4 v10, 0x7

    invoke-static/range {v5 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 412
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v2, v0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 408
    :catchall_1cc
    move-exception v0

    :try_start_1cd
    monitor-exit v2
    :try_end_1ce
    .catchall {:try_start_1cd .. :try_end_1ce} :catchall_1cc

    throw v0
.end method

.method public run()V
    .registers 14

    .line 388
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    if-nez v0, :cond_76

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 389
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_22

    goto :goto_76

    .line 392
    :cond_22
    nop

    .line 393
    const/4 v1, 0x1

    :try_start_24
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->getter:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->remote:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_24 .. :try_end_3d} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_3d} :catch_3e

    .line 394
    goto :goto_43

    :catch_3e
    move-exception v0

    goto :goto_41

    :catch_40
    move-exception v0

    :goto_41
    const/4 v0, 0x0

    move v3, v1

    .line 395
    :goto_43
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 396
    :try_start_48
    iget-boolean v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    if-nez v4, :cond_71

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$900()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    move-result-object v4

    if-eq v4, p0, :cond_53

    goto :goto_71

    .line 397
    :cond_53
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    invoke-direct {v4, p0, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;Ljava/lang/Object;Z)V

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$102(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    .line 398
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$200()Z

    move-result v0

    if-nez v0, :cond_6f

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$202(Z)Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1300()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1200()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 399
    :cond_6f
    monitor-exit v2

    .line 400
    return-void

    .line 396
    :cond_71
    :goto_71
    monitor-exit v2

    return-void

    .line 399
    :catchall_73
    move-exception v0

    monitor-exit v2
    :try_end_75
    .catchall {:try_start_48 .. :try_end_75} :catchall_73

    throw v0

    .line 390
    :cond_76
    :goto_76
    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v7, 0xd

    const/16 v8, 0xd

    invoke-static/range {v3 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void
.end method
