.class final Lcom/hozonauto/multiwindow/collection/NavSnapshot;
.super Ljava/lang/Object;
.source "NavSnapshot.java"


# static fields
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

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    .line 25
    const-string v0, "null"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->output:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->context:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->override:Ljava/lang/String;

    .line 28
    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    iput-wide p4, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sequence:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->callbackMs:J

    .line 29
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->wallMs:J

    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime(Ljava/lang/Object;)Ljava/lang/Long;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime:Ljava/lang/Long;

    iput-boolean p6, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceAdvanced:Z

    .line 30
    const/16 v4, 0xaf0

    const/4 v5, 0x0

    const-string v2, "laneData"

    const/16 v3, 0x8

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->group(Ljava/lang/Object;Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p1

    .line 31
    const/16 v4, 0xc80

    const/4 v5, 0x1

    const-string v2, "decisionInfo"

    const/16 v3, 0x40

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->group(Ljava/lang/Object;Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p2

    .line 32
    const/16 v4, 0x898

    const/4 v5, 0x2

    const-string v2, "dynamicSRData"

    const/16 v3, 0x10

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->group(Ljava/lang/Object;Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p3

    .line 33
    const/16 v4, 0x4b0

    const/4 v5, 0x3

    const-string v2, "staticSRData"

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->group(Ljava/lang/Object;Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p4

    .line 34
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

    .line 36
    return-void
.end method

.method private static cells(Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 96
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_24

    aget-object v3, p1, v2

    .line 97
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-eqz v4, :cond_16

    const/16 v4, 0x2c

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 98
    :cond_16
    invoke-static {p0, v3}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 100
    :cond_24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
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
    if-eqz v3, :cond_166

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->isArray()Z

    move-result v5

    if-nez v5, :cond_1e

    goto/16 :goto_166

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

    if-ge v8, v12, :cond_11a

    .line 71
    invoke-static {v3, v8}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v12

    .line 73
    if-nez v2, :cond_48

    sget-object v13, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->LANE:[Ljava/lang/String;

    invoke-static {v12, v13}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->cells(Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    goto/16 :goto_e3

    .line 74
    :cond_48
    if-ne v2, v7, :cond_52

    sget-object v13, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->XYZ:[Ljava/lang/String;

    invoke-static {v12, v13}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->cells(Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    goto/16 :goto_e3

    .line 76
    :cond_52
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "id"

    invoke-static {v12, v14}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ","

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, "type"

    invoke-static {v12, v15}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    invoke-static {v15}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 77
    const-string v15, "localPose"

    invoke-static {v12, v15}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    sget-object v7, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->XYZ:[Ljava/lang/String;

    invoke-static {v15, v7}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->cells(Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 78
    const/4 v13, 0x2

    if-ne v2, v13, :cond_e2

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v13, "obSize"

    invoke-static {v12, v13}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    const-string v15, "obSize_width"

    const-string v4, "obSize_height"

    const-string v2, "obSize_length"

    filled-new-array {v2, v15, v4}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->cells(Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 80
    const-string v4, "heading"

    invoke-static {v12, v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "isHighlight"

    invoke-static {v12, v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_e3

    .line 78
    :cond_e2
    move-object v12, v7

    .line 82
    :goto_e3
    const-string v2, "null"

    invoke-virtual {v12, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_ec

    const/4 v10, 0x0

    .line 84
    :cond_ec
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x4

    if-le v2, v1, :cond_fa

    goto :goto_11a

    .line 85
    :cond_fa
    add-int/lit8 v2, v9, 0x1

    if-eqz v9, :cond_103

    const/16 v4, 0x2c

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 86
    :cond_103
    const/16 v4, 0x5b

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v7, 0x5d

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 70
    add-int/lit8 v8, v8, 0x1

    move v9, v2

    const/4 v7, 0x1

    move/from16 v2, p5

    goto/16 :goto_32

    .line 88
    :cond_11a
    :goto_11a
    if-nez p5, :cond_123

    if-eqz v10, :cond_120

    if-eq v9, v5, :cond_123

    :cond_120
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    .line 89
    :cond_123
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
    :cond_166
    :goto_166
    if-nez p5, :cond_16b

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    .line 65
    :cond_16b
    const-string v1, "{\"present\":false,\"count\":null,\"rows\":[]}"

    return-object v1
.end method

.method private static length(Ljava/lang/Object;)I
    .registers 2

    .line 135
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

    .line 104
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 105
    :cond_9
    instance-of v0, p0, Ljava/lang/Number;

    const-string v1, "null"

    if-nez v0, :cond_10

    return-object v1

    .line 106
    :cond_10
    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    .line 107
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_29

    invoke-static {v2, v3}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_29

    .line 108
    :cond_24
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 107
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

    .line 143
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

    .line 153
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

    .line 160
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 p3, 0x4000

    if-gt p2, p3, :cond_163

    .line 161
    iget-wide p4, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->diagnosticWorkerToken:J

    const/4 p2, 0x1

    invoke-static {p1, p3, p4, p5, p2}, Lcom/hozonauto/multiwindow/collection/NavCollector;->appendDiagnostics(Ljava/lang/String;IJZ)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 160
    :cond_163
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "sample_budget"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method output(Ljava/lang/Object;)V
    .registers 16

    .line 112
    const-string v0, "n_x"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "n_y"

    invoke-static {p1, v1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "n_z"

    invoke-static {p1, v2}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 113
    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->length(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->length(Ljava/lang/Object;)I

    move-result v3

    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->length(Ljava/lang/Object;)I

    move-result v4

    .line 114
    const/16 v5, 0x40

    const/4 v6, 0x0

    if-lez v2, :cond_2b

    if-ne v2, v3, :cond_2b

    if-ne v2, v4, :cond_2b

    if-gt v2, v5, :cond_2b

    const/4 v7, 0x1

    goto :goto_2c

    :cond_2b
    move v7, v6

    :goto_2c
    iput-boolean v7, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    .line 115
    new-instance v7, Ljava/lang/StringBuilder;

    const/16 v8, 0x800

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 116
    nop

    .line 117
    move v8, v6

    move v9, v8

    :goto_38
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v2, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v6, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    const-string v11, ","

    if-ge v8, v10, :cond_ba

    .line 118
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v8}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {v1, v8}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {p1, v8}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 119
    const-string v12, "null"

    invoke-virtual {v10, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_8b

    iput-boolean v6, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    .line 120
    :cond_8b
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v13

    add-int/2addr v12, v13

    add-int/lit8 v12, v12, 0x4

    const/16 v13, 0xdac

    if-le v12, v13, :cond_9d

    iput-boolean v6, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    goto :goto_ba

    .line 121
    :cond_9d
    add-int/lit8 v11, v9, 0x1

    if-eqz v9, :cond_a6

    const/16 v9, 0x2c

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 122
    :cond_a6
    const/16 v9, 0x5b

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v10, 0x5d

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 117
    add-int/lit8 v8, v8, 0x1

    move v9, v11

    goto/16 :goto_38

    .line 124
    :cond_ba
    :goto_ba
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "{\"lengths\":["

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "],\"recorded\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"valid\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"rows\":["

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "]}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->output:Ljava/lang/String;

    .line 126
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputMs:J

    .line 127
    nop

    .line 128
    const-string v11, "sAdasAlwaysOn"

    const-string v12, "sNamingMode"

    const-string v7, "sPilotState"

    const-string v8, "sNnpState"

    const-string v9, "sLccBandOn"

    const-string v10, "sNnpIconOn"

    filled-new-array/range {v7 .. v12}, [Ljava/lang/String;

    move-result-object p1

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"atomic\":false,\"observed_ms\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputMs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 130
    nop

    :goto_137
    const/4 v1, 0x6

    if-ge v6, v1, :cond_15c

    aget-object v1, p1, v6

    const-string v2, ",\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "com.hozonauto.multiwindow.roadtest.RoadTestReceiver"

    invoke-static {v3, v1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->staticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->number(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_137

    .line 131
    :cond_15c
    const-string p1, ",\"observations\":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateSnapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x7d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->context:Ljava/lang/String;

    .line 132
    return-void
.end method

.method valid()Z
    .registers 2

    .line 139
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
