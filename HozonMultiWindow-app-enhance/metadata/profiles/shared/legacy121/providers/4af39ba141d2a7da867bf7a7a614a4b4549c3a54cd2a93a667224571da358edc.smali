.class public final Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;
.super Ljava/lang/Object;
.source "LaneRibbonShadow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;,
        Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;
    }
.end annotation


# static fields
.field public static volatile ENABLED:Z = false

.field private static final MAX_LANES:I = 0x8

.field private static final MAX_POINTS:I = 0x40


# instance fields
.field private held:Z

.field private heldId:B

.field private identityEpoch:J

.field private identityVerified:Z

.field private lastNs:J

.field private maxGapNs:J

.field private summary:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 5
    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->ENABLED:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    const-string v0, " ribbon_shadow=not_observed"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->summary:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$800(F)Z
    .registers 1

    .line 4
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->finite(F)Z

    move-result p0

    return p0
.end method

.method private clear(Ljava/lang/String;)V
    .registers 4

    .line 77
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->held:Z

    iput-byte v0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->heldId:B

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->lastNs:J

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " ribbon_shadow=cleared reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " atomic=false target=unknown polygon=unavailable rendered=unknown"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->summary:Ljava/lang/String;

    .line 81
    return-void
.end method

.method public static corridor(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;II[FZFF)Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;
    .registers 32

    .line 132
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v4, 0x0

    if-eqz p4, :cond_14b

    if-eqz v0, :cond_14b

    if-eq v1, v2, :cond_14b

    invoke-static/range {p5 .. p5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->finite(F)Z

    move-result v5

    if-eqz v5, :cond_14b

    .line 133
    invoke-static/range {p6 .. p6}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->finite(F)Z

    move-result v5

    if-eqz v5, :cond_14b

    cmpg-float v5, p6, p5

    if-lez v5, :cond_14b

    if-ltz v1, :cond_14b

    if-ltz v2, :cond_14b

    .line 134
    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$500(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)I

    move-result v5

    if-ge v1, v5, :cond_14b

    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$500(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)I

    move-result v5

    if-ge v2, v5, :cond_14b

    .line 135
    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$100(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v5

    aget-byte v5, v5, v1

    const/4 v6, 0x1

    if-ne v5, v6, :cond_14b

    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$100(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v5

    aget-byte v5, v5, v2

    if-eq v5, v6, :cond_42

    goto/16 :goto_14b

    .line 136
    :cond_42
    invoke-static {v0, v1, v3}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->sample(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;I[F)Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;

    move-result-object v5

    invoke-static {v0, v2, v3}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->sample(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;I[F)Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;

    move-result-object v3

    .line 137
    if-eqz v5, :cond_14a

    if-eqz v3, :cond_14a

    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x2

    if-ge v7, v8, :cond_58

    goto/16 :goto_14a

    .line 138
    :cond_58
    const/4 v7, 0x0

    move v9, v7

    :goto_5a
    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v10

    array-length v10, v10

    if-ge v9, v10, :cond_9e

    .line 139
    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v10

    aget v10, v10, v9

    cmpg-float v10, v10, p5

    if-ltz v10, :cond_9d

    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v10

    aget v10, v10, v9

    cmpl-float v10, v10, p6

    if-gtz v10, :cond_9d

    if-lez v9, :cond_89

    .line 140
    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v10

    aget v10, v10, v9

    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v11

    add-int/lit8 v12, v9, -0x1

    aget v11, v11, v12

    cmpg-float v10, v10, v11

    if-lez v10, :cond_99

    :cond_89
    invoke-static {v3}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$400(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v10

    aget v10, v10, v9

    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$400(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v11

    aget v11, v11, v9

    cmpg-float v10, v10, v11

    if-gtz v10, :cond_9a

    :cond_99
    goto :goto_9d

    .line 138
    :cond_9a
    add-int/lit8 v9, v9, 0x1

    goto :goto_5a

    .line 140
    :cond_9d
    :goto_9d
    return-object v4

    .line 143
    :cond_9e
    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v9

    aget-object v9, v9, v7

    aget v9, v9, v2

    float-to-double v9, v9

    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v11

    aget-object v11, v11, v7

    aget v11, v11, v1

    float-to-double v11, v11

    sub-double v13, v9, v11

    .line 144
    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v9

    aget-object v9, v9, v6

    aget v9, v9, v2

    float-to-double v9, v9

    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v11

    aget-object v11, v11, v6

    aget v11, v11, v1

    float-to-double v11, v11

    sub-double v15, v9, v11

    .line 145
    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v9

    aget-object v9, v9, v8

    aget v9, v9, v2

    float-to-double v9, v9

    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v11

    aget-object v8, v11, v8

    aget v8, v8, v1

    float-to-double v11, v8

    sub-double v17, v9, v11

    .line 146
    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v8

    const/4 v9, 0x3

    aget-object v8, v8, v9

    aget v2, v8, v2

    float-to-double v10, v2

    invoke-static {v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v0

    aget-object v0, v0, v9

    aget v0, v0, v1

    float-to-double v0, v0

    sub-double v19, v10, v0

    .line 147
    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v0

    aget v0, v0, v7

    float-to-double v0, v0

    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v2

    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v8

    array-length v8, v8

    sub-int/2addr v8, v6

    aget v2, v2, v8

    float-to-double v8, v2

    .line 148
    move-wide/from16 v21, v0

    move-wide/from16 v23, v8

    invoke-static/range {v13 .. v24}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->positiveGap(DDDDDD)Z

    move-result v0

    if-nez v0, :cond_10e

    return-object v4

    .line 149
    :cond_10e
    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v0

    array-length v0, v0

    .line 150
    mul-int/lit8 v1, v0, 0x2

    new-array v2, v1, [F

    new-array v1, v1, [F

    .line 151
    nop

    :goto_11a
    if-ge v7, v0, :cond_144

    .line 152
    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v6

    aget v6, v6, v7

    aput v6, v2, v7

    invoke-static {v5}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$400(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v6

    aget v6, v6, v7

    aput v6, v1, v7

    .line 153
    add-int v6, v0, v7

    invoke-static {v3}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v8

    add-int/lit8 v9, v0, -0x1

    sub-int/2addr v9, v7

    aget v8, v8, v9

    aput v8, v2, v6

    invoke-static {v3}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$400(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object v8

    aget v8, v8, v9

    aput v8, v1, v6

    .line 151
    add-int/lit8 v7, v7, 0x1

    goto :goto_11a

    .line 155
    :cond_144
    new-instance v0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;

    invoke-direct {v0, v2, v1, v4}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;-><init>([F[FLcom/hozonauto/multiwindow/sr/LaneRibbonShadow$1;)V

    return-object v0

    .line 137
    :cond_14a
    :goto_14a
    return-object v4

    .line 135
    :cond_14b
    :goto_14b
    return-object v4
.end method

.method private static find(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;B)I
    .registers 4

    .line 107
    const/4 v0, 0x0

    :goto_1
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$500(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)I

    move-result v1

    if-ge v0, v1, :cond_13

    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$200(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v1

    aget-byte v1, v1, v0

    if-ne v1, p1, :cond_10

    return v0

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 108
    :cond_13
    const/4 p0, -0x1

    return p0
.end method

.method private static finite(F)Z
    .registers 2

    .line 177
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static positiveAt(DDDDDDD)Z
    .registers 14

    .line 170
    cmpg-double p10, p8, p10

    if-lez p10, :cond_15

    cmpl-double p10, p8, p12

    if-gez p10, :cond_15

    invoke-static/range {p0 .. p9}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->value(DDDDD)D

    move-result-wide p0

    const-wide/16 p2, 0x0

    cmpl-double p0, p0, p2

    if-lez p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 p0, 0x1

    :goto_16
    return p0
.end method

.method private static positiveGap(DDDDDD)Z
    .registers 34

    .line 159
    invoke-static/range {p0 .. p9}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->value(DDDDD)D

    move-result-wide v0

    const-wide/16 v10, 0x0

    cmpl-double v0, v0, v10

    const/4 v14, 0x0

    if-lez v0, :cond_8f

    move-wide/from16 v0, p0

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p10

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->value(DDDDD)D

    move-result-wide v12

    cmpl-double v0, v12, v10

    if-gtz v0, :cond_1f

    goto/16 :goto_8f

    .line 160
    :cond_1f
    cmpl-double v0, p6, v10

    const/4 v15, 0x1

    if-nez v0, :cond_41

    cmpl-double v0, p4, v10

    if-eqz v0, :cond_3f

    neg-double v0, v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double v4, v4, p4

    div-double v8, v0, v4

    move-wide/from16 v0, p0

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v10, p8

    move-wide/from16 v12, p10

    invoke-static/range {v0 .. v13}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->positiveAt(DDDDDDD)Z

    move-result v0

    if-eqz v0, :cond_40

    :cond_3f
    move v14, v15

    :cond_40
    return v14

    .line 161
    :cond_41
    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    mul-double v0, v0, p4

    mul-double v0, v0, p4

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    mul-double v2, v2, p6

    mul-double v2, v2, p2

    sub-double/2addr v0, v2

    .line 162
    cmpg-double v2, v0, v10

    if-gez v2, :cond_53

    return v15

    .line 163
    :cond_53
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v16

    .line 164
    const-wide/high16 v0, -0x4000000000000000L    # -2.0

    mul-double v18, p4, v0

    sub-double v0, v18, v16

    const-wide/high16 v2, 0x4018000000000000L    # 6.0

    mul-double v20, p6, v2

    div-double v8, v0, v20

    move-wide/from16 v0, p0

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v10, p8

    move-wide/from16 v12, p10

    invoke-static/range {v0 .. v13}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->positiveAt(DDDDDDD)Z

    move-result v8

    if-eqz v8, :cond_8d

    add-double v18, v18, v16

    div-double v8, v18, v20

    .line 165
    move-wide/from16 v0, p0

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v10, p8

    move-wide/from16 v12, p10

    invoke-static/range {v0 .. v13}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->positiveAt(DDDDDDD)Z

    move-result v0

    if-eqz v0, :cond_8d

    move v14, v15

    goto :goto_8e

    :cond_8d
    nop

    .line 164
    :goto_8e
    return v14

    .line 159
    :cond_8f
    :goto_8f
    return v14
.end method

.method public static sample(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;I[F)Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;
    .registers 10

    .line 113
    const/4 v0, 0x0

    if-eqz p0, :cond_6e

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$000(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;I)Z

    move-result v1

    if-eqz v1, :cond_6e

    if-eqz p2, :cond_6e

    array-length v1, p2

    if-eqz v1, :cond_6e

    array-length v1, p2

    const/16 v2, 0x40

    if-le v1, v2, :cond_14

    goto :goto_6e

    .line 115
    :cond_14
    invoke-virtual {p2}, [F->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [F

    array-length v1, p2

    new-array v1, v1, [F

    .line 116
    const/4 v2, 0x0

    move v3, v2

    :goto_1f
    array-length v4, p2

    if-ge v3, v4, :cond_68

    .line 117
    aget v4, p2, v3

    invoke-static {v4}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->finite(F)Z

    move-result v4

    if-nez v4, :cond_2b

    return-object v0

    .line 118
    :cond_2b
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v4

    const/4 v5, 0x3

    aget-object v4, v4, v5

    aget v4, v4, p1

    aget v5, p2, v3

    mul-float/2addr v4, v5

    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v5

    const/4 v6, 0x2

    aget-object v5, v5, v6

    aget v5, v5, p1

    add-float/2addr v4, v5

    aget v5, p2, v3

    mul-float/2addr v4, v5

    .line 119
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v5

    const/4 v6, 0x1

    aget-object v5, v5, v6

    aget v5, v5, p1

    add-float/2addr v4, v5

    aget v5, p2, v3

    mul-float/2addr v4, v5

    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v5

    aget-object v5, v5, v2

    aget v5, v5, p1

    add-float/2addr v4, v5

    aput v4, v1, v3

    .line 120
    aget v4, v1, v3

    invoke-static {v4}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->finite(F)Z

    move-result v4

    if-nez v4, :cond_65

    return-object v0

    .line 116
    :cond_65
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    .line 122
    :cond_68
    new-instance p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;

    invoke-direct {p0, p2, v1, v0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;-><init>([F[FLcom/hozonauto/multiwindow/sr/LaneRibbonShadow$1;)V

    return-object p0

    .line 114
    :cond_6e
    :goto_6e
    return-object v0
.end method

.method public static signedMinimum(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)I
    .registers 7

    .line 85
    nop

    .line 86
    nop

    .line 87
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v1, -0x1

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$500(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)I

    move-result v4

    if-ge v3, v4, :cond_2f

    .line 88
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$100(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v4

    aget-byte v4, v4, v3

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2c

    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v4

    aget-object v4, v4, v2

    aget v4, v4, v3

    cmpg-float v4, v4, v0

    if-gez v4, :cond_2c

    .line 89
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$600(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[[F

    move-result-object v0

    aget-object v0, v0, v2

    aget v0, v0, v3

    move v1, v3

    .line 87
    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 92
    :cond_2f
    return v1
.end method

.method private static uniqueIds(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)Z
    .registers 6

    .line 96
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$200(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 97
    :cond_8
    move v0, v1

    :goto_9
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$500(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)I

    move-result v2

    const/4 v3, 0x1

    if-ge v0, v2, :cond_40

    .line 98
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$100(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v2

    aget-byte v2, v2, v0

    if-eq v2, v3, :cond_19

    goto :goto_3d

    .line 99
    :cond_19
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$200(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v2

    aget-byte v2, v2, v0

    if-nez v2, :cond_22

    return v1

    .line 101
    :cond_22
    move v2, v1

    :goto_23
    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$500(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)I

    move-result v3

    if-ge v2, v3, :cond_3d

    if-eq v2, v0, :cond_3a

    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$200(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v3

    aget-byte v3, v3, v0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$200(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v4

    aget-byte v4, v4, v2

    if-ne v3, v4, :cond_3a

    return v1

    :cond_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    .line 97
    :cond_3d
    :goto_3d
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 103
    :cond_40
    return v3
.end method

.method private static value(DDDDD)D
    .registers 10

    .line 174
    mul-double/2addr p6, p8

    add-double/2addr p6, p4

    mul-double/2addr p6, p8

    add-double/2addr p6, p2

    mul-double/2addr p6, p8

    add-double/2addr p6, p0

    return-wide p6
.end method


# virtual methods
.method public declared-synchronized appendTo(Ljava/lang/StringBuilder;)V
    .registers 3

    monitor-enter p0

    .line 74
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->summary:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-void

    .line 74
    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public declared-synchronized configureIdentity(ZJJ)V
    .registers 8

    monitor-enter p0

    .line 14
    if-eqz p1, :cond_b

    const-wide/16 v0, 0x0

    cmp-long p1, p4, v0

    if-lez p1, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    :try_start_c
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->identityVerified:Z

    .line 15
    iput-wide p2, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->identityEpoch:J

    .line 16
    iput-wide p4, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->maxGapNs:J

    .line 17
    const-string p1, "identity_contract_changed"

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->clear(Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_19

    .line 18
    monitor-exit p0

    return-void

    .line 13
    :catchall_19
    move-exception p1

    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public declared-synchronized update(Ljava/lang/String;[B[B[F[F[F[F[F[FJ)V
    .registers 15

    monitor-enter p0

    .line 24
    :try_start_1
    const-string v0, "generated"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 25
    const-string p2, "gate_off"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    const-string p1, "gate_off"

    goto :goto_16

    :cond_14
    const-string p1, "result_unavailable"

    :goto_16
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->clear(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_19e

    .line 26
    monitor-exit p0

    return-void

    .line 28
    :cond_1b
    :try_start_1b
    invoke-static/range {p2 .. p7}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->copy([B[B[F[F[F[F)Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;

    move-result-object p1

    .line 29
    if-nez p1, :cond_28

    const-string p1, "shape_or_capacity_invalid"

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->clear(Ljava/lang/String;)V
    :try_end_26
    .catchall {:try_start_1b .. :try_end_26} :catchall_19e

    monitor-exit p0

    return-void

    .line 30
    :cond_28
    :try_start_28
    invoke-static {p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->signedMinimum(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)I

    move-result p2

    .line 31
    if-gez p2, :cond_35

    const-string p1, "no_candidate"

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->clear(Ljava/lang/String;)V
    :try_end_33
    .catchall {:try_start_28 .. :try_end_33} :catchall_19e

    monitor-exit p0

    return-void

    .line 32
    :cond_35
    :try_start_35
    invoke-static {p1, p2}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$000(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;I)Z

    move-result p3

    if-nez p3, :cond_42

    const-string p1, "baseline_nonfinite"

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->clear(Ljava/lang/String;)V
    :try_end_40
    .catchall {:try_start_35 .. :try_end_40} :catchall_19e

    monitor-exit p0

    return-void

    .line 33
    :cond_42
    nop

    .line 34
    :try_start_43
    invoke-static {p1, p2, p8}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->sample(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;I[F)Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;

    move-result-object p3

    .line 35
    if-nez p3, :cond_50

    const-string p1, "query_or_polynomial_invalid"

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->clear(Ljava/lang/String;)V
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_19e

    monitor-exit p0

    return-void

    .line 36
    :cond_50
    :try_start_50
    const-string p4, "identity_unverified"

    .line 37
    iget-boolean p5, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->identityVerified:Z

    const/4 p6, 0x1

    const/4 p7, 0x0

    if-eqz p5, :cond_60

    invoke-static {p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->uniqueIds(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)Z

    move-result p5

    if-eqz p5, :cond_60

    move p5, p6

    goto :goto_61

    :cond_60
    move p5, p7

    .line 38
    :goto_61
    const/4 v0, -0x1

    if-eqz p5, :cond_b0

    .line 40
    iget-boolean p4, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->held:Z

    if-eqz p4, :cond_7a

    iget-wide p4, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->lastNs:J

    cmp-long p4, p10, p4

    if-lez p4, :cond_7a

    iget-wide p4, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->lastNs:J

    sub-long p4, p10, p4

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->maxGapNs:J

    cmp-long p4, p4, v1

    if-gtz p4, :cond_7a

    move p4, p6

    goto :goto_7b

    :cond_7a
    move p4, p7

    .line 41
    :goto_7b
    if-eqz p4, :cond_84

    iget-byte p4, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->heldId:B

    invoke-static {p1, p4}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->find(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;B)I

    move-result p4

    goto :goto_85

    :cond_84
    move p4, v0

    .line 42
    :goto_85
    if-ltz p4, :cond_98

    invoke-static {p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$100(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object p5

    aget-byte p5, p5, p4

    if-ne p5, p6, :cond_98

    invoke-static {p1, p4}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$000(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;I)Z

    move-result p5

    if-eqz p5, :cond_98

    .line 43
    const-string p5, "verified_id_current_frame"

    goto :goto_a3

    .line 45
    :cond_98
    iget-boolean p4, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->held:Z

    if-eqz p4, :cond_9f

    const-string p4, "identity_lost_or_expired"

    goto :goto_a1

    :cond_9f
    const-string p4, "identity_seed"

    :goto_a1
    move-object p5, p4

    move p4, p2

    .line 47
    :goto_a3
    invoke-static {p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$200(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object v1

    aget-byte v1, v1, p4

    iput-byte v1, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->heldId:B

    iput-boolean p6, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->held:Z

    iput-wide p10, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->lastNs:J

    .line 48
    goto :goto_c0

    .line 49
    :cond_b0
    iput-boolean p7, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->held:Z

    const-wide/16 p10, 0x0

    iput-wide p10, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->lastNs:J

    iput-byte p7, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->heldId:B

    .line 50
    iget-boolean p5, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->identityVerified:Z

    if-eqz p5, :cond_be

    const-string p4, "id_missing_zero_or_duplicate"

    :cond_be
    move-object p5, p4

    move p4, p2

    .line 52
    :goto_c0
    if-eq p4, p2, :cond_c6

    invoke-static {p1, p4, p8}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->sample(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;I[F)Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;

    move-result-object p3

    .line 53
    :cond_c6
    if-nez p3, :cond_cf

    const-string p1, "proposal_polynomial_invalid"

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->clear(Ljava/lang/String;)V
    :try_end_cd
    .catchall {:try_start_50 .. :try_end_cd} :catchall_19e

    monitor-exit p0

    return-void

    .line 55
    :cond_cf
    if-eqz p8, :cond_de

    if-eqz p9, :cond_de

    :try_start_d3
    array-length p10, p8

    array-length p9, p9

    if-ne p10, p9, :cond_de

    array-length p9, p8

    const/16 p10, 0x40

    if-gt p9, p10, :cond_de

    .line 56
    array-length v0, p8

    goto :goto_df

    :cond_de
    nop

    .line 58
    :goto_df
    new-instance p8, Ljava/lang/StringBuilder;

    const/16 p9, 0x190

    invoke-direct {p8, p9}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 59
    const-string p9, " ribbon_shadow=proposal_only atomic=false role=unknown unit=unknown"

    invoke-virtual {p8, p9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p9

    const-string p10, " baseline_slot="

    .line 60
    invoke-virtual {p9, p10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p9

    invoke-virtual {p9, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p9

    const-string p10, " proposal_slot="

    invoke-virtual {p9, p10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p9

    invoke-virtual {p9, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p9

    const-string p10, " raw_id="

    .line 61
    invoke-virtual {p9, p10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p9

    invoke-static {p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$200(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object p10

    if-nez p10, :cond_10f

    const-string p1, "unknown"

    goto :goto_119

    :cond_10f
    invoke-static {p1}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;->access$200(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Frame;)[B

    move-result-object p1

    aget-byte p1, p1, p4

    invoke-static {p1}, Ljava/lang/Byte;->toString(B)Ljava/lang/String;

    move-result-object p1

    :goto_119
    invoke-virtual {p9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p9, " reason="

    .line 62
    invoke-virtual {p1, p9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, " identity_epoch="

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide p9, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->identityEpoch:J

    invoke-virtual {p1, p9, p10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, " differs="

    .line 63
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eq p2, p4, :cond_13d

    move p2, p6

    goto :goto_13e

    :cond_13d
    move p2, p7

    :goto_13e
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " cubic_queries="

    .line 64
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p3, :cond_14c

    move p2, p7

    goto :goto_151

    :cond_14c
    invoke-static {p3}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$300(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object p2

    array-length p2, p2

    :goto_151
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " output_count="

    .line 65
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " domain=unverified target=unknown polygon=unavailable rendered=unknown"

    .line 66
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    if-eqz p3, :cond_18b

    const-string p1, " cubic_first="

    invoke-virtual {p8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p3}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$400(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object p2

    aget p2, p2, p7

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " cubic_last="

    .line 68
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p3}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$400(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object p2

    invoke-static {p3}, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;->access$400(Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow$Curve;)[F

    move-result-object p3

    array-length p3, p3

    sub-int/2addr p3, p6

    aget p2, p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 69
    :cond_18b
    invoke-virtual {p8}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    const/16 p2, 0x200

    if-gt p1, p2, :cond_198

    invoke-virtual {p8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_19a

    :cond_198
    const-string p1, " ribbon_shadow=summary_overflow"

    :goto_19a
    iput-object p1, p0, Lcom/hozonauto/multiwindow/sr/LaneRibbonShadow;->summary:Ljava/lang/String;
    :try_end_19c
    .catchall {:try_start_d3 .. :try_end_19c} :catchall_19e

    .line 71
    monitor-exit p0

    return-void

    .line 23
    :catchall_19e
    move-exception v0

    move-object p1, v0

    :try_start_1a0
    monitor-exit p0
    :try_end_1a1
    .catchall {:try_start_1a0 .. :try_end_1a1} :catchall_19e

    throw p1
.end method
