.class final Lcom/hozonauto/multiwindow/collection/NavSnapshot;
.super Ljava/lang/Object;
.source "NavSnapshot.java"


# static fields
.field decisionC0:F

.field decisionCalls:I

.field decisionCoefficientPath:Ljava/lang/String;

.field decisionEnvironment:Ljava/lang/Object;

.field decisionId:I

.field decisionIdStatus:I

.field decisionOutputMatches:Z

.field decisionOutputObserved:Z

.field decisionResult:Ljava/lang/String;

.field decisionSelectionObserved:Z

.field decisionSlot:I

.field decisionState:I

.field static final BUILD_REVISION:Ljava/lang/String; = "V2.0.4-collection-1"

.field private static final LANE:[Ljava/lang/String;

.field static final MAX_BYTES:I = 0x4000

.field private static final XYZ:[Ljava/lang/String;


# instance fields
.field final callbackMs:J

.field context:Ljava/lang/String;

.field diagnosticWorkerToken:J

.field finishMs:J

.field gateEpoch:J

.field final generation:J

.field final input:Ljava/lang/String;

.field inputValid:Z

.field output:Ljava/lang/String;

.field outputMs:J

.field outputValid:Z

.field override:Ljava/lang/String;

.field sendMs:J

.field sendReturned:Z

.field final sequence:J

.field final sourceAdvanced:Z

.field final sourceTime:Ljava/lang/Long;

.field final wallMs:J

.field workerInputMatched:Z

.field workerMs:J

.field workerOverlap:Z

.field workerReturned:Z


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .line 10
    const-string v12, "lane_end_X"

    const-string v13, "lane_end_Y"

    const-string v0, "lane_state"

    const-string v1, "lane_color"

    const-string v2, "lane_type"

    const-string v3, "lane_ID"

    const-string v4, "lane_equation_C0"

    const-string v5, "lane_equation_C1"

    const-string v6, "lane_equation_C2"

    const-string v7, "lane_equation_C3"

    const-string v8, "laneWidth"

    const-string v9, "laneLineWidth"

    const-string v10, "lane_start_X"

    const-string v11, "lane_start_Y"

    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->LANE:[Ljava/lang/String;

    .line 13
    const-string v0, "posCoordLoca_Y"

    const-string v1, "posCoordLoca_Z"

    const-string v2, "posCoordLoca_X"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->XYZ:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;JJZ)V
    .registers 13

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    .line 26
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionSlot:I

    .line 30
    const-string v0, "not_observed"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCoefficientPath:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionResult:Ljava/lang/String;

    .line 31
    const-string v0, "null"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->output:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->context:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->override:Ljava/lang/String;

    .line 34
    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    iput-wide p4, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sequence:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->callbackMs:J

    .line 35
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->wallMs:J

    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime(Ljava/lang/Object;)Ljava/lang/Long;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime:Ljava/lang/Long;

    iput-boolean p6, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceAdvanced:Z

    .line 36
    const/16 v4, 0xaf0

    const/4 v5, 0x0

    const-string v2, "laneData"

    const/16 v3, 0x8

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->group(Ljava/lang/Object;Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p1

    .line 37
    const/16 v4, 0xc80

    const/4 v5, 0x1

    const-string v2, "decisionInfo"

    const/16 v3, 0x40

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->group(Ljava/lang/Object;Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p2

    .line 38
    const/16 v4, 0x898

    const/4 v5, 0x2

    const-string v2, "dynamicSRData"

    const/16 v3, 0x10

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->group(Ljava/lang/Object;Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p3

    .line 39
    const/16 v4, 0x4b0

    const/4 v5, 0x3

    const-string v2, "staticSRData"

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->group(Ljava/lang/Object;Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p4

    .line 40
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "{\"lanes\":"

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, ",\"decision\":"

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"dynamic\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"static\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->input:Ljava/lang/String;

    .line 42
    return-void
.end method

.method private static appendCells(Ljava/lang/StringBuilder;Ljava/lang/Object;[Ljava/lang/String;)V
    .registers 8

    .line 107
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    .line 108
    array-length v1, p2

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_23

    aget-object v3, p2, v2

    .line 109
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-eq v4, v0, :cond_15

    const/16 v4, 0x2c

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 110
    :cond_15
    invoke-static {p1, v3}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 112
    :cond_23
    return-void
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 51
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 52
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_10} :catch_11

    return-object p0

    .line 53
    :catch_11
    move-exception p0

    return-object v0
.end method

.method private group(Ljava/lang/Object;Ljava/lang/String;III)Ljava/lang/String;
    .registers 22

    .line 62
    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p5

    invoke-static/range {p1 .. p2}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "data"

    invoke-static {v3, v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 63
    if-eqz v3, :cond_13f

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->isArray()Z

    move-result v5

    if-nez v5, :cond_1e

    goto/16 :goto_13f

    .line 67
    :cond_1e
    invoke-static {v3}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v5

    .line 68
    new-instance v6, Ljava/lang/StringBuilder;

    const/16 v7, 0x400

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 69
    nop

    .line 70
    const/4 v7, 0x1

    move v10, v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_32
    move/from16 v11, p3

    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-ge v8, v12, :cond_f3

    .line 71
    invoke-static {v3, v8}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v12

    .line 72
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    .line 73
    const/16 v14, 0x2c

    if-eqz v9, :cond_49

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 74
    :cond_49
    const/16 v15, 0x5b

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 75
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v15

    .line 76
    if-nez v2, :cond_5a

    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->LANE:[Ljava/lang/String;

    invoke-static {v6, v12, v14}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->appendCells(Ljava/lang/StringBuilder;Ljava/lang/Object;[Ljava/lang/String;)V

    goto :goto_ce

    .line 77
    :cond_5a
    if-ne v2, v7, :cond_62

    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->XYZ:[Ljava/lang/String;

    invoke-static {v6, v12, v14}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->appendCells(Ljava/lang/StringBuilder;Ljava/lang/Object;[Ljava/lang/String;)V

    goto :goto_ce

    .line 79
    :cond_62
    const-string v7, "id"

    invoke-static {v12, v7}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 80
    const-string v4, "type"

    invoke-static {v12, v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 81
    const-string v4, "localPose"

    invoke-static {v12, v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    sget-object v7, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->XYZ:[Ljava/lang/String;

    invoke-static {v6, v4, v7}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->appendCells(Ljava/lang/StringBuilder;Ljava/lang/Object;[Ljava/lang/String;)V

    .line 82
    const/4 v4, 0x2

    if-ne v2, v4, :cond_ce

    .line 83
    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 84
    const-string v4, "obSize"

    invoke-static {v12, v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v7, "obSize_width"

    const-string v14, "obSize_height"

    const-string v2, "obSize_length"

    filled-new-array {v2, v7, v14}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v4, v2}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->appendCells(Ljava/lang/StringBuilder;Ljava/lang/Object;[Ljava/lang/String;)V

    .line 86
    const/16 v2, 0x2c

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "heading"

    invoke-static {v12, v7}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 87
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "isHighlight"

    invoke-static {v12, v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    :cond_ce
    :goto_ce
    const-string v2, "null"

    invoke-virtual {v6, v2, v15}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v2

    if-ltz v2, :cond_d7

    const/4 v10, 0x0

    .line 91
    :cond_d7
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    sub-int/2addr v2, v15

    .line 93
    add-int/2addr v2, v13

    add-int/lit8 v2, v2, 0x4

    if-le v2, v1, :cond_e5

    .line 94
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 95
    goto :goto_f3

    .line 97
    :cond_e5
    const/16 v2, 0x5d

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 98
    add-int/lit8 v9, v9, 0x1

    .line 70
    add-int/lit8 v8, v8, 0x1

    move/from16 v2, p5

    const/4 v7, 0x1

    goto/16 :goto_32

    .line 100
    :cond_f3
    :goto_f3
    if-nez p5, :cond_fc

    if-eqz v10, :cond_f9

    if-eq v9, v5, :cond_fc

    :cond_f9
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    .line 101
    :cond_fc
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"present\":true,\"count\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"recorded\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"truncated\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sub-int/2addr v5, v9

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"finite_complete\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"rows\":["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 64
    :cond_13f
    :goto_13f
    if-nez p5, :cond_144

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    .line 65
    :cond_144
    const-string v1, "{\"present\":false,\"count\":null,\"rows\":[]}"

    return-object v1
.end method

.method private static length(Ljava/lang/Object;)I
    .registers 2

    .line 156
    if-eqz p0, :cond_11

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result p0

    goto :goto_12

    :cond_11
    const/4 p0, -0x1

    :goto_12
    return p0
.end method

.method static number(Ljava/lang/Object;)Ljava/lang/String;
    .registers 5

    .line 115
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 116
    :cond_9
    instance-of v0, p0, Ljava/lang/Number;

    const-string v1, "null"

    if-nez v0, :cond_10

    return-object v1

    .line 117
    :cond_10
    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    .line 118
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_29

    invoke-static {v2, v3}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_29

    .line 119
    :cond_24
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 118
    :cond_29
    :goto_29
    return-object v1
.end method

.method static sourceTime(Ljava/lang/Object;)Ljava/lang/Long;
    .registers 2

    .line 39
    const-string v0, "timestamp"

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 40
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_d

    check-cast p0, Ljava/lang/Long;

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return-object p0
.end method

.method static staticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 57
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_d} :catch_e

    return-object p0

    .line 58
    :catch_e
    move-exception p0

    return-object v0
.end method


# virtual methods
.method encode(Ljava/lang/String;JJJJJJ)Ljava/lang/String;
    .registers 16

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"schema_version\":1,\"revision\":\"V2.0.4-collection-1\",\"session\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\",\"seq\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sequence:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"generation\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"wall_ms\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->wallMs:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"callback_ms\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->callbackMs:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"worker_ms\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerMs:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"output_ms\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputMs:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"send_ms\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sendMs:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"finish_ms\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->finishMs:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"queued_ms\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p12, p13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"source_time\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime:Ljava/lang/Long;

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"source_time_unit\":\"unknown\",\"source_advanced\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceAdvanced:Z

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"input_atomic\":false,\"association\":\"runnable_token\",\"input_valid\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"worker_input_matched\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"gate_epoch\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide p12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->gateEpoch:J

    invoke-virtual {p1, p12, p13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"worker_overlap\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"valid\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 211
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->valid()Z

    move-result p12

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"send_returned\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sendReturned:Z

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"worker_returned\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerReturned:Z

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p12, ",\"unity_ack\":null,\"rendered\":\"unknown\",\"dropped\":"

    invoke-virtual {p1, p12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"failures\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"previous_write_complete_ms\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p10, p11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"input\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->input:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"output\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->output:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"previous_write_seq\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p6, p7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"previous_write_start_ms\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p8, p9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"state\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->context:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",\"nnp_override\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->override:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "}\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 218
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 p3, 0x4000

    if-gt p2, p3, :cond_167

    .line 219
    iget-wide p4, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->diagnosticWorkerToken:J

    const/4 p2, 0x1

    invoke-static {p1, p3, p4, p5, p2}, Lcom/hozonauto/multiwindow/collection/NavCollector;->appendDiagnostics(Ljava/lang/String;IJZ)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->appendDecision(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 218
    :cond_167
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "sample_budget"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method output(Ljava/lang/Object;)V
    .registers 19

    .line 123
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "n_x"

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "n_y"

    invoke-static {v1, v3}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "n_z"

    invoke-static {v1, v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 124
    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->length(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v3}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->length(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->length(Ljava/lang/Object;)I

    move-result v6

    .line 125
    const/16 v7, 0x40

    const/4 v8, 0x0

    if-lez v4, :cond_2f

    if-ne v4, v5, :cond_2f

    if-ne v4, v6, :cond_2f

    if-gt v4, v7, :cond_2f

    const/4 v9, 0x1

    goto :goto_30

    :cond_2f
    move v9, v8

    :goto_30
    iput-boolean v9, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    .line 126
    new-instance v9, Ljava/lang/StringBuilder;

    const/16 v10, 0x800

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 127
    nop

    .line 128
    move v10, v8

    move v11, v10

    :goto_3c
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v4, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v8, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v7, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-ge v10, v12, :cond_b5

    .line 129
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    .line 130
    const/16 v13, 0x2c

    if-eqz v11, :cond_59

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 131
    :cond_59
    const/16 v14, 0x5b

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 132
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v14

    .line 133
    invoke-static {v2, v10}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v15

    invoke-static {v15}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v15

    .line 134
    invoke-static {v3, v10}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v1, v10}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v13

    invoke-static {v13}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    const-string v7, "null"

    invoke-virtual {v9, v7, v14}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v7

    if-ltz v7, :cond_97

    iput-boolean v8, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    .line 136
    :cond_97
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    sub-int/2addr v7, v14

    .line 137
    add-int/2addr v7, v12

    add-int/lit8 v7, v7, 0x4

    const/16 v13, 0xdac

    if-le v7, v13, :cond_a9

    .line 138
    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 139
    iput-boolean v8, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    .line 140
    goto :goto_b5

    .line 142
    :cond_a9
    const/16 v7, 0x5d

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 143
    add-int/lit8 v11, v11, 0x1

    .line 128
    add-int/lit8 v10, v10, 0x1

    const/16 v7, 0x40

    goto :goto_3c

    .line 145
    :cond_b5
    :goto_b5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"lengths\":["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "],\"recorded\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"valid\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"rows\":["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->output:Ljava/lang/String;

    .line 147
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputMs:J

    .line 148
    nop

    .line 149
    const-string v13, "sAdasAlwaysOn"

    const-string v14, "sNamingMode"

    const-string v9, "sPilotState"

    const-string v10, "sNnpState"

    const-string v11, "sLccBandOn"

    const-string v12, "sNnpIconOn"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/String;

    move-result-object v1

    .line 150
    new-instance v2, Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{\"atomic\":false,\"observed_ms\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputMs:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 151
    nop

    :goto_134
    const/4 v3, 0x6

    if-ge v8, v3, :cond_159

    aget-object v3, v1, v8

    const-string v4, ",\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "com.hozonauto.multiwindow.roadtest.RoadTestReceiver"

    invoke-static {v5, v3}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->staticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_134

    .line 152
    :cond_159
    const-string v1, ",\"observations\":"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateSnapshot()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x7d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->context:Ljava/lang/String;

    .line 153
    return-void
.end method

.method valid()Z
    .registers 2

    .line 160
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime:Ljava/lang/Long;

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceAdvanced:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sendReturned:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerReturned:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    if-nez v0, :cond_1e

    const/4 v0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    return v0
.end method

.method verifyWorkerInput(Ljava/lang/Object;)V
    .registers 9

    .line 44
    new-instance v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sequence:J

    iget-boolean v6, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceAdvanced:Z

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;-><init>(Ljava/lang/Object;JJZ)V

    .line 45
    iget-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime:Ljava/lang/Long;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_28

    iget-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime:Ljava/lang/Long;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime:Ljava/lang/Long;

    invoke-virtual {p1, v3}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    iget-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->input:Ljava/lang/String;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->input:Ljava/lang/String;

    .line 46
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    move p1, v1

    goto :goto_29

    :cond_28
    move p1, v2

    :goto_29
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    .line 47
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    if-eqz v0, :cond_36

    goto :goto_37

    :cond_36
    move v1, v2

    :goto_37
    and-int/2addr p1, v1

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    .line 48
    return-void
.end method

.method private appendDecision(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 191
    const-string v0, "}\n"

    :try_start_2
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionJson()Ljava/lang/String;

    move-result-object v1

    .line 192
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ",\"selection\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 194
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x300

    if-gt v1, v3, :cond_56

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v1, v3

    const/16 v3, 0x4000

    if-gt v1, v3, :cond_56

    .line 195
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_35

    goto :goto_56

    .line 196
    :cond_35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_55
    .catchall {:try_start_2 .. :try_end_55} :catchall_57

    return-object p1

    .line 195
    :cond_56
    :goto_56
    return-object p1

    .line 197
    :catchall_57
    move-exception v0

    return-object p1
.end method

.method decisionJson()Ljava/lang/String;
    .registers 10

    .line 170
    iget v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    .line 171
    :goto_9
    if-eqz v0, :cond_15

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionSelectionObserved:Z

    if-eqz v3, :cond_15

    iget v3, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionSlot:I

    if-ltz v3, :cond_15

    move v3, v2

    goto :goto_16

    :cond_15
    move v3, v1

    .line 172
    :goto_16
    iget v4, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    if-le v4, v2, :cond_1d

    const-string v4, "multiple_calls"

    goto :goto_26

    :cond_1d
    iget v4, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    if-nez v4, :cond_24

    const-string v4, "hook_not_observed"

    goto :goto_26

    :cond_24
    const-string v4, "observed"

    .line 173
    :goto_26
    const/4 v5, 0x3

    if-nez v0, :cond_2c

    const-string v6, "unavailable"

    goto :goto_4b

    :cond_2c
    iget-boolean v6, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionSelectionObserved:Z

    if-nez v6, :cond_33

    const-string v6, "scan_not_observed"

    goto :goto_4b

    .line 174
    :cond_33
    iget v6, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionIdStatus:I

    if-ne v6, v5, :cond_3a

    const-string v6, "observed_non_atomic"

    goto :goto_4b

    :cond_3a
    iget v6, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionIdStatus:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_42

    const-string v6, "out_of_range"

    goto :goto_4b

    .line 175
    :cond_42
    iget v6, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionIdStatus:I

    if-ne v6, v2, :cond_49

    const-string v6, "field_null"

    goto :goto_4b

    :cond_49
    const-string v6, "no_selected_slot"

    .line 176
    :goto_4b
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "{\"availability\":\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "\",\"scan_observed\":"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v0, :cond_68

    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionSelectionObserved:Z

    if-eqz v7, :cond_68

    move v7, v2

    goto :goto_69

    :cond_68
    move v7, v1

    :goto_69
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ",\"calls_capped_2\":"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v7, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ",\"rule\":\"state_eq_1_min_signed_c0\",\"slot\":"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 178
    const-string v7, "null"

    if-eqz v3, :cond_8a

    iget v8, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionSlot:I

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_8b

    :cond_8a
    move-object v8, v7

    :goto_8b
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ",\"raw_state\":"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 179
    if-eqz v3, :cond_9e

    iget v8, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionState:I

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_9f

    :cond_9e
    move-object v8, v7

    :goto_9f
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ",\"c0\":"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 180
    if-eqz v3, :cond_b6

    iget v8, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionC0:F

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-static {v8}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto :goto_b7

    :cond_b6
    move-object v8, v7

    :goto_b7
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ",\"c0_nonfinite\":"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_d5

    iget v8, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionC0:F

    .line 181
    invoke-static {v8}, Ljava/lang/Float;->isNaN(F)Z

    move-result v8

    if-nez v8, :cond_d3

    iget v8, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionC0:F

    invoke-static {v8}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v8

    if-eqz v8, :cond_d5

    :cond_d3
    move v8, v2

    goto :goto_d6

    :cond_d5
    move v8, v1

    :goto_d6
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ",\"id\":"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 182
    if-eqz v3, :cond_ec

    iget v3, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionIdStatus:I

    if-ne v3, v5, :cond_ec

    iget v3, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionId:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    :cond_ec
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"id_status\":\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\",\"coefficient_path\":\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 183
    const-string v4, "unknown"

    if-eqz v0, :cond_107

    iget-object v5, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCoefficientPath:Ljava/lang/String;

    goto :goto_108

    :cond_107
    move-object v5, v4

    :goto_108
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\",\"result\":\""

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 184
    if-eqz v0, :cond_116

    iget-object v4, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionResult:Ljava/lang/String;

    :cond_116
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\",\"output_observed\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionOutputObserved:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"environment_matches_output\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_133

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionOutputMatches:Z

    if-eqz v0, :cond_133

    move v1, v2

    :cond_133
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"atomic\":false,\"lane_role\":\"unknown\",\"send_payload_version\":\"unknown\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 176
    return-object v0
.end method
