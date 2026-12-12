.class public final Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;
.super Ljava/lang/Object;
.source "PlaybackFollowDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;,
        Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;,
        Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;
    }
.end annotation


# static fields
.field public static final CALLBACK:I = 0x1

.field public static final CARD_ENTER:I = 0x6

.field public static final CARD_RETURN:I = 0x7

.field private static final ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final IDS:Ljava/util/concurrent/atomic/AtomicLong;

.field public static final INITIAL:I = 0x9

.field public static final LYRIC_GATE:I = 0x2

.field public static final PUBLICATION_ENTER:I = 0x3

.field public static final PUBLICATION_RETURN:I = 0x4

.field public static final RECONCILE:I = 0x8

.field public static final RUNTIME_SINK:I = 0x5


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static lane()Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;
    .registers 3

    .line 31
    :try_start_0
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;-><init>(J)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-object v0

    :catchall_a
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method public static link(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;JJII)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;
    .registers 16

    .line 33
    const-wide/16 v7, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move v5, p5

    move v6, p6

    invoke-static/range {v0 .. v8}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->link(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;JJIIJ)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object p0

    return-object p0
.end method

.method public static link(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;JJIIJ)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;
    .registers 20

    .line 36
    :try_start_0
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    if-nez p0, :cond_7

    const-wide/16 v1, 0x0

    goto :goto_9

    :cond_7
    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->id:J

    :goto_9
    move-wide v3, p1

    move-wide v5, p3

    move/from16 v7, p5

    move/from16 v8, p6

    move-wide/from16 v9, p7

    invoke-direct/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;-><init>(JJJIIJ)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object v0

    .line 37
    :catchall_15
    move-exception v0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static next()J
    .registers 5

    .line 29
    const-wide/16 v0, 0x0

    :try_start_2
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v2
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_e

    cmp-long v4, v2, v0

    if-lez v4, :cond_d

    move-wide v0, v2

    :cond_d
    return-wide v0

    :catchall_e
    move-exception v2

    return-wide v0
.end method

.method public static record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJI)V
    .registers 46

    .line 70
    move-object/from16 v3, p3

    if-nez v3, :cond_7

    const-wide/16 v0, 0x0

    goto :goto_9

    :cond_7
    iget-wide v0, v3, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->trackEpoch:J

    :goto_9
    move-wide/from16 v22, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v6, p6

    move-wide/from16 v7, p7

    move-wide/from16 v9, p9

    move-wide/from16 v11, p11

    move/from16 v13, p13

    move/from16 v14, p14

    move-wide/from16 v15, p15

    move-wide/from16 v17, p17

    move-wide/from16 v19, p19

    move/from16 v21, p21

    invoke-static/range {v0 .. v23}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJIJ)V

    .line 71
    return-void
.end method

.method public static record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJIJ)V
    .registers 40

    .line 77
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-wide/from16 v4, p9

    move/from16 v6, p13

    if-eqz v1, :cond_1de

    if-eqz v0, :cond_1de

    const/4 v7, 0x1

    if-lt v2, v7, :cond_1de

    const/16 v8, 0x9

    if-le v2, v8, :cond_19

    goto/16 :goto_1de

    .line 78
    :cond_19
    :try_start_19
    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;

    invoke-direct {v8}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;-><init>()V

    iget-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->id:J

    iput-wide v9, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->lane:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v9

    iput-wide v9, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->event:J

    iput v2, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->phase:I

    move-wide/from16 v9, p4

    iput-wide v9, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->sample:J

    .line 79
    iget v9, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iput v9, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->sourceSlot:I

    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iput-wide v9, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->selection:J

    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iput-wide v9, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->connection:J

    .line 80
    move-wide/from16 v9, p22

    iput-wide v9, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->track:J

    .line 81
    const-wide/16 v9, 0x0

    cmp-long v11, p7, v9

    if-gez v11, :cond_49

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    goto :goto_4b

    :cond_49
    move-wide/from16 v11, p7

    :goto_4b
    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->now:J

    iput-wide v4, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->duration:J

    move-wide/from16 v11, p11

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->await:J

    .line 82
    iput v6, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->gate:I

    move/from16 v11, p14

    iput v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->flags:I

    move-wide/from16 v11, p15

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->desktop:J

    move-wide/from16 v11, p17

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->card:J

    move-wide/from16 v11, p19

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->observation:J

    move/from16 v11, p21

    iput v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->origin:I

    .line 83
    if-eqz v3, :cond_7f

    iget-wide v11, v3, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->inputSeq:J

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->input:J

    iget-wide v11, v3, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->publicationSeq:J

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->publication:J

    iget-wide v11, v3, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->browserLane:J

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->browser:J

    .line 84
    iget v11, v3, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->route:I

    iput v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->route:I

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->inputSource:I

    iput v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->source:I

    .line 85
    :cond_7f
    if-eqz p6, :cond_a5

    iput v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->present:I

    invoke-virtual/range {p6 .. p6}, Landroid/media/session/PlaybackState;->getState()I

    move-result v3

    iput v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->kind:I

    invoke-virtual/range {p6 .. p6}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v11

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->position:J

    .line 86
    invoke-virtual/range {p6 .. p6}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v11

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->update:J

    invoke-virtual/range {p6 .. p6}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    iput v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->speedBits:I

    invoke-virtual/range {p6 .. p6}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v11

    iput-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->actions:J

    .line 88
    :cond_a5
    const/4 v3, 0x2

    if-ne v2, v3, :cond_164

    if-gt v6, v3, :cond_164

    .line 89
    if-nez p6, :cond_b1

    iget v6, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/2addr v6, v7

    iput v6, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    .line 90
    :cond_b1
    cmp-long v6, v4, v9

    if-gtz v6, :cond_ba

    iget v6, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/2addr v6, v3

    iput v6, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    .line 91
    :cond_ba
    const-wide/32 v6, 0x7fffffff

    cmp-long v6, v4, v6

    if-lez v6, :cond_c7

    iget v6, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit8 v6, v6, 0x4

    iput v6, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    .line 92
    :cond_c7
    if-eqz p6, :cond_161

    .line 93
    iget v6, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->speedBits:I

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 94
    iget-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->position:J

    cmp-long v7, v11, v9

    if-gez v7, :cond_db

    iget v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit8 v7, v7, 0x8

    iput v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    :cond_db
    iget-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->position:J

    cmp-long v7, v11, v4

    if-lez v7, :cond_e7

    iget v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit8 v7, v7, 0x10

    iput v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    .line 95
    :cond_e7
    iget-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->update:J

    cmp-long v7, v11, v9

    if-gtz v7, :cond_f3

    iget v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit8 v7, v7, 0x20

    iput v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    :cond_f3
    iget-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->update:J

    iget-wide v13, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->now:J

    cmp-long v7, v11, v13

    if-lez v7, :cond_101

    iget v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit8 v7, v7, 0x40

    iput v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    .line 96
    :cond_101
    iget v7, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->kind:I

    const/4 v11, 0x3

    if-ne v7, v11, :cond_123

    iget-wide v12, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->position:J

    long-to-double v12, v12

    iget-wide v14, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->now:J

    move-wide/from16 p4, v9

    iget-wide v9, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->update:J

    sub-long/2addr v14, v9

    long-to-double v9, v14

    float-to-double v14, v6

    mul-double/2addr v9, v14

    add-double/2addr v12, v9

    const-wide/16 v9, 0x1388

    add-long/2addr v4, v9

    long-to-double v4, v4

    cmpl-double v4, v12, v4

    if-lez v4, :cond_125

    iget v4, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit16 v4, v4, 0x80

    iput v4, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    goto :goto_125

    :cond_123
    move-wide/from16 p4, v9

    .line 97
    :cond_125
    :goto_125
    iget v4, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->kind:I

    if-eq v4, v3, :cond_133

    iget v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->kind:I

    if-eq v3, v11, :cond_133

    iget v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit16 v3, v3, 0x100

    iput v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    .line 98
    :cond_133
    invoke-static {v6}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_13f

    iget v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit16 v3, v3, 0x200

    iput v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    :cond_13f
    invoke-static {v6}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v3

    if-eqz v3, :cond_14b

    iget v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit16 v3, v3, 0x400

    iput v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    .line 99
    :cond_14b
    iget v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->kind:I

    if-ne v3, v11, :cond_166

    const/4 v3, 0x0

    cmpl-float v3, v6, v3

    if-lez v3, :cond_15a

    const/high16 v3, 0x40800000    # 4.0f

    cmpg-float v3, v6, v3

    if-lez v3, :cond_166

    :cond_15a
    iget v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    or-int/lit16 v3, v3, 0x800

    iput v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->mask:I

    goto :goto_166

    .line 92
    :cond_161
    move-wide/from16 p4, v9

    goto :goto_166

    .line 88
    :cond_164
    move-wide/from16 p4, v9

    .line 102
    :cond_166
    :goto_166
    monitor-enter p0
    :try_end_167
    .catchall {:try_start_19 .. :try_end_167} :catchall_1d4

    .line 103
    :try_start_167
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->attempts:[J

    aget-wide v3, v3, v2

    const-wide v5, 0x7fffffffffffffffL

    cmp-long v3, v3, v5

    const-wide/16 v9, 0x1

    if-gez v3, :cond_17d

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->attempts:[J

    aget-wide v11, v3, v2

    add-long/2addr v11, v9

    aput-wide v11, v3, v2

    .line 104
    :cond_17d
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->last:[Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;

    aget-object v3, v3, v2

    invoke-virtual {v8, v3}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->sameKind(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;)Z

    move-result v3

    if-eqz v3, :cond_1ae

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->at:[J

    aget-wide v3, v3, v2

    cmp-long v3, v3, p4

    if-eqz v3, :cond_1ae

    iget-wide v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->now:J

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->at:[J

    aget-wide v11, v7, v2

    sub-long/2addr v3, v11

    const-wide/32 v11, 0xea60

    cmp-long v3, v3, v11

    if-gez v3, :cond_1ae

    .line 105
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->suppressed:[J

    aget-wide v3, v0, v2

    cmp-long v0, v3, v5

    if-gez v0, :cond_1ac

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->suppressed:[J

    aget-wide v3, v0, v2

    add-long/2addr v3, v9

    aput-wide v3, v0, v2

    :cond_1ac
    monitor-exit p0

    return-void

    .line 107
    :cond_1ae
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->attempts:[J

    aget-wide v3, v3, v2

    iput-wide v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->attempt:J

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->suppressed:[J

    aget-wide v3, v3, v2

    iput-wide v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->suppressed:J

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    iput-wide v3, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->errors:J

    .line 108
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->last:[Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;

    aput-object v8, v3, v2

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->at:[J

    iget-wide v4, v8, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->now:J

    aput-wide v4, v3, v2

    .line 109
    monitor-exit p0
    :try_end_1cd
    .catchall {:try_start_167 .. :try_end_1cd} :catchall_1d1

    .line 110
    :try_start_1cd
    invoke-static {v0, v8}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->follow(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;)V
    :try_end_1d0
    .catchall {:try_start_1cd .. :try_end_1d0} :catchall_1d4

    goto :goto_1dc

    .line 109
    :catchall_1d1
    move-exception v0

    :try_start_1d2
    monitor-exit p0
    :try_end_1d3
    .catchall {:try_start_1d2 .. :try_end_1d3} :catchall_1d1

    :try_start_1d3
    throw v0
    :try_end_1d4
    .catchall {:try_start_1d3 .. :try_end_1d4} :catchall_1d4

    .line 111
    :catchall_1d4
    move-exception v0

    :try_start_1d5
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_1da
    .catchall {:try_start_1d5 .. :try_end_1da} :catchall_1db

    goto :goto_1dc

    :catchall_1db
    move-exception v0

    :goto_1dc
    nop

    .line 112
    return-void

    .line 77
    :cond_1de
    :goto_1de
    return-void
.end method

.method public static trace(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 1

    .line 40
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    :catchall_5
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method
