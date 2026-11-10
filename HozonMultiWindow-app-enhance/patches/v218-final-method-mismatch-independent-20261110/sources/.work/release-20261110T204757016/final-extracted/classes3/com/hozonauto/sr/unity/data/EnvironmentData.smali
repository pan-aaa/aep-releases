.class public Lcom/hozonauto/sr/unity/data/EnvironmentData;
.super Ljava/lang/Object;
.source "EnvironmentData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/hozonauto/sr/unity/data/EnvironmentData;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "EnvironmentData"

.field private static sAvoidZE:F

.field private static sBandC0:F

.field private static sBandC1:F

.field private static sBandC2:F

.field private static sBandC3:F

.field private static sCleanCnt:I

.field private static sDbgCnt:I

.field private static sDiN:I

.field private static sDiX:[F

.field private static sDiY:[F

.field private static sGridHi:I

.field private static sGridLo:I

.field private static sHoldCnt:I

.field private static sLaneC0:F

.field private static sLastXE:F

.field private static sLastZE:F

.field private static sSobHit:Z

.field private static sSobXE:F

.field private static sSobZE:F

.field private static sSrFrameCnt:I

.field private static sUseDecisionInfo:Z


# instance fields
.field public brakeLightStatus:[B

.field public carLightStatus:[B

.field public heading:[F

.field public height:[F

.field public id:[I

.field public isHighlight:[I

.field private laneColor:[B

.field private laneEndX:[F

.field private laneEndY:[F

.field private laneEquationC0:[F

.field private laneEquationC1:[F

.field private laneEquationC2:[F

.field private laneEquationC3:[F

.field private laneID:[B

.field private laneLineWidth:[F

.field private laneStartX:[F

.field private laneStartY:[F

.field private laneState:[B

.field private laneType:[B

.field private laneWidth:[F

.field public length:[F

.field public n_x:[F

.field public n_y:[F

.field public n_z:[F

.field private s_id:[I

.field private s_type:[B

.field public s_x:[F

.field public s_y:[F

.field public s_z:[F

.field public timestamp:J

.field public type:[B

.field public width:[F

.field public x:[F

.field public y:[F

.field public z:[F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 298
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData$1;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData$1;-><init>()V

    sput-object v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 260
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 261
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    .line 262
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    .line 263
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    .line 264
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    .line 265
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    .line 266
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    .line 267
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    .line 268
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    .line 269
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    .line 270
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    .line 271
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    .line 272
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    .line 273
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    .line 274
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    .line 275
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    .line 276
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    .line 277
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    .line 278
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    .line 279
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    .line 280
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    .line 281
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    .line 282
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    .line 283
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    .line 284
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    .line 285
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    .line 286
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    .line 287
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    .line 288
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    .line 289
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    .line 290
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    .line 291
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    .line 292
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    .line 293
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    .line 294
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    .line 295
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    return-void
.end method

.method private computeBandC0AndStore()V
    .registers 15

    const/4 v5, -0x1

    const/4 v7, -0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const v13, 0x40800000    # 4.0f

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    if-eqz v0, :cond_51

    if-eqz v1, :cond_51

    array-length v2, v0

    if-lez v2, :cond_51

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_40

    aget-byte v9, v1, v3

    const/4 v12, 0x1

    if-ne v9, v12, :cond_3d

    aget v8, v0, v3

    cmpl-float v12, v8, v13

    if-lez v12, :cond_21

    goto :goto_3d

    :cond_21
    neg-float v11, v13

    cmpl-float v12, v8, v11

    if-gez v12, :cond_27

    goto :goto_3d

    :cond_27
    const/4 v10, 0x0

    cmpl-float v12, v8, v10

    if-lez v12, :cond_35

    if-ltz v7, :cond_32

    cmpl-float v12, v8, v6

    if-gez v12, :cond_3d

    :cond_32
    move v6, v8

    move v7, v3

    goto :goto_3d

    :cond_35
    if-ltz v5, :cond_3b

    cmpl-float v12, v8, v4

    if-lez v12, :cond_3d

    :cond_3b
    move v4, v8

    move v5, v3

    :cond_3d
    :goto_3d
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_40
    if-ltz v5, :cond_45

    if-ltz v7, :cond_49

    goto :goto_4a

    :cond_45
    if-ltz v7, :cond_51

    move v4, v6

    goto :goto_51

    :cond_49
    goto :goto_51

    :goto_4a
    add-float v4, v4, v6

    const v11, 0x3f000000    # 0.5f

    mul-float v4, v4, v11

    :cond_51
    :goto_51
    sput v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC0:F

    invoke-direct {p0, v5, v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->computeBandC123AndStore(II)V

    return-void
.end method

.method private computeBandC123AndStore(II)V
    .registers 11

    const/4 v0, 0x0

    int-to-float v0, v0

    const/4 v1, 0x0

    int-to-float v1, v1

    const/4 v2, 0x0

    int-to-float v2, v2

    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    if-eqz v3, :cond_3a

    if-eqz v4, :cond_3a

    if-eqz v5, :cond_3a

    if-ltz p1, :cond_1a

    aget v0, v3, p1

    aget v1, v4, p1

    aget v2, v5, p1

    :cond_1a
    if-ltz p2, :cond_3a

    if-ltz p1, :cond_34

    aget v6, v3, p2

    add-float v0, v0, v6

    const v7, 0x3f000000    # 0.5f

    mul-float v0, v0, v7

    aget v6, v4, p2

    add-float v1, v1, v6

    mul-float v1, v1, v7

    aget v6, v5, p2

    add-float v2, v2, v6

    mul-float v2, v2, v7

    goto :goto_3a

    :cond_34
    aget v0, v3, p2

    aget v1, v4, p2

    aget v2, v5, p2

    :cond_3a
    :goto_3a
    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC1:F

    sput v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC2:F

    sput v2, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC3:F

    return-void
.end method

.method private debugSRD()V
    .registers 12

    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDbgCnt:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDbgCnt:I

    rem-int/lit8 v0, v0, 0x14

    if-nez v0, :cond_a4

    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    if-lez v0, :cond_a4

    add-int/lit8 v1, v0, -0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SRD DiN="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiX:[F

    const/4 v6, 0x0

    aget v4, v3, v6

    const-string v5, " DiX0="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    aget v4, v3, v1

    const-string v5, " DiXe="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiY:[F

    const/4 v6, 0x0

    aget v4, v3, v6

    const-string v5, " DiY0="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    aget v4, v3, v1

    const-string v5, " DiYe="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLaneC0:F

    const-string v5, " C0="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    array-length v0, v3

    add-int/lit8 v0, v0, -0x1

    aget v4, v3, v0

    const-string v5, " BnXe="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    array-length v0, v3

    add-int/lit8 v0, v0, -0x1

    aget v4, v3, v0

    const-string v5, " BnYe="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    sget v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    const-string v5, " P="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    const-string v5, " N="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-boolean v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    const-string v5, " L4="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    sget-boolean v10, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    const-string v5, " N2="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "SRD"

    invoke-static {v5, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a4
    return-void
.end method

.method private getStringByLogType(ZF)Ljava/lang/String;
    .registers 5

    if-eqz p1, :cond_17

    .line 461
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    aput-object p2, v0, v1

    const-string p2, "%4f"

    invoke-static {p1, p2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_17
    float-to-double v0, p2

    .line 464
    :try_start_18
    invoke-static {v0, v1}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_20} :catch_21

    return-object p1

    .line 466
    :catch_21
    invoke-static {p2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static interpDiY(F)F
    .registers 10

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    const/4 v2, 0x2

    if-lt v1, v2, :cond_3a

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiX:[F

    sget-object v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiY:[F

    const/4 v2, 0x0

    aget v6, v3, v2

    cmpl-float v7, p0, v6

    if-ltz v7, :cond_32

    :goto_10
    add-int/lit8 v5, v2, 0x1

    if-ge v5, v1, :cond_35

    aget v6, v3, v5

    cmpl-float v7, p0, v6

    if-gtz v7, :cond_2f

    aget v6, v3, v2

    aget v7, v3, v5

    aget v8, v4, v2

    aget v0, v4, v5

    sub-float v7, v7, v6

    sub-float v6, p0, v6

    div-float v6, v6, v7

    sub-float v0, v0, v8

    mul-float v6, v6, v0

    add-float v0, v6, v8

    return v0

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_32
    aget v0, v4, v2

    return v0

    :cond_35
    add-int/lit8 v1, v1, -0x1

    aget v0, v4, v1

    return v0

    :cond_3a
    const/high16 v0, 0x0

    return v0
.end method

.method private logSRFull()V
    .registers 16

    :try_start_0
    const/4 v9, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SRFULL ts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " sob="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobHit:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " bC0="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC0:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " bC1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC1:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " bC2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC2:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " bC3="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC3:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " laneC0="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLaneC0:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " diN="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " gLo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " gHi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sobXE="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobXE:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " sobZE="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobZE:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " avoidZE="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sAvoidZE:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_a6
    if-ge v5, v3, :cond_b5

    aget-byte v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_a6

    :cond_b5
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_d6
    if-ge v5, v3, :cond_e5

    aget-byte v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_d6

    :cond_e5
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_106
    if-ge v5, v3, :cond_115

    aget-byte v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_106

    :cond_115
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_136
    if-ge v5, v3, :cond_145

    aget-byte v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_136

    :cond_145
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_166
    if-ge v5, v3, :cond_175

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_166

    :cond_175
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_196
    if-ge v5, v3, :cond_1a5

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_196

    :cond_1a5
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_1c6
    if-ge v5, v3, :cond_1d5

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1c6

    :cond_1d5
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_1f6
    if-ge v5, v3, :cond_205

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1f6

    :cond_205
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE2 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_226
    if-ge v5, v3, :cond_235

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_226

    :cond_235
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE2 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_256
    if-ge v5, v3, :cond_265

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_256

    :cond_265
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE2 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_286
    if-ge v5, v3, :cond_295

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_286

    :cond_295
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE2 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_2b6
    if-ge v5, v3, :cond_2c5

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_2b6

    :cond_2c5
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "LANE2 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_2e6
    if-ge v5, v3, :cond_2f5

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_2e6

    :cond_2f5
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "NX "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_316
    if-ge v5, v3, :cond_325

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_316

    :cond_325
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "NY "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_346
    if-ge v5, v3, :cond_355

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_346

    :cond_355
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "NZ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_376
    if-ge v5, v3, :cond_385

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_376

    :cond_385
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "SOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_3a6
    if-ge v5, v3, :cond_3b5

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_3a6

    :cond_3b5
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "SOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_3d6
    if-ge v5, v3, :cond_3e5

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_3d6

    :cond_3e5
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "SOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_406
    if-ge v5, v3, :cond_415

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_406

    :cond_415
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "SOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_436
    if-ge v5, v3, :cond_445

    aget-byte v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_436

    :cond_445
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "SOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_466
    if-ge v5, v3, :cond_475

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_466

    :cond_475
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "DOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_496
    if-ge v5, v3, :cond_4a5

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_496

    :cond_4a5
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "DOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_4c6
    if-ge v5, v3, :cond_4d5

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_4c6

    :cond_4d5
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "DOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_4f6
    if-ge v5, v3, :cond_505

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_4f6

    :cond_505
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "DOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_526
    if-ge v5, v3, :cond_535

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_526

    :cond_535
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "DOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_556
    if-ge v5, v3, :cond_565

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_556

    :cond_565
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "DOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_586
    if-ge v5, v3, :cond_595

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_586

    :cond_595
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "DOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_5b6
    if-ge v5, v3, :cond_5c5

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_5b6

    :cond_5c5
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "DOBJ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_5e6
    if-ge v5, v3, :cond_5f5

    aget-byte v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_5e6

    :cond_5f5
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v1, "HEAD "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    invoke-static {v2, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I

    move-result v3

    const/4 v5, 0x0

    :goto_616
    if-ge v5, v3, :cond_625

    aget v4, v2, v5

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_616

    :cond_625
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_63a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_63a} :catch_63b

    return-void

    :catch_63b
    move-exception v0

    const-string v1, "sr_collect_error"

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_64b

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_64b
    return-void
.end method

.method private makeDecisionPts()V
    .registers 16

    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    const/4 v4, 0x2

    if-ne v2, v4, :cond_c

    goto :goto_3a

    :cond_c
    if-ne v0, v4, :cond_11

    if-eqz v1, :cond_11

    goto :goto_3a

    :cond_11
    const/4 v4, 0x3

    if-ne v2, v4, :cond_17

    if-eqz v3, :cond_17

    goto :goto_3a

    :cond_17
    const/4 v4, 0x3

    if-ne v0, v4, :cond_1f

    if-eqz v1, :cond_1f

    if-eqz v3, :cond_1f

    goto :goto_3a

    :cond_1f
    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    const-string v0, "gate_off"

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ssLogDecisionPts(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->debugSRD()V

    return-void

    :goto_3a
    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobHit:Z

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    if-eqz v0, :cond_2c0

    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    if-eqz v1, :cond_2c3

    array-length v2, v0

    if-lez v2, :cond_2c6

    const/4 v3, 0x0

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v5, -0x1

    :goto_5f
    if-ge v3, v2, :cond_71

    aget-byte v6, v1, v3

    const/4 v7, 0x1

    if-ne v6, v7, :cond_6e

    aget v6, v0, v3

    cmpg-float v7, v6, v4

    if-gez v7, :cond_6e

    move v4, v6

    move v5, v3

    :cond_6e
    add-int/lit8 v3, v3, 0x1

    goto :goto_5f

    :cond_71
    if-ltz v5, :cond_89

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    if-eqz v0, :cond_89

    aget v1, v0, v5

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    if-eqz v0, :cond_89

    aget v2, v0, v5

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    if-eqz v0, :cond_89

    aget v3, v0, v5

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->computeBandC0AndStore()V

    goto :goto_92

    :cond_89
    const/4 v1, 0x0

    int-to-float v1, v1

    const/4 v2, 0x0

    int-to-float v2, v2

    const/4 v3, 0x0

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->computeBandC0AndStore()V

    :goto_92
    const v11, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v12, 0x0

    const/4 v13, 0x0

    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    if-eqz v6, :cond_fc

    iget-object v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    if-eqz v7, :cond_fc

    array-length v9, v6

    array-length v0, v7

    if-ne v9, v0, :cond_fc

    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    const/4 v10, 0x0

    :goto_a6
    if-ge v10, v9, :cond_fc

    aget v4, v6, v10

    const v0, 0x40000000    # 2.0f

    cmpl-float v0, v4, v0

    if-lez v0, :cond_f9

    const v0, 0x43160000    # 150.0f

    cmpg-float v0, v4, v0

    if-gez v0, :cond_f9

    mul-float v5, v4, v3

    add-float/2addr v5, v2

    mul-float/2addr v5, v4

    add-float/2addr v5, v1

    mul-float/2addr v5, v4

    aget v14, v7, v10

    sub-float/2addr v14, v5

    mul-float/2addr v14, v14

    const v0, 0x40800000    # 4.0f

    cmpg-float v0, v14, v0

    if-gez v0, :cond_f9

    cmpg-float v0, v4, v11

    if-gez v0, :cond_f9

    if-eqz v8, :cond_e2

    array-length v0, v8

    if-ge v10, v0, :cond_e2

    aget v14, v8, v10

    const/4 v0, 0x0

    int-to-float v0, v0

    cmpl-float v0, v14, v0

    if-lez v0, :cond_e2

    const v0, 0x3f000000    # 0.5f

    mul-float v14, v14, v0

    sub-float v14, v4, v14

    goto :goto_e3

    :cond_e2
    move v14, v4

    :goto_e3
    const v0, 0x43020000    # 130.0f

    cmpg-float v0, v0, v14

    if-gtz v0, :cond_ed

    const v14, 0x43020000    # 130.0f

    :cond_ed
    move v11, v14

    mul-float v12, v11, v3

    add-float/2addr v12, v2

    mul-float/2addr v12, v11

    add-float/2addr v12, v1

    mul-float/2addr v12, v11

    const/4 v13, 0x1

    sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLastZE:F

    sput v12, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLastXE:F

    :cond_f9
    add-int/lit8 v10, v10, 0x1

    goto :goto_a6

    :cond_fc
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    if-eqz v6, :cond_1cf

    iget-object v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    if-eqz v7, :cond_1cf

    array-length v9, v6

    array-length v0, v7

    if-ne v9, v0, :cond_1cf

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    if-eqz v0, :cond_1cf

    array-length v14, v0

    array-length v10, v6

    if-le v10, v14, :cond_1cb

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    if-eqz v0, :cond_1cf

    array-length v14, v0

    if-le v10, v14, :cond_1cb

    const/4 v10, 0x0

    :goto_118
    if-ge v10, v9, :cond_1cf

    aget v4, v6, v10

    const v0, 0x40000000    # 2.0f

    cmpl-float v0, v4, v0

    if-lez v0, :cond_1cb

    const v0, 0x43160000    # 150.0f

    cmpg-float v0, v4, v0

    if-gez v0, :cond_1cb

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    aget-byte v14, v0, v10

    const/16 v0, 0xf

    if-ne v14, v0, :cond_133

    goto :goto_153

    :cond_133
    if-nez v14, :cond_1cb

    aget v0, v7, v10

    const v5, 0x40100000    # 2.25f

    cmpl-float v14, v0, v5

    if-lez v14, :cond_143

    cmpg-float v14, v0, v5

    if-gez v14, :cond_1cb

    goto :goto_148

    :cond_143
    neg-float v0, v0

    cmpl-float v14, v0, v5

    if-lez v14, :cond_1cb

    :goto_148
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    aget v0, v0, v10

    const v5, 0x3f000000    # 0.5f

    cmpl-float v14, v0, v5

    if-lez v14, :cond_1cb

    :goto_153
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    aget-byte v14, v0, v10

    const/16 v0, 0xf

    if-ne v14, v0, :cond_15f

    const v14, 0x41000000    # 8.0f

    goto :goto_162

    :cond_15f
    const v14, 0x40000000    # 2.0f

    :goto_162
    const v5, 0x41c80000    # 25.0f

    cmpl-float v0, v14, v5

    if-lez v0, :cond_16a

    move v14, v5

    :cond_16a
    mul-float v5, v4, v3

    add-float/2addr v5, v2

    mul-float/2addr v5, v4

    add-float/2addr v5, v1

    mul-float/2addr v5, v4

    const v0, 0x40a00000    # 5.0f

    cmpl-float v14, v5, v0

    if-lez v14, :cond_17c

    neg-float v14, v5

    cmpl-float v14, v14, v0

    if-lez v14, :cond_180

    :cond_17c
    const v5, 0x40a00000    # 5.0f

    goto :goto_183

    :cond_180
    const v5, -0x3f600000    # -5.0f

    :goto_183
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    aget v14, v0, v10

    sub-float/2addr v14, v5

    mul-float/2addr v14, v14

    const v0, 0x40800000    # 4.0f

    cmpg-float v0, v14, v0

    if-gez v0, :cond_1cb

    cmpg-float v0, v4, v11

    if-gez v0, :cond_1cb

    const v0, 0x3f000000    # 0.5f

    mul-float/2addr v14, v0

    sub-float v14, v4, v14

    const v0, 0x3e99999a    # 0.3f

    sub-float v14, v14, v0

    const v5, 0x43020000    # 130.0f

    cmpl-float v0, v5, v14

    if-gtz v0, :cond_1a7

    move v14, v5

    :cond_1a7
    move v11, v14

    mul-float v12, v11, v3

    add-float/2addr v12, v2

    mul-float/2addr v12, v11

    add-float/2addr v12, v1

    mul-float/2addr v12, v11

    const v0, 0x40a00000    # 5.0f

    cmpl-float v14, v12, v0

    if-lez v14, :cond_1ba

    neg-float v14, v12

    cmpl-float v14, v14, v0

    if-lez v14, :cond_1be

    :cond_1ba
    const v12, 0x40a00000    # 5.0f

    goto :goto_1c1

    :cond_1be
    const v12, -0x3f600000    # -5.0f

    :goto_1c1
    sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sAvoidZE:F

    sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobZE:F

    sput v12, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobXE:F

    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobHit:Z

    const/4 v13, 0x1

    :cond_1cb
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_118

    :cond_1cf
    if-eqz v13, :cond_1d8

    sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sAvoidZE:F

    const/16 v14, 0xa

    sput v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sHoldCnt:I

    goto :goto_1eb

    :cond_1d8
    sget v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sHoldCnt:I

    if-lez v14, :cond_1eb

    add-int/lit8 v14, v14, -0x1

    sput v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sHoldCnt:I

    sget v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLastZE:F

    sget v12, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLastXE:F

    const/4 v0, 0x0

    int-to-float v0, v0

    cmpl-float v0, v11, v0

    if-lez v0, :cond_1eb

    const/4 v13, 0x1

    :cond_1eb
    :goto_1eb
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[SR][STOP] hit="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " sobHit="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobHit:Z

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " stopD="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " lat="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " C1="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " C2="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " C3="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " sobRoot="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobZE:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " sobLat="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobXE:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " sLen="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    if-eqz v4, :cond_26a

    array-length v5, v4

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-lez v5, :cond_26a

    const/4 v5, 0x0

    aget v6, v4, v5

    const-string v4, " sx0="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    if-eqz v4, :cond_26a

    array-length v5, v4

    if-lez v5, :cond_26a

    const/4 v5, 0x0

    aget-byte v6, v4, v5

    const-string v4, " st0="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_26a
    const-string v4, " gear="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "SR"

    invoke-static {v5, v4}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v14, 0x0

    if-eqz v13, :cond_281

    const v5, 0x427c0000    # 63.0f

    div-float v5, v11, v5

    goto :goto_284

    :cond_281
    const v5, 0x40000000    # 2.0f

    :goto_284
    const/4 v10, 0x0

    :goto_285
    const/16 v9, 0x40

    if-ge v10, v9, :cond_2c9

    int-to-float v0, v10

    mul-float v6, v0, v5

    add-float/2addr v6, v14

    mul-float v0, v6, v3

    add-float/2addr v0, v2

    mul-float/2addr v0, v6

    add-float/2addr v0, v1

    mul-float/2addr v0, v6

    const/16 v9, 0x3f

    if-ne v10, v9, :cond_29a

    if-eqz v13, :cond_29a

    move v0, v12

    :cond_29a
    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    aput v6, v8, v10

    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    goto :goto_2b6

    const v1, 0x3e19999a    # 0.15f

    mul-float v4, v6, v1

    const v1, 0x3f4ccccd    # 0.8f

    add-float/2addr v4, v1

    neg-float v1, v4

    cmpl-float v9, v0, v4

    if-lez v9, :cond_2b1

    move v0, v4

    goto :goto_2b6

    :cond_2b1
    cmpl-float v9, v0, v1

    if-gez v9, :cond_2b6

    move v0, v1

    :cond_2b6
    :goto_2b6
    aput v0, v8, v10

    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    const/4 v9, 0x0

    aput v9, v8, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_285

    :cond_2c0
    const-string v0, "laneEquationC0_null"

    goto :goto_2cb

    :cond_2c3
    const-string v0, "laneState_null"

    goto :goto_2cb

    :cond_2c6
    const-string v0, "laneEquationC0_empty"

    goto :goto_2cb

    :cond_2c9
    const-string v0, "generated"

    :goto_2cb
    invoke-static {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->v19GridClip(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ssLogDecisionPts(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->debugSRD()V

    return-void
.end method

.method private static sAppendSR(Ljava/lang/String;)V
    .registers 7

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    if-eqz v0, :cond_9

    if-eqz p0, :cond_9

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method private static sCleanupSR()V
    .registers 9

    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Download/sr/log"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_36

    array-length v7, v0

    if-nez v7, :cond_36

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide v4, 0x240c8400

    sub-long v2, v2, v4

    const/4 v1, 0x0

    :goto_22
    if-ge v1, v7, :cond_36

    aget-object v6, v0, v1

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    cmp-long v8, v4, v2

    if-ltz v8, :cond_2f

    goto :goto_33

    :cond_2f
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    move-result v8

    :goto_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    :cond_36
    return-void
.end method

.method private static sEmitLogRows(Ljava/lang/String;)V
    .registers 2

    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sAppendSR(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_5

    :catch_4
    move-exception v0

    :goto_5
    :try_start_5
    const-string v0, "EnvironmentData"

    invoke-static {v0, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception v0

    return-void
.end method

.method private static sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I
    .registers 5

    if-nez p0, :cond_9

    const-string v0, " count=unknown recorded=0 missing=true values="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    return v0

    :cond_9
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    const/16 v1, 0x100

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const-string v2, " count="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " recorded="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " truncated="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-le v0, v1, :cond_2c

    const/4 v0, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v0, 0x0

    :goto_2d
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " values="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v1
.end method

.method private sLogCell(Ljava/lang/Object;IZ)Ljava/lang/String;
    .registers 5

    if-eqz p1, :cond_29

    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-ge p2, v0, :cond_2c

    instance-of v0, p1, [F

    if-eqz v0, :cond_15

    check-cast p1, [F

    aget v0, p1, p2

    invoke-direct {p0, p3, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->getStringByLogType(ZF)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_15
    instance-of v0, p1, [B

    if-eqz v0, :cond_20

    check-cast p1, [B

    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    goto :goto_24

    :cond_20
    check-cast p1, [I

    aget v0, p1, p2

    :goto_24
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_29
    const-string v0, "<null>"

    return-object v0

    :cond_2c
    const-string v0, "<short>"

    return-object v0
.end method

.method private static sLogZero(Ljava/lang/Object;I)Z
    .registers 4

    if-eqz p0, :cond_25

    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-ge p1, v0, :cond_25

    instance-of v0, p0, [F

    if-eqz v0, :cond_14

    check-cast p0, [F

    aget v0, p0, p1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    goto :goto_21

    :cond_14
    instance-of v0, p0, [B

    if-eqz v0, :cond_1d

    check-cast p0, [B

    aget-byte v0, p0, p1

    goto :goto_21

    :cond_1d
    check-cast p0, [I

    aget v0, p0, p1

    :goto_21
    if-nez v0, :cond_25

    const/4 v0, 0x1

    return v0

    :cond_25
    const/4 v0, 0x0

    return v0
.end method

.method private sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V
    .registers 15

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " atomicFrame=false timestampObserved="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " fieldCounts=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, p4

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_17
    if-ge v4, v3, :cond_38

    if-eqz v4, :cond_20

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_20
    aget-object v6, p4, v4

    if-nez v6, :cond_2a

    const-string v1, "unknown(null)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_35

    :cond_2a
    invoke-static {v6}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    :goto_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    :cond_38
    const-string v1, "] rowExtent=max(fieldCounts)="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " scanLimit=256 textBudget=16384 values=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x100

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_4e
    if-ge v4, v6, :cond_90

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/16 v2, 0x3b00

    if-gt v1, v2, :cond_90

    if-eqz p2, :cond_66

    const/4 v1, 0x0

    aget-object v1, p4, v1

    invoke-static {v1, v4}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogZero(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_66

    add-int/lit8 v7, v7, 0x1

    goto :goto_8d

    :cond_66
    if-eqz v8, :cond_6d

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6d
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x0

    :goto_76
    if-ge v9, v3, :cond_8b

    if-eqz v9, :cond_7f

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7f
    aget-object v1, p4, v9

    invoke-direct {p0, v1, v4, p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLogCell(Ljava/lang/Object;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_76

    :cond_8b
    add-int/lit8 v8, v8, 0x1

    :goto_8d
    add-int/lit8 v4, v4, 0x1

    goto :goto_4e

    :cond_90
    const-string v1, "] scanned="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " recorded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " filteredInScan="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " unscanned="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int v2, v5, v4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " truncated="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    if-eqz v2, :cond_bb

    const/4 v1, 0x1

    :cond_bb
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " scanCapped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    if-le v5, v6, :cond_c7

    const/4 v1, 0x1

    :cond_c7
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " textCapped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    if-ge v4, v6, :cond_d3

    const/4 v1, 0x1

    :cond_d3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_da
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_da} :catch_de

    invoke-static {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sEmitLogRows(Ljava/lang/String;)V

    return-void

    :catch_de
    move-exception v0

    const-string v0, " serializationError=true atomicFrame=false"

    invoke-virtual {p3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sEmitLogRows(Ljava/lang/String;)V

    return-void
.end method

.method private static sResolveLogPath()Ljava/lang/String;
    .registers 9

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd-HHmm"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/sdcard/Download/sr/log/sr_full_log_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide v4, 0x4c4b40

    cmp-long v6, v2, v4

    if-lez v6, :cond_5e

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd-HHmmss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/sdcard/Download/sr/log/sr_full_log_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".txt"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_5e
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    return-object v0
.end method

.method private ssLogDecisionPts(Ljava/lang/String;)V
    .registers 5

    :try_start_0
    const-string v0, "geom_decision_pts"

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "source=makeDecisionPts result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " n_x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " n_y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " n_z="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "geom_decision_pts"

    invoke-static {v2, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_48
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_48} :catch_49

    goto :goto_4a

    :catch_49
    move-exception v0

    :cond_4a
    :goto_4a
    return-void
.end method

.method private static ssLogGeom()V
    .registers 8

    const-string v0, "geom_sample"

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7c

    :try_start_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bandC0="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC0:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " bandC1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC1:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " bandC2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC2:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " bandC3="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC3:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " laneC0="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLaneC0:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " gridLo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " gridHi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " diN="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " holdCnt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sHoldCnt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sobHit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobHit:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "geom"

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7a
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_7a} :catch_7b

    goto :goto_7c

    :catch_7b
    move-exception v0

    :cond_7c
    :goto_7c
    return-void
.end method

.method private static v19GridClip(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V
    .registers 16

    const/4 v0, 0x0

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    if-eqz v1, :cond_ec

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    if-eqz v2, :cond_ec

    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    if-eqz v3, :cond_ec

    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    if-eqz v4, :cond_ec

    array-length v5, v1

    array-length v6, v2

    if-ne v5, v6, :cond_ec

    array-length v6, v3

    if-le v5, v6, :cond_ec

    array-length v6, v4

    if-le v5, v6, :cond_ec

    const/4 v6, 0x0

    :goto_20
    if-ge v6, v5, :cond_a8

    aget v7, v1, v6

    const v0, 0x40000000    # 2.0f

    cmpl-float v0, v7, v0

    if-lez v0, :cond_a4

    const v0, 0x42f00000    # 120.0f

    cmpg-float v0, v7, v0

    if-gez v0, :cond_a4

    aget-byte v8, v3, v6

    aget v9, v2, v6

    const v10, 0x40a00000    # 5.0f

    cmpl-float v0, v9, v10

    if-lez v0, :cond_42

    cmpg-float v0, v9, v10

    if-gez v0, :cond_a4

    goto :goto_47

    :cond_42
    neg-float v9, v9

    cmpl-float v0, v9, v10

    if-lez v0, :cond_a4

    :goto_47
    aget v9, v4, v6

    const v0, 0x3f000000    # 0.5f

    cmpl-float v0, v9, v0

    if-lez v0, :cond_a4

    const/16 v0, 0xf

    if-ne v8, v0, :cond_58

    const v9, 0x41000000    # 8.0f

    goto :goto_5b

    :cond_58
    const v9, 0x40000000    # 2.0f

    :goto_5b
    const v14, 0x3e800000    # 0.25f

    const/4 v4, 0x0

    int-to-float v10, v4

    :goto_60
    cmpl-float v0, v10, v9

    if-gez v0, :cond_a4

    const v0, 0x3f000000    # 0.5f

    mul-float/2addr v9, v0

    sub-float v11, v7, v9

    add-float/2addr v11, v10

    const v0, 0x4099999a    # 4.8f

    cmpl-float v0, v11, v0

    if-lez v0, :cond_a2

    const v0, 0x42f00000    # 120.0f

    cmpg-float v0, v11, v0

    if-gez v0, :cond_a2

    const v8, 0x40000000    # 2.0f

    const v0, 0x4099999a    # 4.8f

    sub-float v12, v11, v0

    div-float/2addr v12, v8

    float-to-int v12, v12

    const/16 v13, 0x0

    if-ltz v12, :cond_a2

    const/16 v13, 0x20

    const/16 v14, 0x1f

    if-ge v12, v13, :cond_97

    and-int/lit8 v13, v12, 0x1f

    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    shl-int v13, v13, v13

    or-int/2addr v0, v13

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    goto :goto_a2

    :cond_97
    add-int/lit8 v12, v12, -0x20

    and-int/lit8 v13, v12, 0x1f

    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    shl-int v13, v13, v13

    or-int/2addr v0, v13

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    :cond_a2
    :goto_a2
    add-float/2addr v10, v14

    goto :goto_60

    :cond_a4
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_20

    :cond_a8
    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    or-int/2addr v0, v1

    if-nez v0, :cond_b0

    goto :goto_d6

    :cond_b0
    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    const/4 v3, 0x0

    :goto_b5
    const/16 v4, 0x40

    if-ge v3, v4, :cond_d6

    const/16 v4, 0x20

    if-ge v3, v4, :cond_c4

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    and-int/lit8 v5, v3, 0x1f

    shl-int v5, v5, v5

    goto :goto_cc

    :cond_c4
    add-int/lit8 v5, v3, -0x20

    and-int/lit8 v5, v5, 0x1f

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    shl-int v5, v5, v5

    :goto_cc
    and-int/2addr v4, v5

    if-eqz v4, :cond_d3

    aget v6, v1, v3

    aput v6, v1, v3

    :cond_d3
    add-int/lit8 v3, v3, 0x1

    goto :goto_b5

    :cond_d6
    :goto_d6
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    const/16 v1, 0x3f

    aget v2, v0, v1

    const v3, 0x0

    sub-float v4, v2, v3

    const v5, 0x43020000    # 130.0f

    cmpl-float v6, v4, v5

    if-lez v6, :cond_ec

    add-float v2, v3, v5

    aput v2, v0, v1

    :cond_ec
    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public printDynamicObjs(ZZ)V
    .registers 6

    const/16 v0, 0xc

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    aput-object v2, v1, v0

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    aput-object v2, v1, v0

    const/4 v0, 0x3

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    aput-object v2, v1, v0

    const/4 v0, 0x4

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    aput-object v2, v1, v0

    const/4 v0, 0x5

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    aput-object v2, v1, v0

    const/4 v0, 0x6

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    aput-object v2, v1, v0

    const/4 v0, 0x7

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    aput-object v2, v1, v0

    const/16 v0, 0x8

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    aput-object v2, v1, v0

    const/16 v0, 0x9

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    aput-object v2, v1, v0

    const/16 v0, 0xa

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    aput-object v2, v1, v0

    const/16 v0, 0xb

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    aput-object v2, v1, v0

    const-string v0, "dobjs fields=id,type,brakeLightStatus,carLightStatus,x,y,z,length,width,height,heading,isHighlight"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public printLanes(ZZ)V
    .registers 6

    const/16 v0, 0xe

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    aput-object v2, v1, v0

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    aput-object v2, v1, v0

    const/4 v0, 0x3

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    aput-object v2, v1, v0

    const/4 v0, 0x4

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    aput-object v2, v1, v0

    const/4 v0, 0x5

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    aput-object v2, v1, v0

    const/4 v0, 0x6

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    aput-object v2, v1, v0

    const/4 v0, 0x7

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    aput-object v2, v1, v0

    const/16 v0, 0x8

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    aput-object v2, v1, v0

    const/16 v0, 0x9

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    aput-object v2, v1, v0

    const/16 v0, 0xa

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    aput-object v2, v1, v0

    const/16 v0, 0xb

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    aput-object v2, v1, v0

    const/16 v0, 0xc

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    aput-object v2, v1, v0

    const/16 v0, 0xd

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    aput-object v2, v1, v0

    const-string v0, "lanes fields=laneState,laneColor,laneType,laneID,laneEquationC0,laneEquationC1,laneEquationC2,laneEquationC3,laneWidth,laneLineWidth,laneStartX,laneStartY,laneEndX,laneEndY"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public printLog(ZZ)V
    .registers 4

    const-string v0, "env_print_sample"

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 315
    :cond_9
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;-><init>(Lcom/hozonauto/sr/unity/data/EnvironmentData;ZZ)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->postBackgroundTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public printSRLineObjs(ZZ)V
    .registers 6

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    aput-object v2, v1, v0

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    aput-object v2, v1, v0

    const-string v0, "SRLineObj fields=n_x,n_y,n_z"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public printStaticObjs(ZZ)V
    .registers 6

    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    aput-object v2, v1, v0

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    aput-object v2, v1, v0

    const/4 v0, 0x3

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    aput-object v2, v1, v0

    const/4 v0, 0x4

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    aput-object v2, v1, v0

    const-string v0, "sobjs fields=s_id,s_type,s_x,s_y,s_z"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 4

    .line 223
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    .line 224
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    .line 225
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    .line 226
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    .line 227
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    .line 228
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    .line 229
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    .line 230
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    .line 231
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    .line 232
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    .line 233
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    .line 234
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    .line 235
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    .line 236
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    .line 237
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    .line 238
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    .line 239
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    .line 240
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    .line 241
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    .line 242
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    .line 243
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    .line 244
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    .line 245
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    .line 246
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    .line 247
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    .line 248
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    .line 249
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    .line 250
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    .line 251
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    .line 252
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    .line 253
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    .line 254
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    .line 255
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    .line 256
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    .line 257
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    return-void
.end method

.method public sSrFrameTick()V
    .registers 5

    const/4 v1, 0x0

    const/16 v2, 0x0

    const/4 v3, 0x0

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    if-eqz v0, :cond_19

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSrFrameCnt:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSrFrameCnt:I

    const-string v2, "sr_full_sample"

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->logSRFull()V

    :cond_19
    return-void
.end method

.method public setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .registers 10

    .line 71
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->timestamp:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    .line 73
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->laneData:Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array;

    const/4 v1, 0x0

    if-eqz v0, :cond_e3

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;

    if-eqz v0, :cond_e3

    .line 75
    array-length v2, v0

    .line 76
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    .line 77
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    .line 78
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    .line 79
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    .line 80
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    .line 81
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    .line 82
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    .line 83
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    .line 84
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    .line 85
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    .line 86
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    .line 87
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    .line 88
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    .line 89
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    move v3, v1

    :goto_4b
    if-ge v3, v2, :cond_e3

    .line 91
    aget-object v4, v0, v3

    .line 92
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_state:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 93
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_color:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 94
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 95
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_ID:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 96
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C0:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    if-nez v3, :cond_85

    sput v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLaneC0:F

    .line 97
    :cond_85
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C1:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 98
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C2:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 99
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C3:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 100
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->laneWidth:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 101
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->laneLineWidth:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 102
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_start_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 103
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_start_Y:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 104
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_end_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 105
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_end_Y:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4b

    .line 108
    :cond_e3
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->dynamicSRData:Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array;

    if-eqz v0, :cond_1a1

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;

    if-eqz v0, :cond_1a1

    .line 110
    array-length v2, v0

    .line 111
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    .line 112
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    .line 113
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    .line 114
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    .line 115
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    .line 116
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    .line 117
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    .line 118
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    .line 119
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    .line 120
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    .line 121
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    .line 122
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    move v3, v1

    :goto_11d
    if-ge v3, v2, :cond_1a1

    .line 124
    aget-object v4, v0, v3

    .line 125
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->id:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v5, v3

    .line 126
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 127
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->brakeLightStatus:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 128
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->carLightStatus:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 129
    iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    .line 130
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 131
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 132
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    aput v5, v6, v3

    .line 133
    iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->obSize:Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;

    .line 134
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_length:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 135
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_width:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 136
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_height:Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    aput v5, v6, v3

    .line 137
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->heading:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 138
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->isHighlight:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_11d

    .line 142
    :cond_1a1
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->staticSRData:Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array;

    if-eqz v0, :cond_1fe

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;

    if-eqz v0, :cond_1fe

    .line 144
    array-length v2, v0

    .line 145
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    .line 146
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    .line 147
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    .line 148
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    .line 149
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    move v3, v1

    :goto_1bf
    if-ge v3, v2, :cond_1fe

    .line 151
    aget-object v4, v0, v3

    .line 152
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->id:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v5, v3

    .line 153
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 154
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v6, v6, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 155
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v6, v6, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 156
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1bf

    .line 160
    :cond_1fe
    iget-object p1, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->decisionInfo:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_Array;

    if-eqz p1, :cond_26c

    iget-object p1, p1, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    if-eqz p1, :cond_26c

    .line 162
    array-length v0, p1

    .line 163
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    .line 164
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    .line 165
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    new-array v2, v0, [F

    sput-object v2, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiX:[F

    new-array v2, v0, [F

    sput-object v2, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiY:[F

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    const/4 v3, 0x0

    sput-boolean v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sUseDecisionInfo:Z

    :goto_220
    if-ge v1, v0, :cond_272

    .line 167
    aget-object v2, p1, v1

    if-lez v1, :cond_243

    .line 168
    iget-object v3, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-double v3, v3

    const-wide/16 v5, 0x0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_243

    iget-object v3, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_243

    goto :goto_269

    .line 171
    :cond_243
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    iget-object v4, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v3, v1

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiX:[F

    aput v4, v3, v1

    .line 172
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    iget-object v4, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v3, v1

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiY:[F

    aput v4, v3, v1

    .line 173
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    iget-object v2, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    aput v2, v3, v1

    :goto_269
    add-int/lit8 v1, v1, 0x1

    goto :goto_220

    :cond_26c
    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sUseDecisionInfo:Z

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    goto :goto_272

    :cond_272
    :goto_272
    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->makeDecisionPts()V

    invoke-static {}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ssLogGeom()V

    .line 399
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 185
    iget-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 186
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 187
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 188
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 189
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 190
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 191
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 192
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 193
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 194
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 195
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 196
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 197
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 198
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 199
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 200
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 201
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 202
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 203
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 204
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 205
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 206
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 207
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 208
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 209
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 210
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 211
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 212
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 213
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 214
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 215
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 216
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 217
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 218
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 219
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    return-void
.end method
