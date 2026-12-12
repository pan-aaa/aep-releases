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

    .line 277
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryAt:J

    return-void
.end method

.method private clearWatches()V
    .registers 3

    .line 409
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

    .line 394
    move/from16 v1, p1

    move-object/from16 v2, p3

    if-eqz v2, :cond_5d

    :try_start_6
    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateOrigin:I

    iget v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    iget v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    iget v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    iget v7, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->tokens:I

    .line 395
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

    .line 396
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

    .line 394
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

    .line 398
    :catchall_5c
    move-exception v0

    :cond_5d
    :goto_5d
    nop

    .line 399
    const/4 v0, 0x7

    const/4 v3, 0x0

    if-ne v1, v0, :cond_aa

    if-eqz v2, :cond_aa

    iget-wide v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeSequence:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_aa

    .line 400
    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeSequence:J

    .line 401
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

    .line 400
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

    .line 404
    :cond_aa
    const/16 v0, 0x9

    if-ne v1, v0, :cond_ca

    if-eqz v2, :cond_ca

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullOrigin:I

    if-eqz v0, :cond_ca

    .line 405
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

    .line 407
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

    .line 408
    :goto_e0
    return-void
.end method

.method private read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
    .registers 3

    .line 195
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(ZZ)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object p1

    return-object p1
.end method

.method private read(ZZ)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
    .registers 22

    .line 197
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1d

    .line 198
    if-eqz p1, :cond_11

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    .line 199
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

    .line 202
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

    .line 203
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

    .line 204
    :cond_3d
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_50

    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    if-nez v3, :cond_50

    .line 205
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v3, v4, v0, v5}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    .line 207
    :cond_50
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v3, v0}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v3

    .line 208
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

    .line 209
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

    .line 211
    :cond_80
    const/4 v4, 0x0

    if-eqz p1, :cond_c2

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v2

    :goto_8a
    if-ltz v5, :cond_c2

    .line 212
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    .line 213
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

    .line 214
    :goto_b5
    if-nez v7, :cond_bf

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    .line 211
    :cond_bf
    add-int/lit8 v5, v5, -0x1

    goto :goto_8a

    .line 216
    :cond_c2
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 217
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_cb
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_164

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/media/session/MediaController;

    .line 218
    if-eqz v7, :cond_155

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    if-eqz v8, :cond_155

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_e6

    goto :goto_155

    .line 220
    :cond_e6
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    invoke-direct {v1, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object v8

    .line 221
    if-nez v8, :cond_12b

    .line 222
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

    .line 223
    :cond_102
    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-direct {v8, v1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaController;)V

    .line 225
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->captureComplete()Z

    move-result v9

    if-nez v9, :cond_11d

    new-instance v10, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v12

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v11, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v10 .. v16}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v10

    .line 226
    :cond_11d
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    iget-object v10, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v9, v10, v11}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 228
    :cond_12b
    iget-object v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14a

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

    .line 229
    :cond_14a
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_153

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    :cond_153
    goto/16 :goto_cb

    .line 219
    :cond_155
    :goto_155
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

    .line 231
    :cond_164
    if-eqz p1, :cond_189

    .line 232
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    :goto_16d
    if-ltz v3, :cond_189

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_186

    .line 233
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    .line 232
    :cond_186
    add-int/lit8 v3, v3, -0x1

    goto :goto_16d

    .line 236
    :cond_189
    if-eqz p1, :cond_190

    if-eqz p2, :cond_190

    invoke-direct {v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoverSelected(Ljava/util/List;)V

    .line 237
    :cond_190
    nop

    .line 238
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v9, v4

    move v14, v9

    :goto_197
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1e0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    .line 239
    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->identity()Z

    move-result v6

    if-nez v6, :cond_1b8

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/16 v7, 0x8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 240
    :cond_1b8
    iget-object v6, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v6}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v6

    .line 241
    if-nez v6, :cond_1d3

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    .line 242
    if-eqz p1, :cond_1c9

    goto :goto_1ca

    :cond_1c9
    const/4 v2, 0x2

    :goto_1ca
    move v13, v2

    const/16 v7, 0x9

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v6 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;II)V

    .line 241
    return-object v6

    .line 243
    :cond_1d3
    invoke-virtual {v6}, Landroid/media/session/PlaybackState;->getState()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_1dd

    add-int/lit8 v9, v9, 0x1

    move-object v0, v11

    .line 244
    :cond_1dd
    add-int/lit8 v14, v14, 0x1

    .line 245
    goto :goto_197

    .line 246
    :cond_1e0
    if-nez v9, :cond_211

    .line 248
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1e6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1fd

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v7, v8}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e6

    move-object v0, v6

    .line 249
    :cond_1fd
    if-nez v0, :cond_20f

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

    :cond_20f
    move-object v11, v0

    goto :goto_212

    .line 246
    :cond_211
    move-object v11, v0

    .line 251
    :goto_212
    if-le v9, v2, :cond_222

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x5

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 252
    :cond_222
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v10, v4

    :cond_227
    :goto_227
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_240

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v6, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_227

    add-int/lit8 v10, v10, 0x1

    goto :goto_227

    .line 253
    :cond_240
    iget-object v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v12

    .line 254
    if-eq v10, v2, :cond_253

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v7, 0x6

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 255
    :cond_253
    if-nez v12, :cond_257

    move v15, v4

    goto :goto_258

    :cond_257
    move v15, v2

    .line 256
    :goto_258
    const/4 v0, -0x1

    if-eqz v12, :cond_26a

    .line 257
    invoke-virtual {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v3

    .line 258
    if-ne v3, v2, :cond_265

    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    :cond_265
    move/from16 v17, v0

    move/from16 v16, v3

    goto :goto_26e

    .line 256
    :cond_26a
    move/from16 v16, v0

    move/from16 v17, v16

    .line 260
    :goto_26e
    if-eqz v15, :cond_299

    if-eqz v16, :cond_299

    if-nez v17, :cond_275

    goto :goto_299

    .line 262
    :cond_275
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    iget v2, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    invoke-static {v0, v12, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28b

    .line 263
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/16 v7, 0x8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 264
    :cond_28b
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    if-nez v9, :cond_290

    const/4 v4, 0x4

    :cond_290
    move v7, v4

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 261
    :cond_299
    :goto_299
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v13, 0x0

    const/4 v14, -0x1

    const/4 v7, 0x7

    invoke-direct/range {v6 .. v17}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;IIIII)V
    :try_end_2a5
    .catch Ljava/lang/SecurityException; {:try_start_1d .. :try_end_2a5} :catch_2bb
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_2a5} :catch_2a6

    return-object v6

    .line 268
    :catch_2a6
    move-exception v0

    .line 269
    if-eqz p1, :cond_2af

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    .line 270
    :cond_2af
    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v7

    .line 265
    :catch_2bb
    move-exception v0

    .line 266
    if-eqz p1, :cond_2c4

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    .line 267
    :cond_2c4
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

    .line 280
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    .line 281
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedRecoveryStamp(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 282
    const/4 v1, 0x0

    if-nez v0, :cond_c

    move-object v2, v1

    goto :goto_12

    :cond_c
    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 283
    :goto_12
    if-nez v2, :cond_18

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void

    .line 284
    :cond_18
    nop

    .line 285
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

    .line 286
    if-eqz v1, :cond_40

    const/16 p1, 0x18

    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void

    .line 287
    :cond_40
    move-object v1, v3

    .line 285
    :cond_41
    goto :goto_1d

    .line 289
    :cond_42
    if-eqz v1, :cond_a5

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->identity()Z

    move-result p1

    if-nez p1, :cond_4b

    goto :goto_a5

    .line 290
    :cond_4b
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    .line 291
    if-eqz p1, :cond_98

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_5b

    goto :goto_98

    .line 292
    :cond_5b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 293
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

    .line 298
    :cond_74
    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryAt:J

    sub-long/2addr v2, v7

    cmp-long p1, v2, v5

    if-gez p1, :cond_7f

    invoke-direct {p0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void

    .line 299
    :cond_7f
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-static {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->recoverSelected(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)Z

    .line 300
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    .line 301
    return-void

    .line 294
    :cond_88
    :goto_88
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryAt:J

    .line 295
    const/4 p1, 0x0

    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 296
    invoke-direct {p0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void

    .line 291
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

    .line 289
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

    .line 113
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 114
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_e

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-nez v0, :cond_11

    :cond_e
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    .line 115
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

    .line 116
    return-void
.end method

.method private static repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 3

    .line 274
    nop

    .line 275
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    .line 274
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 276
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

    .line 411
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

    .line 412
    :cond_11
    :goto_11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    .line 413
    return-void
.end method

.method private watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;
    .registers 5

    .line 192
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

    .line 193
    :cond_1b
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method acceptsOem(IZ)Z
    .registers 4

    .line 139
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->acceptsOem(IZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result p1

    return p1
.end method

.method acceptsOem(IZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z
    .registers 31

    .line 141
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

    .line 142
    :cond_19
    move-object/from16 v2, p3

    .line 143
    nop

    .line 145
    const/4 v5, 0x0

    const/4 v9, 0x1

    :try_start_1e
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v6, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v6}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_30

    .line 146
    move v6, v8

    move v11, v6

    move v13, v11

    move v14, v13

    move v3, v9

    const/4 v12, -0x1

    goto/16 :goto_d7

    .line 148
    :cond_30
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v6, "media_session"

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 149
    if-nez v0, :cond_3e

    move-object v0, v5

    goto :goto_42

    :cond_3e
    invoke-virtual {v0, v5}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 150
    :goto_42
    if-nez v0, :cond_4c

    move v6, v8

    move v11, v6

    move v13, v11

    move v14, v13

    const/4 v3, 0x2

    const/4 v12, -0x1

    goto/16 :goto_d7

    .line 151
    :cond_4c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6
    :try_end_50
    .catch Ljava/lang/SecurityException; {:try_start_1e .. :try_end_50} :catch_f3
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_50} :catch_e6

    const/4 v7, 0x3

    const/16 v10, 0x40

    if-le v6, v10, :cond_5c

    move v3, v7

    move v11, v8

    move v13, v11

    move v14, v13

    const/4 v12, -0x1

    goto/16 :goto_d7

    .line 152
    :cond_5c
    :try_start_5c
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10
    :try_end_60
    .catch Ljava/lang/SecurityException; {:try_start_5c .. :try_end_60} :catch_e3
    .catch Ljava/lang/RuntimeException; {:try_start_5c .. :try_end_60} :catch_e0

    move v0, v8

    move v11, v0

    move v13, v11

    move v14, v13

    const/4 v12, -0x1

    const/4 v15, -0x1

    :goto_66
    :try_start_66
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_d6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v3, v16

    check-cast v3, Landroid/media/session/MediaController;
    :try_end_74
    .catch Ljava/lang/SecurityException; {:try_start_66 .. :try_end_74} :catch_de
    .catch Ljava/lang/RuntimeException; {:try_start_66 .. :try_end_74} :catch_dc

    .line 155
    if-nez v3, :cond_79

    move-object/from16 v16, v5

    goto :goto_7d

    :cond_79
    :try_start_79
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v16

    .line 156
    :goto_7d
    if-nez v16, :cond_86

    const/16 v0, 0x9

    move/from16 v17, v15

    move v15, v11

    move v11, v0

    goto :goto_92

    .line 157
    :cond_86
    invoke-virtual/range {v16 .. v16}, Landroid/media/session/PlaybackState;->getState()I

    move-result v15
    :try_end_8a
    .catch Ljava/lang/RuntimeException; {:try_start_79 .. :try_end_8a} :catch_d2
    .catch Ljava/lang/SecurityException; {:try_start_79 .. :try_end_8a} :catch_de

    if-ne v15, v7, :cond_8e

    add-int/lit8 v11, v11, 0x1

    :cond_8e
    move/from16 v17, v15

    move v15, v11

    move v11, v0

    .line 160
    :goto_92
    nop

    .line 161
    :try_start_93
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_99
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_c5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v4, v18

    check-cast v4, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v7, v4, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    if-ne v7, v3, :cond_c3

    .line 162
    add-int/lit8 v13, v13, 0x1

    .line 163
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_c1

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    iget-object v3, v4, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v0, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_b9
    .catchall {:try_start_93 .. :try_end_b9} :catchall_cb

    if-eqz v0, :cond_c1

    if-eqz v16, :cond_c1

    move v0, v9

    move/from16 v12, v17

    goto :goto_c6

    .line 166
    :cond_c1
    move v0, v9

    goto :goto_c6

    .line 161
    :cond_c3
    const/4 v7, 0x3

    goto :goto_99

    :cond_c5
    move v0, v8

    .line 166
    :goto_c6
    if-nez v0, :cond_cc

    add-int/lit8 v14, v14, 0x1

    goto :goto_cc

    .line 167
    :catchall_cb
    move-exception v0

    :cond_cc
    :goto_cc
    nop

    .line 168
    move v0, v11

    move v11, v15

    move/from16 v15, v17

    goto :goto_d4

    :catch_d2
    move-exception v0

    const/4 v0, 0x2

    .line 169
    :goto_d4
    const/4 v7, 0x3

    goto :goto_66

    .line 152
    :cond_d6
    move v3, v0

    .line 172
    :goto_d7
    move/from16 v20, v3

    move/from16 v21, v6

    goto :goto_fd

    :catch_dc
    move-exception v0

    goto :goto_ec

    .line 171
    :catch_de
    move-exception v0

    goto :goto_f9

    .line 172
    :catch_e0
    move-exception v0

    move v11, v8

    goto :goto_e9

    .line 171
    :catch_e3
    move-exception v0

    move v11, v8

    goto :goto_f6

    .line 172
    :catch_e6
    move-exception v0

    move v6, v8

    move v11, v6

    :goto_e9
    move v13, v11

    move v14, v13

    const/4 v12, -0x1

    :goto_ec
    move/from16 v21, v6

    move v6, v11

    move v15, v14

    const/16 v20, 0x2

    goto :goto_ff

    .line 171
    :catch_f3
    move-exception v0

    move v6, v8

    move v11, v6

    :goto_f6
    move v13, v11

    move v14, v13

    const/4 v12, -0x1

    .line 172
    :goto_f9
    move/from16 v21, v6

    move/from16 v20, v9

    :goto_fd
    move v6, v11

    move v15, v14

    :goto_ff
    move v14, v13

    move v13, v12

    .line 173
    if-nez v2, :cond_106

    const-wide/16 v3, 0x0

    goto :goto_108

    :cond_106
    :try_start_106
    iget-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    :goto_108
    move-wide v10, v3

    .line 174
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    if-nez v0, :cond_10f

    const/4 v12, -0x1

    goto :goto_116

    :cond_10f
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    move v12, v4

    .line 173
    :goto_116
    invoke-static/range {v10 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->arbitration(JIIII)V
    :try_end_119
    .catchall {:try_start_106 .. :try_end_119} :catchall_11a

    goto :goto_11b

    .line 175
    :catchall_11a
    move-exception v0

    :goto_11b
    nop

    .line 176
    new-instance v19, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-static/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v25

    const/16 v26, 0x2

    const/16 v23, 0x0

    const/16 v24, 0x0

    move/from16 v22, v6

    invoke-direct/range {v19 .. v26}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 177
    move-object/from16 v0, v19

    move/from16 v10, v20

    if-gtz v6, :cond_16f

    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v3, :cond_13c

    if-eqz v10, :cond_13c

    move/from16 v5, v21

    goto :goto_171

    .line 183
    :cond_13c
    if-eqz p2, :cond_154

    if-eqz v10, :cond_154

    .line 184
    iput-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    add-int/lit8 v4, v10, 0x40

    move/from16 v3, p1

    move/from16 v7, p2

    move/from16 v5, v21

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V

    invoke-direct {v1, v10, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    return v8

    .line 183
    :cond_154
    move/from16 v3, p1

    .line 188
    if-eqz v10, :cond_15d

    const/16 v2, 0x13

    invoke-direct {v1, v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 189
    :cond_15d
    iput-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    add-int/lit8 v4, v10, 0x60

    move/from16 v7, p2

    move-object/from16 v2, p3

    move/from16 v5, v21

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V

    return v9

    .line 177
    :cond_16f
    move/from16 v5, v21

    .line 179
    :goto_171
    iput-boolean v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    .line 180
    add-int/lit8 v4, v10, 0x20

    move/from16 v3, p1

    move/from16 v7, p2

    move-object/from16 v2, p3

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V

    .line 181
    const/16 v2, 0xe

    invoke-direct {v1, v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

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

    .line 415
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

    .line 416
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    .line 417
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

    .line 418
    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_34
    .catchall {:try_start_b .. :try_end_34} :catchall_36

    .line 419
    monitor-exit p0

    return-void

    .line 414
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

    .line 129
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 130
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

    .line 131
    return-void
.end method

.method packagesChanged(Ljava/lang/String;)V
    .registers 5

    .line 133
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 134
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    .line 135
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

    .line 136
    :cond_24
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 137
    return-void
.end method

.method permits(Landroid/media/session/MediaController;)Z
    .registers 6

    .line 119
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 120
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4e

    if-nez p1, :cond_d

    goto :goto_4e

    .line 121
    :cond_d
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v0

    .line 122
    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    if-eqz v2, :cond_1a

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_3c

    :cond_1a
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-eqz v2, :cond_3c

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    .line 123
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    .line 124
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3c

    const/4 p1, 0x1

    goto :goto_3d

    :cond_3c
    move p1, v1

    .line 125
    :goto_3d
    if-nez p1, :cond_4d

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v3, :cond_46

    goto :goto_4a

    :cond_46
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_4a
    invoke-direct {p0, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 126
    :cond_4d
    return p1

    .line 120
    :cond_4e
    :goto_4e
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
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_3b} :catch_116
    .catchall {:try_start_20 .. :try_end_3b} :catchall_114

    .line 110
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
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v7, :cond_76

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iget-object v9, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v7, v9}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_76

    .line 91
    iput-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v1, 0x11

    invoke-direct {p0, v1, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_66
    .catch Ljava/lang/RuntimeException; {:try_start_4b .. :try_end_66} :catch_116
    .catchall {:try_start_4b .. :try_end_66} :catchall_114

    .line 110
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_6d

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_6d
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 91
    return-void

    .line 93
    :cond_76
    :try_start_76
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v7

    .line 94
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 95
    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-eqz v11, :cond_ee

    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v12, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v12, v12, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v11, v12}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_ee

    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eq v11, v7, :cond_93

    goto :goto_ee

    .line 99
    :cond_93
    iget-wide v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingAt:J

    sub-long/2addr v9, v11

    cmp-long v7, v9, v1

    if-gez v7, :cond_ad

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V
    :try_end_9d
    .catch Ljava/lang/RuntimeException; {:try_start_76 .. :try_end_9d} :catch_116
    .catchall {:try_start_76 .. :try_end_9d} :catchall_114

    .line 110
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_a4

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_a4
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 99
    return-void

    .line 100
    :cond_ad
    :try_start_ad
    iget-object v1, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-static {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;)Z

    move-result v1

    if-eqz v1, :cond_e9

    .line 102
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v1, :cond_d4

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iget-object v2, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d4

    .line 103
    iput-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    const/16 v2, 0x24

    invoke-static {v2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 105
    :cond_d4
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 106
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v1, 0xc

    invoke-direct {p0, v1, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_e9
    .catch Ljava/lang/RuntimeException; {:try_start_ad .. :try_end_e9} :catch_116
    .catchall {:try_start_ad .. :try_end_e9} :catchall_114

    .line 110
    :cond_e9
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_12c

    goto :goto_129

    .line 96
    :cond_ee
    :goto_ee
    :try_start_ee
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingAt:J

    .line 97
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v7, 0xb

    invoke-direct {p0, v7, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V
    :try_end_104
    .catch Ljava/lang/RuntimeException; {:try_start_ee .. :try_end_104} :catch_116
    .catchall {:try_start_ee .. :try_end_104} :catchall_114

    .line 110
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_10b

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_10b
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 97
    return-void

    .line 110
    :catchall_114
    move-exception v0

    goto :goto_135

    .line 108
    :catch_116
    move-exception v0

    .line 109
    :try_start_117
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_125
    .catchall {:try_start_117 .. :try_end_125} :catchall_114

    .line 110
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_12c

    :goto_129
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_12c
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 111
    return-void

    .line 110
    :goto_135
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v1, :cond_13c

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_13c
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

    if-eqz v0, :cond_116

    if-eqz p1, :cond_116

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_116

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    .line 40
    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    goto/16 :goto_116

    .line 41
    :cond_24
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationSeed:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 42
    :cond_2d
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

    :try_start_3c
    invoke-direct {p0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(ZZ)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    .line 48
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object v3

    .line 49
    if-eqz v3, :cond_d0

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->identity()Z

    move-result v4

    if-eqz v4, :cond_d0

    iget-object v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    iget-object v5, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d0

    iget v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    iget v5, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    if-ne v4, v5, :cond_d0

    iget-wide v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    iget-wide v6, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_d0

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->installed:J

    iget-wide v5, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->installed:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_d0

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    .line 50
    invoke-virtual {v3, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v3

    if-nez v3, :cond_78

    goto :goto_d0

    .line 51
    :cond_78
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 52
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result v3

    if-eqz v3, :cond_ae

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v3, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v3
    :try_end_8a
    .catchall {:try_start_3c .. :try_end_8a} :catchall_f3

    if-nez v3, :cond_8d

    goto :goto_ae

    .line 53
    :cond_8d
    nop

    .line 55
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_94
    :goto_94
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ac

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_94

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_94

    .line 56
    :cond_ac
    nop

    .line 53
    return v2

    .line 55
    :cond_ae
    :goto_ae
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b4
    :goto_b4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_cc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b4

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b4

    .line 56
    :cond_cc
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 52
    return v1

    .line 50
    :cond_d0
    :goto_d0
    nop

    .line 55
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d7
    :goto_d7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ef

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d7

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d7

    .line 56
    :cond_ef
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 50
    return v1

    .line 55
    :catchall_f3
    move-exception v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_fa
    :goto_fa
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_112

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_fa

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->continuationAdded:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_fa

    .line 56
    :cond_112
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 57
    throw v1

    .line 40
    :cond_116
    :goto_116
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
