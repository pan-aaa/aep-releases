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

    .line 89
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

    .line 38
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
    const/4 v0, 0x4

    new-array v1, v0, [J

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastRevision:[J

    .line 34
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastCause:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastKind:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastIndex:[I

    .line 35
    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->observed:[Z

    .line 39
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->owner:Ljava/lang/Object;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 40
    return-void
.end method

.method static fields([J)Ljava/lang/String;
    .registers 6

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 103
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

    .line 104
    :cond_25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static valid([J)Z
    .registers 13

    .line 94
    const/4 v0, 0x0

    if-eqz p0, :cond_bd

    array-length v1, p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->FIELDS:[Ljava/lang/String;

    array-length v2, v2

    if-eq v1, v2, :cond_b

    goto/16 :goto_bd

    .line 95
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

    .line 96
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

    .line 99
    :cond_b2
    aget-wide v2, p0, v2

    aget-wide v4, p0, v5

    cmp-long p0, v2, v4

    if-gez p0, :cond_bb

    move v0, v1

    :cond_bb
    return v0

    .line 98
    :cond_bc
    :goto_bc
    return v0

    .line 94
    :cond_bd
    :goto_bd
    return v0
.end method


# virtual methods
.method budget(Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;)V
    .registers 2

    .line 36
    if-eqz p1, :cond_4

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    :cond_4
    return-void
.end method

.method clock(JJJFZ)V
    .registers 31

    .line 46
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 47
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

    .line 48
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

    .line 51
    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    const-wide v13, 0x406f400000000000L    # 250.0

    cmpg-double v11, v11, v13

    if-gtz v11, :cond_8d

    const/4 v11, 0x1

    goto :goto_8e

    .line 48
    :cond_88
    move/from16 v19, v14

    goto :goto_8d

    .line 47
    :cond_8b
    move/from16 v19, v14

    .line 51
    :cond_8d
    :goto_8d
    const/4 v11, 0x0

    :goto_8e
    iput-boolean v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->continuous:Z

    .line 52
    iput-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->raw:J

    iput-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->position:J

    iput-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->age:J

    .line 53
    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_c6

    invoke-static {v7}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-nez v1, :cond_c6

    .line 54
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

    .line 55
    iput-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousPosition:J

    iput-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousAt:J

    iput v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->previousSpeed:F

    iput-boolean v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->wasPlaying:Z

    .line 56
    return-void
.end method

.method event(IIIJIZ)V
    .registers 47

    .line 60
    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p6

    :try_start_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 61
    const/16 v7, 0x34

    const/4 v10, 0x2

    const/4 v13, 0x0

    const-wide/16 v14, 0x1

    const-wide v16, 0x7fffffffffffffffL

    const/4 v8, 0x1

    if-ne v0, v7, :cond_36

    .line 62
    if-nez v2, :cond_25

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->accepted:Z

    if-eqz v5, :cond_23

    return-void

    :cond_23
    iput-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->accepted:Z

    .line 63
    :cond_25
    if-ne v2, v8, :cond_31

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->closed:Z

    if-eqz v5, :cond_2c

    return-void

    :cond_2c
    iput-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->closed:Z

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    :cond_31
    move v9, v10

    const-wide/16 v18, 0x0

    goto/16 :goto_ce

    .line 67
    :cond_36
    const/16 v7, 0x35

    if-ne v0, v7, :cond_43

    if-ne v2, v10, :cond_43

    iget-boolean v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->readyClock:Z

    if-eqz v7, :cond_41

    return-void

    :cond_41
    iput-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->readyClock:Z

    .line 68
    :cond_43
    add-int/lit8 v7, v0, -0x35

    .line 69
    if-ltz v7, :cond_1c7

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->observed:[Z

    array-length v9, v9

    if-lt v7, v9, :cond_4e

    goto/16 :goto_1c7

    .line 70
    :cond_4e
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->observed:[Z

    aget-boolean v9, v9, v7

    if-eqz v9, :cond_6f

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastRevision:[J

    aget-wide v18, v9, v7

    cmp-long v9, v18, p4

    if-nez v9, :cond_6f

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastCause:[I

    aget v9, v9, v7

    if-ne v9, v2, :cond_6f

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastKind:[I

    aget v9, v9, v7

    if-ne v9, v3, :cond_6f

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastIndex:[I

    aget v9, v9, v7

    if-ne v9, v4, :cond_6f

    .line 71
    return-void

    .line 72
    :cond_6f
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->observed:[Z

    aput-boolean v8, v9, v7

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastRevision:[J

    aput-wide p4, v9, v7

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastCause:[I

    aput v2, v9, v7

    .line 73
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastKind:[I

    aput v3, v9, v7

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->lastIndex:[I

    aput v4, v9, v7

    .line 74
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    move v9, v10

    const-wide/16 v18, 0x0

    iget-wide v10, v7, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->at:J

    cmp-long v7, v10, v18

    if-ltz v7, :cond_a2

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget-wide v10, v7, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->at:J

    cmp-long v7, v5, v10

    if-ltz v7, :cond_a2

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget-wide v10, v7, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->at:J

    sub-long v10, v5, v10

    const-wide/16 v20, 0x3e8

    cmp-long v7, v10, v20

    if-ltz v7, :cond_aa

    :cond_a2
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iput-wide v5, v7, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->at:J

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iput v13, v5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->emitted:I

    .line 76
    :cond_aa
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->emitted:I

    const/16 v6, 0x38

    if-ne v0, v6, :cond_b4

    move v6, v9

    goto :goto_b5

    :cond_b4
    move v6, v8

    :goto_b5
    if-lt v5, v6, :cond_c7

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->suppressed:J

    cmp-long v0, v2, v16

    if-gez v0, :cond_c6

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->suppressed:J

    add-long/2addr v2, v14

    iput-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->suppressed:J

    :cond_c6
    return-void

    .line 77
    :cond_c7
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    iget v6, v5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->emitted:I

    add-int/2addr v6, v8

    iput v6, v5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->emitted:I

    .line 79
    :goto_ce
    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->sequence:J

    cmp-long v5, v5, v16

    if-gez v5, :cond_d9

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->sequence:J

    add-long/2addr v5, v14

    iput-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->sequence:J

    .line 80
    :cond_d9
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v5, :cond_df

    move v5, v13

    goto :goto_e9

    :cond_df
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    .line 81
    :goto_e9
    if-ltz v4, :cond_ef

    if-ge v4, v5, :cond_ef

    move v6, v8

    goto :goto_f0

    :cond_ef
    move v6, v13

    .line 82
    :goto_f0
    const/4 v7, -0x1

    if-eqz v6, :cond_fa

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v10, v4, v7}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->neighbor(II)I

    move-result v10

    goto :goto_fb

    :cond_fa
    move v10, v7

    :goto_fb
    if-eqz v6, :cond_103

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v7, v4, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->neighbor(II)I

    move-result v7

    .line 83
    :cond_103
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v11, :cond_10a

    move-wide/from16 v11, v18

    goto :goto_110

    :cond_10a
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->serial()J

    move-result-wide v11

    :goto_110
    move/from16 v16, v8

    move/from16 v17, v9

    int-to-long v8, v3

    int-to-long v2, v2

    move/from16 v20, v13

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->raw:J

    move-wide/from16 p2, v2

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->position:J

    move-wide/from16 v23, v2

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->age:J

    iget v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->speed:I

    move-wide/from16 v25, v2

    int-to-long v2, v15

    move-wide/from16 v27, v2

    int-to-long v2, v4

    move-wide/from16 v29, v2

    int-to-long v2, v5

    .line 84
    const-wide/16 v31, -0x1

    if-eqz v6, :cond_138

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v5, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v33

    goto :goto_13a

    :cond_138
    move-wide/from16 v33, v31

    :goto_13a
    if-eqz v6, :cond_145

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    add-int/lit8 v15, v4, -0x1

    invoke-virtual {v5, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v35

    goto :goto_147

    :cond_145
    move-wide/from16 v35, v31

    :goto_147
    if-eqz v6, :cond_151

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    add-int/lit8 v15, v4, 0x1

    invoke-virtual {v5, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v31

    .line 85
    :cond_151
    if-eqz v6, :cond_168

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_168

    const-wide/16 v4, 0x1

    goto :goto_16a

    :cond_168
    move-wide/from16 v4, v18

    :goto_16a
    move-wide/from16 v37, v2

    int-to-long v2, v10

    int-to-long v6, v7

    if-eqz p7, :cond_172

    const-wide/16 v18, 0x1

    :cond_172
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    move-wide/from16 v21, v2

    iget-wide v2, v10, Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;->suppressed:J

    move-wide/from16 p6, v2

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->sequence:J

    const/16 v10, 0x13

    new-array v10, v10, [J

    aput-wide v11, v10, v20

    aput-wide p4, v10, v16

    aput-wide v8, v10, v17

    const/4 v8, 0x3

    aput-wide p2, v10, v8

    const/4 v8, 0x4

    aput-wide v13, v10, v8

    const/4 v8, 0x5

    aput-wide v23, v10, v8

    const/4 v8, 0x6

    aput-wide v25, v10, v8

    const/4 v8, 0x7

    aput-wide v27, v10, v8

    const/16 v8, 0x8

    aput-wide v29, v10, v8

    const/16 v8, 0x9

    aput-wide v37, v10, v8

    const/16 v8, 0xa

    aput-wide v33, v10, v8

    const/16 v8, 0xb

    aput-wide v35, v10, v8

    const/16 v8, 0xc

    aput-wide v31, v10, v8

    const/16 v8, 0xd

    aput-wide v4, v10, v8

    const/16 v4, 0xe

    aput-wide v21, v10, v4

    const/16 v4, 0xf

    aput-wide v6, v10, v4

    const/16 v4, 0x10

    aput-wide v18, v10, v4

    const/16 v4, 0x11

    aput-wide p6, v10, v4

    const/16 v4, 0x12

    aput-wide v2, v10, v4

    .line 86
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v2, v10}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricFrame(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[J)V
    :try_end_1c6
    .catchall {:try_start_a .. :try_end_1c6} :catchall_1c8

    goto :goto_1c9

    .line 69
    :cond_1c7
    :goto_1c7
    return-void

    .line 87
    :catchall_1c8
    move-exception v0

    :goto_1c9
    nop

    .line 88
    return-void
.end method

.method matches(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 5

    .line 42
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

    .line 43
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

    .line 42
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

    .line 57
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->continuous:Z

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->wasPlaying:Z

    return-void
.end method
