.class final Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;
.super Ljava/lang/Object;
.source "PlaybackSourceFollower.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;,
        Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
    }
.end annotation


# static fields
.field private static final LIMIT:I = 0x40


# instance fields
.field private beforeContinuationBound:Landroid/media/session/MediaSession$Token;

.field private boundToken:Landroid/media/session/MediaSession$Token;

.field private final changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private final continuationAdded:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;",
            ">;"
        }
    .end annotation
.end field

.field private continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

.field private last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private oemConflict:Z

.field private pendingAt:J

.field private pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private pendingToken:Landroid/media/session/MediaSession$Token;

.field private recoveryAt:J

.field private recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private recoveryToken:Landroid/media/session/MediaSession$Token;

.field private recoveryVisited:Z

.field private running:Z

.field private scheduledAt:J

.field private sessions:Landroid/media/session/MediaSessionManager;

.field private suppressed:Landroid/media/session/MediaSession$Token;

.field private final watches:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    .line 68
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 72
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;J)V
    .registers 3

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/media/session/MediaSession$Token;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    return-object p0
.end method

.method private active()Z
    .registers 2

    .line 73
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->closed:Z

    if-nez v0, :cond_c

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private clearRecovery()V
    .registers 3

    .line 260
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryAt:J

    return-void
.end method

.method private clearWatches()V
    .registers 3

    .line 391
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    goto :goto_6

    :cond_16
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method private log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    .registers 34

    .line 376
    move/from16 v1, p1

    move-object/from16 v2, p3

    if-eqz v2, :cond_5d

    :try_start_6
    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateOrigin:I

    iget v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    iget v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    iget v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    iget v7, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->tokens:I

    .line 377
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-nez v0, :cond_17

    const/4 v0, 0x0

    :goto_15
    move-object v8, v0

    goto :goto_1c

    :cond_17
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    goto :goto_15

    .line 378
    :goto_1c
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-nez v0, :cond_23

    const/4 v0, -0x1

    :goto_21
    move v9, v0

    goto :goto_28

    :cond_23
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    goto :goto_21

    :goto_28
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    const-wide/16 v10, -0x1

    if-nez v0, :cond_30

    move-wide v12, v10

    goto :goto_34

    :cond_30
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    :goto_34
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-nez v0, :cond_39

    :goto_38
    goto :goto_3e

    :cond_39
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->installed:J

    goto :goto_38

    :goto_3e
    iget-wide v14, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateWallMs:J

    move v0, v3

    move/from16 v16, v4

    iget-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateMonoMs:J

    move/from16 v17, v0

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 376
    move-wide/from16 v28, v12

    move-wide v12, v10

    move-wide/from16 v10, v28

    move-object/from16 v18, v0

    move-wide/from16 v28, v3

    move/from16 v4, v16

    move/from16 v3, v17

    move-wide/from16 v16, v28

    invoke-static/range {v3 .. v18}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->candidate(IIIIILjava/lang/String;IJJJJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    :try_end_5b
    .catchall {:try_start_6 .. :try_end_5b} :catchall_5c

    goto :goto_5d

    .line 380
    :catchall_5c
    move-exception v0

    :cond_5d
    :goto_5d
    nop

    .line 381
    const/4 v0, 0x7

    const/4 v3, 0x0

    if-ne v1, v0, :cond_aa

    if-eqz v2, :cond_aa

    iget-wide v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeSequence:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_aa

    .line 382
    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeSequence:J

    .line 383
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v0, :cond_74

    move v11, v3

    goto :goto_79

    :cond_74
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    move v11, v0

    :goto_79
    iget-object v12, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v7, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeAt:J

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeUid:I

    iget v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeCatalog:I

    iget v9, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeExternal:I

    iget v10, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeJoined:I

    iget v13, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    iget v14, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    .line 382
    move/from16 v18, v4

    const/4 v4, 0x3

    move-wide v15, v7

    const-wide/16 v7, 0x0

    move/from16 v19, v9

    const/4 v9, 0x6

    move/from16 v20, v10

    const/4 v10, 0x0

    move/from16 v21, v13

    move/from16 v22, v14

    const-wide/16 v13, -0x1

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    const/16 v27, -0x1

    move/from16 v17, v0

    invoke-static/range {v4 .. v27}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V

    .line 386
    :cond_aa
    const/16 v0, 0x9

    if-ne v1, v0, :cond_ca

    if-eqz v2, :cond_ca

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullOrigin:I

    if-eqz v0, :cond_ca

    .line 387
    iget v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    iget v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    iget v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullOrigin:I

    iget v7, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullSource:I

    iget v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullIndex:I

    iget v9, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullUid:I

    iget-wide v10, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullUpdated:J

    iget-object v12, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v13, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullMonoMs:J

    invoke-static/range {v4 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->missing(IIIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    goto :goto_e0

    .line 389
    :cond_ca
    if-nez v2, :cond_ce

    move v0, v3

    goto :goto_d0

    :cond_ce
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    :goto_d0
    if-nez v2, :cond_d4

    move v4, v3

    goto :goto_d6

    :cond_d4
    iget v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    :goto_d6
    if-nez v2, :cond_d9

    goto :goto_db

    :cond_d9
    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->tokens:I

    :goto_db
    move/from16 v2, p2

    invoke-static {v1, v2, v0, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 390
    :goto_e0
    return-void
.end method

.method private read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
    .registers 3

    .line 181
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(ZZ)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object p1

    return-object p1
.end method

.method private read(ZZ)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
    .registers 22

    .line 183
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1d

    .line 184
    if-eqz p1, :cond_11

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    .line 185
    :cond_11
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v2

    .line 188
    :cond_1d
    :try_start_1d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_2d

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    .line 189
    :cond_2d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_3d

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v2

    .line 190
    :cond_3d
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_50

    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    if-nez v3, :cond_50

    .line 191
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v3, v4, v0, v5}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    .line 193
    :cond_50
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v3, v0}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v3

    .line 194
    if-nez v3, :cond_64

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v4 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v4

    .line 195
    :cond_64
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x40

    if-le v4, v5, :cond_80

    if-eqz p1, :cond_71

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    :cond_71
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x3

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 197
    :cond_80
    const/4 v4, 0x0

    if-eqz p1, :cond_c2

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v2

    :goto_8a
    if-ltz v5, :cond_c2

    .line 198
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    .line 199
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_98
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/media/session/MediaController;

    if-eqz v8, :cond_98

    iget-object v9, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_98

    move v7, v2

    goto :goto_b5

    :cond_b4
    move v7, v4

    .line 200
    :goto_b5
    if-nez v7, :cond_bf

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    .line 197
    :cond_bf
    add-int/lit8 v5, v5, -0x1

    goto :goto_8a

    .line 202
    :cond_c2
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 203
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_cb
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/media/session/MediaController;

    .line 204
    if-eqz v7, :cond_13e

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    if-eqz v8, :cond_13e

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_e6

    goto :goto_13e

    .line 206
    :cond_e6
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    invoke-direct {v1, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object v8

    .line 207
    if-nez v8, :cond_115

    .line 208
    if-nez p1, :cond_102

    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v10, 0xa

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v9 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v9

    .line 209
    :cond_102
    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-direct {v8, v1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaController;)V

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    iget-object v10, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v9, v10, v11}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 211
    :cond_115
    iget-object v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_134

    new-instance v12, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v14

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v13, 0x8

    const/4 v15, 0x0

    move-object/from16 v17, v8

    invoke-direct/range {v12 .. v18}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v12

    .line 212
    :cond_134
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_13d

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    :cond_13d
    goto :goto_cb

    .line 205
    :cond_13e
    :goto_13e
    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v10, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v9 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v9

    .line 214
    :cond_14d
    if-eqz p1, :cond_172

    .line 215
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    :goto_156
    if-ltz v3, :cond_172

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_16f

    .line 216
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    .line 215
    :cond_16f
    add-int/lit8 v3, v3, -0x1

    goto :goto_156

    .line 219
    :cond_172
    if-eqz p1, :cond_179

    if-eqz p2, :cond_179

    invoke-direct {v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoverSelected(Ljava/util/List;)V

    .line 220
    :cond_179
    nop

    .line 221
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v9, v4

    move v14, v9

    :goto_180
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1c9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    .line 222
    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->identity()Z

    move-result v6

    if-nez v6, :cond_1a1

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/16 v7, 0x8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 223
    :cond_1a1
    iget-object v6, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v6}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v6

    .line 224
    if-nez v6, :cond_1bc

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    .line 225
    if-eqz p1, :cond_1b2

    goto :goto_1b3

    :cond_1b2
    const/4 v2, 0x2

    :goto_1b3
    move v13, v2

    const/16 v7, 0x9

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v6 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;II)V

    .line 224
    return-object v6

    .line 226
    :cond_1bc
    invoke-virtual {v6}, Landroid/media/session/PlaybackState;->getState()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_1c6

    add-int/lit8 v9, v9, 0x1

    move-object v0, v11

    .line 227
    :cond_1c6
    add-int/lit8 v14, v14, 0x1

    .line 228
    goto :goto_180

    .line 229
    :cond_1c9
    if-nez v9, :cond_1fa

    .line 231
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1cf
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1e6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v7, v8}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1cf

    move-object v0, v6

    .line 232
    :cond_1e6
    if-nez v0, :cond_1f8

    new-instance v10, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v12

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v11, 0x4

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v10 .. v16}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v10

    :cond_1f8
    move-object v11, v0

    goto :goto_1fb

    .line 229
    :cond_1fa
    move-object v11, v0

    .line 234
    :goto_1fb
    if-le v9, v2, :cond_20b

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x5

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 235
    :cond_20b
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v10, v4

    :cond_210
    :goto_210
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_229

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v6, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_210

    add-int/lit8 v10, v10, 0x1

    goto :goto_210

    .line 236
    :cond_229
    iget-object v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v12

    .line 237
    if-eq v10, v2, :cond_23c

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v7, 0x6

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 238
    :cond_23c
    if-nez v12, :cond_240

    move v15, v4

    goto :goto_241

    :cond_240
    move v15, v2

    .line 239
    :goto_241
    const/4 v0, -0x1

    if-eqz v12, :cond_253

    .line 240
    invoke-virtual {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v3

    .line 241
    if-ne v3, v2, :cond_24e

    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    :cond_24e
    move/from16 v17, v0

    move/from16 v16, v3

    goto :goto_257

    .line 239
    :cond_253
    move/from16 v16, v0

    move/from16 v17, v16

    .line 243
    :goto_257
    if-eqz v15, :cond_282

    if-eqz v16, :cond_282

    if-nez v17, :cond_25e

    goto :goto_282

    .line 245
    :cond_25e
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    iget v2, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    invoke-static {v0, v12, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_274

    .line 246
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/16 v7, 0x8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 247
    :cond_274
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    if-nez v9, :cond_279

    const/4 v4, 0x4

    :cond_279
    move v7, v4

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 244
    :cond_282
    :goto_282
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v13, 0x0

    const/4 v14, -0x1

    const/4 v7, 0x7

    invoke-direct/range {v6 .. v17}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;IIIII)V
    :try_end_28e
    .catch Ljava/lang/SecurityException; {:try_start_1d .. :try_end_28e} :catch_2a4
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_28e} :catch_28f

    return-object v6

    .line 251
    :catch_28f
    move-exception v0

    .line 252
    if-eqz p1, :cond_298

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    .line 253
    :cond_298
    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v7

    .line 248
    :catch_2a4
    move-exception v0

    .line 249
    if-eqz p1, :cond_2ad

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    .line 250
    :cond_2ad
    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v8 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v8
.end method

.method private recoverSelected(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;",
            ">;)V"
        }
    .end annotation

    .line 263
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    .line 264
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedRecoveryStamp(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 265
    const/4 v1, 0x0

    if-nez v0, :cond_c

    move-object v2, v1

    goto :goto_12

    :cond_c
    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 266
    :goto_12
    if-nez v2, :cond_18

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void

    .line 267
    :cond_18
    nop

    .line 268
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v4, 0x25

    if-eqz v3, :cond_42

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v6, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_41

    .line 269
    if-eqz v1, :cond_40

    const/16 p1, 0x18

    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void

    .line 270
    :cond_40
    move-object v1, v3

    .line 268
    :cond_41
    goto :goto_1d

    .line 272
    :cond_42
    if-eqz v1, :cond_a5

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->identity()Z

    move-result p1

    if-nez p1, :cond_4b

    goto :goto_a5

    .line 273
    :cond_4b
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    .line 274
    if-eqz p1, :cond_98

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_5b

    goto :goto_98

    .line 275
    :cond_5b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 276
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-wide/16 v5, 0x96

    if-ne p1, v0, :cond_88

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    if-eqz p1, :cond_88

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p1, v7}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_74

    goto :goto_88

    .line 281
    :cond_74
    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryAt:J

    sub-long/2addr v2, v7

    cmp-long p1, v2, v5

    if-gez p1, :cond_7f

    invoke-direct {p0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void

    .line 282
    :cond_7f
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-static {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->recoverSelected(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)Z

    .line 283
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    .line 284
    return-void

    .line 277
    :cond_88
    :goto_88
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryAt:J

    .line 278
    const/4 p1, 0x0

    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 279
    invoke-direct {p0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void

    .line 274
    :cond_98
    :goto_98
    if-nez p1, :cond_9d

    const/16 p1, 0x13

    goto :goto_9e

    :cond_9d
    const/4 p1, 0x7

    :goto_9e
    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void

    .line 272
    :cond_a5
    :goto_a5
    if-nez v1, :cond_aa

    const/16 p1, 0x19

    goto :goto_ab

    :cond_aa
    const/4 p1, 0x4

    :goto_ab
    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void
.end method

.method private reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    .registers 4

    .line 114
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 115
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_e

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-nez v0, :cond_11

    :cond_e
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    .line 116
    :cond_11
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v1, :cond_19

    const/4 v1, 0x0

    goto :goto_1d

    :cond_19
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_1d
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 117
    return-void
.end method

.method private static repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 3

    .line 257
    nop

    .line 258
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    .line 257
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 259
    return-void
.end method

.method private request(J)V
    .registers 9

    .line 76
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 77
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 78
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1b

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    cmp-long v2, v2, v0

    if-gtz v2, :cond_1b

    return-void

    .line 79
    :cond_1b
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v2, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    cmp-long v2, v0, v4

    if-nez v2, :cond_26

    const-wide/16 v0, 0x1

    :cond_26
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 80
    return-void
.end method

.method private unlisten()V
    .registers 3

    .line 393
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_11

    :try_start_8
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_f} :catch_10

    goto :goto_11

    :catch_10
    move-exception v0

    .line 394
    :cond_11
    :goto_11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    .line 395
    return-void
.end method

.method private watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;
    .registers 5

    .line 178
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v2, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    return-object v1

    .line 179
    :cond_1b
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method acceptsOem(IZ)Z
    .registers 4

    .line 140
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->acceptsOem(IZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result p1

    return p1
.end method

.method acceptsOem(IZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z
    .registers 22

    .line 142
    move-object/from16 v1, p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    const/4 v8, 0x0

    if-nez v0, :cond_19

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v4, 0x0

    move/from16 v3, p1

    move/from16 v7, p2

    move-object/from16 v2, p3

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V

    return v8

    .line 143
    :cond_19
    nop

    .line 145
    const/4 v2, 0x2

    const/4 v9, 0x1

    const/4 v3, 0x0

    :try_start_1d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v4, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2c

    .line 146
    move v4, v8

    move v7, v4

    move v2, v9

    goto/16 :goto_89

    .line 148
    :cond_2c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v4, "media_session"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 149
    if-nez v0, :cond_3a

    move-object v0, v3

    goto :goto_3e

    :cond_3a
    invoke-virtual {v0, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 150
    :goto_3e
    if-nez v0, :cond_43

    move v4, v8

    move v7, v4

    goto :goto_89

    .line 151
    :cond_43
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4
    :try_end_47
    .catch Ljava/lang/SecurityException; {:try_start_1d .. :try_end_47} :catch_8d
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_47} :catch_86

    const/4 v5, 0x3

    const/16 v6, 0x40

    if-le v4, v6, :cond_4f

    move v2, v5

    move v7, v8

    goto :goto_89

    .line 152
    :cond_4f
    :try_start_4f
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6
    :try_end_53
    .catch Ljava/lang/SecurityException; {:try_start_4f .. :try_end_53} :catch_83
    .catch Ljava/lang/RuntimeException; {:try_start_4f .. :try_end_53} :catch_80

    move v0, v8

    move v7, v0

    :goto_55
    :try_start_55
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/media/session/MediaController;
    :try_end_61
    .catch Ljava/lang/SecurityException; {:try_start_55 .. :try_end_61} :catch_7e
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_61} :catch_7c

    .line 155
    if-nez v10, :cond_65

    move-object v10, v3

    goto :goto_69

    :cond_65
    :try_start_65
    invoke-virtual {v10}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v10

    .line 156
    :goto_69
    if-nez v10, :cond_6e

    const/16 v0, 0x9

    goto :goto_76

    .line 157
    :cond_6e
    invoke-virtual {v10}, Landroid/media/session/PlaybackState;->getState()I

    move-result v10
    :try_end_72
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_72} :catch_77
    .catch Ljava/lang/SecurityException; {:try_start_65 .. :try_end_72} :catch_7e

    if-ne v10, v5, :cond_76

    add-int/lit8 v7, v7, 0x1

    .line 158
    :cond_76
    :goto_76
    goto :goto_79

    :catch_77
    move-exception v0

    move v0, v2

    .line 159
    :goto_79
    goto :goto_55

    .line 152
    :cond_7a
    move v2, v0

    goto :goto_89

    .line 162
    :catch_7c
    move-exception v0

    goto :goto_89

    .line 161
    :catch_7e
    move-exception v0

    goto :goto_90

    .line 162
    :catch_80
    move-exception v0

    move v7, v8

    goto :goto_89

    .line 161
    :catch_83
    move-exception v0

    move v7, v8

    goto :goto_90

    .line 162
    :catch_86
    move-exception v0

    move v4, v8

    move v7, v4

    :goto_89
    move v11, v2

    move v5, v4

    move v6, v7

    goto :goto_93

    .line 161
    :catch_8d
    move-exception v0

    move v4, v8

    move v7, v4

    .line 162
    :goto_90
    move v5, v4

    move v6, v7

    move v11, v9

    .line 163
    :goto_93
    new-instance v10, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-static/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v16

    const/16 v17, 0x2

    const/4 v14, 0x0

    const/4 v15, 0x0

    move v12, v5

    move v13, v6

    invoke-direct/range {v10 .. v17}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 164
    if-gtz v6, :cond_de

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v0, :cond_ab

    if-eqz v11, :cond_ab

    goto :goto_de

    .line 169
    :cond_ab
    if-eqz p2, :cond_c4

    if-eqz v11, :cond_c4

    .line 170
    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    add-int/lit8 v4, v11, 0x40

    move/from16 v3, p1

    move/from16 v7, p2

    move-object/from16 v2, p3

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V

    move v2, v3

    invoke-direct {v1, v11, v2, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    return v8

    .line 169
    :cond_c4
    move/from16 v2, p1

    .line 174
    if-eqz v11, :cond_cd

    const/16 v0, 0x13

    invoke-direct {v1, v0, v2, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 175
    :cond_cd
    iput-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    add-int/lit8 v4, v11, 0x60

    move/from16 v7, p2

    move v3, v2

    move-object/from16 v2, p3

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V

    return v9

    .line 165
    :cond_de
    :goto_de
    iput-boolean v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    .line 166
    add-int/lit8 v4, v11, 0x20

    move/from16 v3, p1

    move/from16 v7, p2

    move-object/from16 v2, p3

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V

    .line 167
    const/16 v0, 0xe

    invoke-direct {v1, v0, v3, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    return v8
.end method

.method clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 4

    .line 63
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eq v0, p1, :cond_5

    return-void

    .line 64
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v0, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->beforeContinuationBound:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 65
    :cond_17
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1d
    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    goto :goto_1d

    .line 66
    :cond_35
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->beforeContinuationBound:Landroid/media/session/MediaSession$Token;

    .line 67
    return-void
.end method

.method declared-synchronized close()V
    .registers 4

    monitor-enter p0

    .line 397
    :try_start_1
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->closed:Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_36

    if-eqz v0, :cond_a

    monitor-exit p0

    return-void

    :cond_a
    const/4 v0, 0x1

    :try_start_b
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->closed:Z

    .line 398
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    .line 399
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->beforeContinuationBound:Landroid/media/session/MediaSession$Token;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    .line 400
    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_34
    .catchall {:try_start_b .. :try_end_34} :catchall_36

    .line 401
    monitor-exit p0

    return-void

    .line 396
    :catchall_36
    move-exception v0

    :try_start_37
    monitor-exit p0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw v0
.end method

.method commitContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-ne v0, p1, :cond_e

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->beforeContinuationBound:Landroid/media/session/MediaSession$Token;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 61
    :cond_e
    return-void
.end method

.method manualSelection()V
    .registers 3

    .line 130
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 131
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-eqz v1, :cond_20

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    :cond_20
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    .line 132
    return-void
.end method

.method packagesChanged(Ljava/lang/String;)V
    .registers 5

    .line 134
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 135
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    .line 136
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->replaced:Z

    goto :goto_c

    .line 137
    :cond_24
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 138
    return-void
.end method

.method permits(Landroid/media/session/MediaController;)Z
    .registers 6

    .line 120
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 121
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_52

    if-eqz p1, :cond_52

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v0, :cond_11

    goto :goto_52

    .line 122
    :cond_11
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v0

    .line 123
    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    if-eqz v2, :cond_1e

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_40

    :cond_1e
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-eqz v2, :cond_40

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    .line 124
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    .line 125
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    const/4 p1, 0x1

    goto :goto_41

    :cond_40
    move p1, v1

    .line 126
    :goto_41
    if-nez p1, :cond_51

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v3, :cond_4a

    goto :goto_4e

    :cond_4a
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_4e
    invoke-direct {p0, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 127
    :cond_51
    return p1

    .line 121
    :cond_52
    :goto_52
    return v1
.end method

.method public run()V
    .registers 14

    .line 82
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    .line 83
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->close()V

    return-void

    .line 84
    :cond_e
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    const-wide/16 v1, 0x96

    if-eqz v0, :cond_18

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void

    .line 85
    :cond_18
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    .line 87
    const-wide/16 v4, 0x7d0

    :try_start_20
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v6

    iput-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    .line 88
    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    const/4 v8, 0x0

    if-nez v7, :cond_34

    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v9, 0x4

    if-ne v7, v9, :cond_34

    iput-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    .line 89
    :cond_34
    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    if-eqz v7, :cond_4b

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_3b} :catch_133
    .catchall {:try_start_20 .. :try_end_3b} :catchall_131

    .line 111
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_42

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_42
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 89
    return-void

    .line 90
    :cond_4b
    :try_start_4b
    iget-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v7, :cond_68

    const/16 v0, 0xe

    invoke-virtual {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->withReason(I)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_58
    .catch Ljava/lang/RuntimeException; {:try_start_4b .. :try_end_58} :catch_133
    .catchall {:try_start_4b .. :try_end_58} :catchall_131

    .line 111
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_5f

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_5f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 90
    return-void

    .line 91
    :cond_68
    :try_start_68
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v7, :cond_93

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iget-object v9, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v7, v9}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_93

    .line 92
    iput-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v1, 0x11

    invoke-direct {p0, v1, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_83
    .catch Ljava/lang/RuntimeException; {:try_start_68 .. :try_end_83} :catch_133
    .catchall {:try_start_68 .. :try_end_83} :catchall_131

    .line 111
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_8a

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_8a
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 92
    return-void

    .line 94
    :cond_93
    :try_start_93
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v7

    .line 95
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 96
    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-eqz v11, :cond_10b

    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v12, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v12, v12, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v11, v12}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_10b

    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eq v11, v7, :cond_b0

    goto :goto_10b

    .line 100
    :cond_b0
    iget-wide v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingAt:J

    sub-long/2addr v9, v11

    cmp-long v7, v9, v1

    if-gez v7, :cond_ca

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V
    :try_end_ba
    .catch Ljava/lang/RuntimeException; {:try_start_93 .. :try_end_ba} :catch_133
    .catchall {:try_start_93 .. :try_end_ba} :catchall_131

    .line 111
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_c1

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_c1
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 100
    return-void

    .line 101
    :cond_ca
    :try_start_ca
    iget-object v1, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-static {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;)Z

    move-result v1

    if-eqz v1, :cond_106

    .line 103
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v1, :cond_f1

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iget-object v2, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f1

    .line 104
    iput-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    const/16 v2, 0x24

    invoke-static {v2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 106
    :cond_f1
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 107
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v1, 0xc

    invoke-direct {p0, v1, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_106
    .catch Ljava/lang/RuntimeException; {:try_start_ca .. :try_end_106} :catch_133
    .catchall {:try_start_ca .. :try_end_106} :catchall_131

    .line 111
    :cond_106
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_149

    goto :goto_146

    .line 97
    :cond_10b
    :goto_10b
    :try_start_10b
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingAt:J

    .line 98
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v7, 0xb

    invoke-direct {p0, v7, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V
    :try_end_121
    .catch Ljava/lang/RuntimeException; {:try_start_10b .. :try_end_121} :catch_133
    .catchall {:try_start_10b .. :try_end_121} :catchall_131

    .line 111
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_128

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_128
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 98
    return-void

    .line 111
    :catchall_131
    move-exception v0

    goto :goto_152

    .line 109
    :catch_133
    move-exception v0

    .line 110
    :try_start_134
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_142
    .catchall {:try_start_134 .. :try_end_142} :catchall_131

    .line 111
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_149

    :goto_146
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_149
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 112
    return-void

    .line 111
    :goto_152
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v1, :cond_159

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_159
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    throw v0
.end method

.method seedContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z
    .registers 10

    .line 38
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 39
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_11a

    if-eqz p1, :cond_11a

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-nez v0, :cond_11a

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_11a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    .line 40
    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto/16 :goto_11a

    .line 41
    :cond_28
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 42
    :cond_31
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 43
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 44
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->beforeContinuationBound:Landroid/media/session/MediaSession$Token;

    .line 45
    nop

    .line 47
    const/4 v2, 0x1

    :try_start_40
    invoke-direct {p0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(ZZ)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    .line 48
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object v3

    .line 49
    if-eqz v3, :cond_d4

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->identity()Z

    move-result v4

    if-eqz v4, :cond_d4

    iget-object v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    iget-object v5, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d4

    iget v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    iget v5, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    if-ne v4, v5, :cond_d4

    iget-wide v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    iget-wide v6, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_d4

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->installed:J

    iget-wide v5, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->installed:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_d4

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    .line 50
    invoke-virtual {v3, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v3

    if-nez v3, :cond_7c

    goto :goto_d4

    .line 51
    :cond_7c
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 52
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result v3

    if-eqz v3, :cond_b2

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v3, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v3
    :try_end_8e
    .catchall {:try_start_40 .. :try_end_8e} :catchall_f7

    if-nez v3, :cond_91

    goto :goto_b2

    .line 53
    :cond_91
    nop

    .line 55
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_98
    :goto_98
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_98

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_98

    .line 56
    :cond_b0
    nop

    .line 53
    return v2

    .line 55
    :cond_b2
    :goto_b2
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b8
    :goto_b8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b8

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b8

    .line 56
    :cond_d0
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 52
    return v1

    .line 50
    :cond_d4
    :goto_d4
    nop

    .line 55
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_db
    :goto_db
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_db

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_db

    .line 56
    :cond_f3
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 50
    return v1

    .line 55
    :catchall_f7
    move-exception v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_fe
    :goto_fe
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_116

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_fe

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_fe

    .line 56
    :cond_116
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 57
    throw v1

    .line 40
    :cond_11a
    :goto_11a
    return v1
.end method

.method start()V
    .registers 3

    .line 74
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void
.end method
