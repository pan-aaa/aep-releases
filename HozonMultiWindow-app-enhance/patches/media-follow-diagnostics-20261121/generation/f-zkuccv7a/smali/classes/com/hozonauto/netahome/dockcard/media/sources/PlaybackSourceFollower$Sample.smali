.class final Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
.super Ljava/lang/Object;
.source "PlaybackSourceFollower.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Sample"
.end annotation


# instance fields
.field final candidateMonoMs:J

.field final candidateOrigin:I

.field final candidateStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final candidateWallMs:J

.field final count:I

.field final entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field final nullIndex:I

.field final nullMonoMs:J

.field final nullOrigin:I

.field final nullSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final nullSource:I

.field final nullUid:I

.field final nullUpdated:J

.field final only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

.field final playing:I

.field final reason:I

.field final routeAt:J

.field final routeCatalog:I

.field final routeExternal:I

.field final routeJoined:I

.field final routeSequence:J

.field final routeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final routeUid:I

.field final tokens:I


# direct methods
.method constructor <init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 16

    .line 351
    const/4 v7, 0x0

    const/4 v8, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;II)V

    .line 352
    return-void
.end method

.method constructor <init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V
    .registers 22

    .line 359
    const/4 v11, -0x1

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    move-object v0, p0

    move v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v12, p7

    invoke-direct/range {v0 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;IIIIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 360
    return-void
.end method

.method constructor <init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;II)V
    .registers 21

    .line 355
    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v9, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;IIIII)V

    .line 356
    return-void
.end method

.method constructor <init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;IIIII)V
    .registers 26

    .line 363
    const/4 v12, 0x1

    const/4 v13, 0x0

    move-object v0, p0

    move v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-direct/range {v0 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;IIIIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 364
    return-void
.end method

.method private constructor <init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;IIIIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    .registers 24

    .line 366
    move-object/from16 v0, p13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 367
    nop

    .line 368
    const/4 v2, 0x0

    const-wide/16 v3, -0x1

    if-eqz v0, :cond_14

    .line 369
    iget v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateOrigin:I

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateWallMs:J

    .line 370
    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateMonoMs:J

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    goto :goto_29

    .line 372
    :cond_14
    :try_start_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_14 .. :try_end_20} :catchall_23

    .line 373
    move/from16 v5, p12

    goto :goto_29

    :catchall_23
    move-exception v0

    move/from16 v5, p12

    move-object v0, v2

    move-wide v6, v3

    move-wide v8, v6

    .line 374
    :goto_29
    iput v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateOrigin:I

    iput-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateWallMs:J

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateMonoMs:J

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 375
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->tokens:I

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-object/from16 p2, p6

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    .line 376
    const-wide/16 p2, 0x0

    const/4 p4, 0x7

    if-ne p1, p4, :cond_49

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v5

    goto :goto_4a

    :cond_49
    move-wide v5, p2

    :goto_4a
    iput-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeSequence:J

    .line 377
    if-ne p1, p4, :cond_53

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    goto :goto_54

    :cond_53
    move-wide v5, v3

    :goto_54
    iput-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeAt:J

    .line 378
    if-ne p1, p4, :cond_5d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    goto :goto_5e

    :cond_5d
    move-object p1, v2

    :goto_5e
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 379
    const/4 p1, -0x1

    if-nez p5, :cond_65

    move p4, p1

    goto :goto_67

    :cond_65
    iget p4, p5, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    :goto_67
    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeUid:I

    move/from16 p4, p9

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeCatalog:I

    move/from16 p4, p10

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeExternal:I

    move/from16 p4, p11

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->routeJoined:I

    .line 380
    nop

    .line 381
    nop

    .line 382
    const/4 p4, 0x0

    if-eqz p7, :cond_9c

    .line 383
    :try_start_7a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    .line 384
    iget p1, p5, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    iget-wide v3, p5, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    .line 385
    iget-object v0, p5, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 386
    if-eqz v0, :cond_96

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_96

    iget p4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I
    :try_end_96
    .catchall {:try_start_7a .. :try_end_96} :catchall_99

    .line 387
    :cond_96
    move/from16 v0, p7

    goto :goto_9e

    :catchall_99
    move-exception v0

    move v0, p4

    goto :goto_9e

    .line 382
    :cond_9c
    move/from16 v0, p7

    .line 388
    :goto_9e
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullOrigin:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullSource:I

    move/from16 p4, p8

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullIndex:I

    .line 389
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullUid:I

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullUpdated:J

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullMonoMs:J

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 390
    return-void
.end method


# virtual methods
.method withReason(I)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
    .registers 16

    .line 391
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->tokens:I

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    const/4 v11, -0x1

    iget v12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->candidateOrigin:I

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    move-object v13, p0

    move v1, p1

    invoke-direct/range {v0 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;IIIIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    return-object v0
.end method
