.class final Lcom/hozonauto/netahome/dockcard/media/LyricFrame;
.super Ljava/lang/Object;
.source "LyricFrame.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;
    }
.end annotation


# static fields
.field static final ACCEPTED:I = 0x0

.field static final CLEAR:I = 0x9

.field static final CLOCK:I = 0x35

.field static final CLOSED:I = 0x1

.field static final DETACHED:I = 0xe

.field static final DISPOSED:I = 0x10

.field static final DOCUMENT:I = 0x34

.field static final DRAW:I = 0x38

.field static final DRAWN:I = 0xb

.field static final FAILED:I = 0xd

.field static final FIELDS:[Ljava/lang/String;

.field static final GEOMETRY:I = 0x6

.field static final HIDDEN:I = 0x5

.field static final HOST:I = 0x36

.field static final INDEX:I = 0x4

.field static final INVALID_CLOCK:I = 0x8

.field static final INVALID_IDENTITY:I = 0x7

.field static final LYRIC:I = 0x1

.field static final NONE:I = 0x0

.field static final NO_DOCUMENT:I = 0x3

.field static final PRELUDE:I = 0x4

.field static final PREVIEW:I = 0xc

.field static final READY:I = 0x2

.field static final REST:I = 0x2

.field static final STATUS:I = 0x3

.field static final SUBMIT:I = 0x37

.field static final SUBMITTED:I = 0xa

.field static final WINDOW:I = 0xf


# instance fields
.field private accepted:Z

.field private age:J

.field private budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

.field private closed:Z

.field continuous:Z

.field final document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field private final lastCause:[I

.field private final lastIndex:[I

.field private final lastKind:[I

.field private final lastRevision:[J

.field private lyricDrawn:Z

.field private lyricHiddenCause:I

.field private lyricSubmitted:Z

.field private final observed:[Z

.field final owner:Ljava/lang/Object;

.field private position:J

.field private previousAt:J

.field private previousPosition:J

.field private previousSpeed:F

.field private raw:J

.field private readyClock:Z

.field retired:Z

.field final selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private sequence:J

.field private speed:I

.field final trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

.field private wasPlaying:Z


# direct methods
.method static constructor <clinit>()V
    .registers 20

    .line 101
    const-string v18, "frame_suppressed"

    const-string v19, "frame_seq"

    const-string v1, "document_seq"

    const-string v2, "view_revision"

    const-string v3, "frame_kind"

    const-string v4, "frame_cause"

    const-string v5, "raw_position_ms"

    const-string v6, "projected_position_ms"

    const-string v7, "sample_age_ms"

    const-string v8, "speed_bucket"

    const-string v9, "row_index"

    const-string v10, "row_count"

    const-string v11, "row_time_ms"

    const-string v12, "previous_time_ms"

    const-string v13, "next_time_ms"

    const-string v14, "row_empty"

    const-string v15, "previous_text_index"

    const-string v16, "next_text_index"

    const-string v17, "transition"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->FIELDS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 8

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->raw:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->position:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->age:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousPosition:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousAt:J

    .line 29
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lyricHiddenCause:I

    .line 35
    const/4 v0, 0x4

    new-array v1, v0, [J

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastRevision:[J

    .line 36
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastCause:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastKind:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastIndex:[I

    .line 37
    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->observed:[Z

    .line 41
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->owner:Ljava/lang/Object;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 42
    return-void
.end method

.method static fields([J)Ljava/lang/String;
    .registers 6

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 115
    const/4 v1, 0x0

    :goto_6
    array-length v2, p0

    if-ge v1, v2, :cond_25

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->FIELDS:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-wide v3, p0, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 116
    :cond_25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static valid([J)Z
    .registers 13

    .line 106
    const/4 v0, 0x0

    if-eqz p0, :cond_bd

    array-length v1, p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->FIELDS:[Ljava/lang/String;

    array-length v2, v2

    if-eq v1, v2, :cond_b

    goto/16 :goto_bd

    .line 107
    :cond_b
    move v1, v0

    :goto_c
    array-length v2, p0

    if-ge v1, v2, :cond_1b

    aget-wide v2, p0, v1

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-gez v2, :cond_18

    return v0

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 108
    :cond_1b
    aget-wide v1, p0, v0

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-ltz v1, :cond_bc

    const/4 v1, 0x1

    aget-wide v5, p0, v1

    cmp-long v2, v5, v3

    if-ltz v2, :cond_bc

    const/4 v2, 0x2

    aget-wide v5, p0, v2

    cmp-long v5, v5, v3

    if-ltz v5, :cond_bc

    aget-wide v5, p0, v2

    const-wide/16 v7, 0x4

    cmp-long v2, v5, v7

    if-gtz v2, :cond_bc

    const/4 v2, 0x3

    aget-wide v5, p0, v2

    cmp-long v5, v5, v3

    if-ltz v5, :cond_bc

    aget-wide v5, p0, v2

    const-wide/16 v7, 0x10

    cmp-long v2, v5, v7

    if-gtz v2, :cond_bc

    const/4 v2, 0x7

    aget-wide v5, p0, v2

    cmp-long v5, v5, v3

    if-ltz v5, :cond_bc

    aget-wide v5, p0, v2

    const-wide/16 v7, 0x6

    cmp-long v2, v5, v7

    if-gtz v2, :cond_bc

    const/16 v2, 0x8

    aget-wide v5, p0, v2

    const-wide/16 v7, 0x400

    cmp-long v5, v5, v7

    if-gez v5, :cond_bc

    const/16 v5, 0x9

    aget-wide v9, p0, v5

    cmp-long v6, v9, v3

    if-ltz v6, :cond_bc

    aget-wide v9, p0, v5

    cmp-long v6, v9, v7

    if-gtz v6, :cond_bc

    const/16 v6, 0xd

    aget-wide v7, p0, v6

    cmp-long v7, v7, v3

    if-ltz v7, :cond_bc

    aget-wide v6, p0, v6

    const-wide/16 v8, 0x1

    cmp-long v6, v6, v8

    if-gtz v6, :cond_bc

    const/16 v6, 0xe

    aget-wide v6, p0, v6

    aget-wide v10, p0, v5

    cmp-long v6, v6, v10

    if-gez v6, :cond_bc

    const/16 v6, 0xf

    aget-wide v6, p0, v6

    aget-wide v10, p0, v5

    cmp-long v6, v6, v10

    if-gez v6, :cond_bc

    const/16 v6, 0x10

    aget-wide v10, p0, v6

    cmp-long v7, v10, v3

    if-ltz v7, :cond_bc

    aget-wide v6, p0, v6

    cmp-long v6, v6, v8

    if-gtz v6, :cond_bc

    const/16 v6, 0x11

    aget-wide v6, p0, v6

    cmp-long v6, v6, v3

    if-ltz v6, :cond_bc

    const/16 v6, 0x12

    aget-wide v6, p0, v6

    cmp-long v3, v6, v3

    if-gtz v3, :cond_b2

    goto :goto_bc

    .line 111
    :cond_b2
    aget-wide v2, p0, v2

    aget-wide v4, p0, v5

    cmp-long p0, v2, v4

    if-gez p0, :cond_bb

    move v0, v1

    :cond_bb
    return v0

    .line 110
    :cond_bc
    :goto_bc
    return v0

    .line 106
    :cond_bd
    :goto_bd
    return v0
.end method


# virtual methods
.method budget(Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;)V
    .registers 2

    .line 38
    if-eqz p1, :cond_4

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    :cond_4
    return-void
.end method

.method clock(JJJFZ)V
    .registers 31

    .line 48
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 49
    iget-boolean v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->wasPlaying:Z

    const/4 v14, 0x0

    if-eqz v11, :cond_8b

    if-eqz v8, :cond_8b

    iget-object v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v11, :cond_8b

    iget-object v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->serial()J

    move-result-wide v15

    const-wide/16 v17, 0x0

    cmp-long v11, v15, v17

    if-lez v11, :cond_8b

    cmp-long v11, v3, v17

    if-ltz v11, :cond_8b

    cmp-long v11, v1, v17

    if-ltz v11, :cond_8b

    cmp-long v11, v5, v17

    if-ltz v11, :cond_8b

    cmpl-float v11, v7, v14

    if-lez v11, :cond_8b

    .line 50
    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v11

    if-nez v11, :cond_88

    invoke-static {v7}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v11

    if-nez v11, :cond_88

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousPosition:J

    cmp-long v12, v12, v17

    if-ltz v12, :cond_88

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousAt:J

    cmp-long v12, v12, v17

    if-ltz v12, :cond_88

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousAt:J

    cmp-long v12, v9, v12

    if-ltz v12, :cond_88

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousPosition:J

    cmp-long v12, v3, v12

    if-ltz v12, :cond_88

    iget v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousSpeed:F

    cmpl-float v12, v7, v12

    if-nez v12, :cond_88

    long-to-double v12, v3

    move-wide/from16 v17, v12

    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousPosition:J

    long-to-double v11, v11

    move v13, v14

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousAt:J

    sub-long v14, v9, v14

    long-to-double v14, v14

    move/from16 v19, v13

    iget v13, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousSpeed:F

    move-wide/from16 v20, v11

    float-to-double v11, v13

    mul-double/2addr v14, v11

    add-double v11, v20, v14

    sub-double v12, v17, v11

    .line 53
    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    const-wide v13, 0x406f400000000000L    # 250.0

    cmpg-double v11, v11, v13

    if-gtz v11, :cond_8d

    const/4 v11, 0x1

    goto :goto_8e

    .line 50
    :cond_88
    move/from16 v19, v14

    goto :goto_8d

    .line 49
    :cond_8b
    move/from16 v19, v14

    .line 53
    :cond_8d
    :goto_8d
    const/4 v11, 0x0

    :goto_8e
    iput-boolean v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->continuous:Z

    .line 54
    iput-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->raw:J

    iput-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->position:J

    iput-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->age:J

    .line 55
    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_c6

    invoke-static {v7}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-nez v1, :cond_c6

    .line 56
    cmpl-float v1, v7, v19

    if-nez v1, :cond_a8

    const/4 v12, 0x0

    goto :goto_c7

    :cond_a8
    cmpg-float v1, v7, v19

    if-gez v1, :cond_ae

    const/4 v12, 0x1

    goto :goto_c7

    :cond_ae
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, v7, v1

    if-gez v2, :cond_b6

    const/4 v12, 0x2

    goto :goto_c7

    :cond_b6
    cmpl-float v1, v7, v1

    if-nez v1, :cond_bc

    const/4 v12, 0x3

    goto :goto_c7

    :cond_bc
    const/high16 v1, 0x40800000    # 4.0f

    cmpg-float v1, v7, v1

    if-gtz v1, :cond_c4

    const/4 v12, 0x4

    goto :goto_c7

    :cond_c4
    const/4 v12, 0x5

    goto :goto_c7

    :cond_c6
    const/4 v12, 0x6

    :goto_c7
    iput v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->speed:I

    .line 57
    iput-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousPosition:J

    iput-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousAt:J

    iput v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousSpeed:F

    iput-boolean v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->wasPlaying:Z

    .line 58
    return-void
.end method

.method event(IIIJIZ)V
    .registers 53

    .line 62
    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p6

    :try_start_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 63
    const/16 v9, 0x34

    const/16 v10, 0x38

    const/4 v13, 0x2

    const-wide/16 v14, 0x0

    const-wide v16, 0x7fffffffffffffffL

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v0, v9, :cond_37

    .line 64
    if-nez v2, :cond_27

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->accepted:Z

    if-eqz v5, :cond_25

    return-void

    :cond_25
    iput-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->accepted:Z

    .line 65
    :cond_27
    if-ne v2, v8, :cond_33

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->closed:Z

    if-eqz v5, :cond_2e

    return-void

    :cond_2e
    iput-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->closed:Z

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    :cond_33
    const-wide/16 v18, 0x1

    goto/16 :goto_cd

    .line 69
    :cond_37
    const-wide/16 v18, 0x1

    const/16 v11, 0x35

    if-ne v0, v11, :cond_46

    if-ne v2, v13, :cond_46

    iget-boolean v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->readyClock:Z

    if-eqz v11, :cond_44

    return-void

    :cond_44
    iput-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->readyClock:Z

    .line 70
    :cond_46
    add-int/lit8 v11, v0, -0x35

    .line 71
    if-ltz v11, :cond_25f

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->observed:[Z

    array-length v12, v12

    if-lt v11, v12, :cond_51

    goto/16 :goto_25f

    .line 72
    :cond_51
    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->observed:[Z

    aget-boolean v12, v12, v11

    if-eqz v12, :cond_72

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastRevision:[J

    aget-wide v20, v12, v11

    cmp-long v12, v20, p4

    if-nez v12, :cond_72

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastCause:[I

    aget v12, v12, v11

    if-ne v12, v2, :cond_72

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastKind:[I

    aget v12, v12, v11

    if-ne v12, v3, :cond_72

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastIndex:[I

    aget v12, v12, v11

    if-ne v12, v4, :cond_72

    .line 73
    return-void

    .line 74
    :cond_72
    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->observed:[Z

    aput-boolean v8, v12, v11

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastRevision:[J

    aput-wide p4, v12, v11

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastCause:[I

    aput v2, v12, v11

    .line 75
    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastKind:[I

    aput v3, v12, v11

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastIndex:[I

    aput v4, v12, v11

    .line 76
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget-wide v11, v11, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->at:J

    cmp-long v11, v11, v14

    if-ltz v11, :cond_a2

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget-wide v11, v11, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->at:J

    cmp-long v11, v5, v11

    if-ltz v11, :cond_a2

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget-wide v11, v11, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->at:J

    sub-long v11, v5, v11

    const-wide/16 v20, 0x3e8

    cmp-long v11, v11, v20

    if-ltz v11, :cond_aa

    :cond_a2
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iput-wide v5, v11, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->at:J

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iput v7, v5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->emitted:I

    .line 78
    :cond_aa
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->emitted:I

    if-ne v0, v10, :cond_b2

    move v6, v13

    goto :goto_b3

    :cond_b2
    move v6, v8

    :goto_b3
    if-lt v5, v6, :cond_c6

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->suppressed:J

    cmp-long v0, v2, v16

    if-gez v0, :cond_c5

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->suppressed:J

    add-long v2, v2, v18

    iput-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->suppressed:J

    :cond_c5
    return-void

    .line 79
    :cond_c6
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget v6, v5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->emitted:I

    add-int/2addr v6, v8

    iput v6, v5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->emitted:I

    .line 81
    :goto_cd
    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->sequence:J

    cmp-long v5, v5, v16

    if-gez v5, :cond_d9

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->sequence:J

    add-long v5, v5, v18

    iput-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->sequence:J

    .line 82
    :cond_d9
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v5, :cond_df

    move v5, v7

    goto :goto_e9

    :cond_df
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    .line 83
    :goto_e9
    if-ltz v4, :cond_ef

    if-ge v4, v5, :cond_ef

    move v6, v8

    goto :goto_f0

    :cond_ef
    move v6, v7

    .line 84
    :goto_f0
    const/4 v11, -0x1

    if-eqz v6, :cond_fa

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v12, v4, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->neighbor(II)I

    move-result v12

    goto :goto_fb

    :cond_fa
    move v12, v11

    :goto_fb
    if-eqz v6, :cond_103

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v11, v4, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->neighbor(II)I

    move-result v11

    .line 85
    :cond_103
    move/from16 v16, v7

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v7, :cond_10c

    move-wide/from16 v20, v14

    goto :goto_112

    :cond_10c
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v7}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->serial()J

    move-result-wide v20

    :goto_112
    int-to-long v14, v3

    move v3, v13

    move-wide/from16 v35, v14

    int-to-long v13, v2

    move v15, v8

    iget-wide v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->raw:J

    move-wide/from16 v24, v8

    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->position:J

    move/from16 v17, v11

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->age:J

    move/from16 v26, v3

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->speed:I

    move-wide/from16 v28, v10

    int-to-long v9, v3

    move v3, v6

    move-wide/from16 v30, v7

    int-to-long v6, v4

    move-wide/from16 v32, v6

    int-to-long v5, v5

    .line 86
    if-eqz v3, :cond_139

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v11, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v37

    goto :goto_13b

    :cond_139
    const-wide/16 v37, -0x1

    :goto_13b
    if-eqz v3, :cond_146

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    add-int/lit8 v7, v4, -0x1

    invoke-virtual {v11, v7}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v7

    goto :goto_148

    :cond_146
    const-wide/16 v7, -0x1

    :goto_148
    if-eqz v3, :cond_155

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move/from16 v34, v15

    add-int/lit8 v15, v4, 0x1

    invoke-virtual {v11, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v39

    goto :goto_159

    :cond_155
    move/from16 v34, v15

    const-wide/16 v39, -0x1

    .line 87
    :goto_159
    if-eqz v3, :cond_170

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_170

    move-wide/from16 v3, v18

    goto :goto_172

    :cond_170
    const-wide/16 v3, 0x0

    :goto_172
    int-to-long v11, v12

    move-wide/from16 v41, v3

    move/from16 v15, v17

    int-to-long v3, v15

    if-eqz p7, :cond_17b

    goto :goto_17d

    :cond_17b
    const-wide/16 v18, 0x0

    :goto_17d
    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    move-wide/from16 v43, v3

    iget-wide v3, v15, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->suppressed:J

    move-wide/from16 p6, v3

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->sequence:J

    const/16 v15, 0x13

    new-array v15, v15, [J

    aput-wide v20, v15, v16

    aput-wide p4, v15, v34

    aput-wide v35, v15, v26

    const/16 v17, 0x3

    aput-wide v13, v15, v17

    const/16 v17, 0x4

    aput-wide v24, v15, v17

    const/16 v17, 0x5

    aput-wide v30, v15, v17

    const/16 v17, 0x6

    aput-wide v28, v15, v17

    const/16 v17, 0x7

    aput-wide v9, v15, v17

    const/16 v9, 0x8

    aput-wide v32, v15, v9

    const/16 v9, 0x9

    aput-wide v5, v15, v9

    const/16 v5, 0xa

    aput-wide v37, v15, v5

    const/16 v6, 0xb

    aput-wide v7, v15, v6

    const/16 v6, 0xc

    aput-wide v39, v15, v6

    const/16 v6, 0xd

    aput-wide v41, v15, v6

    const/16 v7, 0xe

    aput-wide v11, v15, v7

    const/16 v7, 0xf

    aput-wide v43, v15, v7

    const/16 v8, 0x10

    aput-wide v18, v15, v8

    const/16 v8, 0x11

    aput-wide p6, v15, v8

    const/16 v8, 0x12

    aput-wide v3, v15, v8

    .line 88
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v3, v15}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricFrame(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[J)V

    .line 89
    const/16 v3, 0x36

    const/16 v4, 0x37

    const/16 v8, 0x34

    if-eq v0, v8, :cond_1fc

    if-ne v0, v4, :cond_1e6

    if-ne v2, v5, :cond_1e6

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lyricSubmitted:Z

    if-eqz v5, :cond_1fc

    :cond_1e6
    const/16 v9, 0x38

    if-ne v0, v9, :cond_1ee

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lyricDrawn:Z

    if-eqz v5, :cond_1fc

    :cond_1ee
    if-ne v0, v3, :cond_1f9

    move/from16 v5, v26

    if-eq v2, v5, :cond_1f9

    iget v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lyricHiddenCause:I

    if-eq v2, v5, :cond_1f9

    goto :goto_1fc

    :cond_1f9
    move/from16 v5, v16

    goto :goto_1fe

    :cond_1fc
    :goto_1fc
    move/from16 v5, v34

    .line 91
    :goto_1fe
    if-eqz v5, :cond_261

    .line 92
    if-ne v0, v4, :cond_207

    move/from16 v15, v34

    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lyricSubmitted:Z

    goto :goto_209

    :cond_207
    move/from16 v15, v34

    .line 93
    :goto_209
    const/16 v9, 0x38

    if-ne v0, v9, :cond_20f

    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lyricDrawn:Z

    .line 94
    :cond_20f
    if-ne v0, v3, :cond_213

    iput v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lyricHiddenCause:I

    .line 95
    :cond_213
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v4, :cond_21c

    const-wide/16 v4, 0x0

    goto :goto_220

    :cond_21c
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v4, v4, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    :goto_220
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-nez v8, :cond_227

    move/from16 v25, v16

    goto :goto_22d

    :cond_227
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v8, v8, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->lyricAttempt:I

    move/from16 v25, v8

    .line 96
    :goto_22d
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-nez v8, :cond_234

    move/from16 v26, v16

    goto :goto_23a

    :cond_234
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v8, v8, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->lyricProvider:I

    move/from16 v26, v8

    :goto_23a
    if-ne v2, v6, :cond_23f

    move/from16 v28, v7

    goto :goto_241

    :cond_23f
    move/from16 v28, v16

    .line 97
    :goto_241
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v2, :cond_248

    const-wide/16 v29, 0x0

    goto :goto_250

    :cond_248
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->serial()J

    move-result-wide v6

    move-wide/from16 v29, v6

    :goto_250
    int-to-long v6, v0

    .line 95
    const/16 v27, 0x9

    move-object/from16 v22, v3

    move-wide/from16 v23, v4

    move-wide/from16 v31, v6

    move-wide/from16 v33, v13

    invoke-static/range {v22 .. v36}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V
    :try_end_25e
    .catchall {:try_start_a .. :try_end_25e} :catchall_260

    goto :goto_261

    .line 71
    :cond_25f
    :goto_25f
    return-void

    .line 99
    :catchall_260
    move-exception v0

    :cond_261
    :goto_261
    nop

    .line 100
    return-void
.end method

.method matches(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 5

    .line 44
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v0, p1, :cond_25

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->owner:Ljava/lang/Object;

    if-ne v0, p2, :cond_25

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne p2, p3, :cond_25

    if-nez p1, :cond_1b

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 45
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p2

    if-ne p1, p2, :cond_25

    goto :goto_23

    :cond_1b
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p1

    if-eqz p1, :cond_25

    :goto_23
    const/4 p1, 0x1

    goto :goto_26

    :cond_25
    const/4 p1, 0x0

    .line 44
    :goto_26
    return p1
.end method

.method retire(J)V
    .registers 12

    .line 25
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    .line 26
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_15

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/16 v2, 0x34

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v1, p0

    move-wide v5, p1

    invoke-virtual/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 27
    :cond_15
    return-void
.end method

.method stopMotion()V
    .registers 2

    .line 59
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->continuous:Z

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->wasPlaying:Z

    return-void
.end method
