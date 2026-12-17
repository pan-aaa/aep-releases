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

.field public ribbonFrame:J

.field private ribbonC:[F

.field private ribbonLastZE:F

.field private ribbonLastXE:F

.field private ribbonHold:I

.field private ribbonStop:F

.field private ribbonHit:Z

.field private ribbonSobHit:Z

.field private ribbonSobZE:F

.field private ribbonSobXE:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 295
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData$1;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData$1;-><init>()V

    sput-object v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 258
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    .line 259
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    .line 260
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    .line 261
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    .line 262
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    .line 263
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    .line 264
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    .line 265
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    .line 266
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    .line 267
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    .line 268
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    .line 269
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    .line 270
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    .line 271
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    .line 272
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    .line 273
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    .line 274
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    .line 275
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    .line 276
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    .line 277
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    .line 278
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    .line 279
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    .line 280
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    .line 281
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    .line 282
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    .line 283
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    .line 284
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    .line 285
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    .line 286
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    .line 287
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    .line 288
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    .line 289
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    .line 290
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    .line 291
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    .line 292
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public printDynamicObjs()V
    .locals 10

    .line 362
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    const-string v1, "EnvironmentData"

    if-eqz v0, :cond_4

    array-length v0, v0

    if-gez v0, :cond_0

    goto/16 :goto_2

    .line 366
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "timestamp:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 367
    iget-wide v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v2, ",dobjs:["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 368
    :goto_0
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    array-length v6, v5

    if-ge v3, v6, :cond_3

    .line 369
    aget v6, v5, v3

    if-nez v6, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 373
    :cond_1
    aget v5, v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    aget-byte v6, v6, v3

    .line 374
    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    aget-byte v6, v6, v3

    .line 375
    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    aget-byte v6, v6, v3

    .line 376
    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    aget v8, v8, v3

    .line 377
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aput-object v8, v7, v2

    const-string v8, "%4f"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    aget v9, v9, v3

    .line 378
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    aget v9, v9, v3

    .line 379
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    aget v9, v9, v3

    .line 380
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    aget v9, v9, v3

    .line 381
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    aget v9, v9, v3

    .line 382
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    aget v9, v9, v3

    .line 383
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    aget v7, v7, v3

    .line 384
    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 385
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    array-length v5, v5

    sub-int/2addr v5, v6

    if-ge v3, v5, :cond_2

    const-string v5, "|"

    .line 386
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_3
    const-string v2, "]"

    .line 389
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 390
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",invalid data count is "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    :goto_2
    const-string v0, "DynamicObjs : null"

    .line 363
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public printLanes()V
    .locals 10

    .line 323
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    const-string v1, "EnvironmentData"

    if-eqz v0, :cond_4

    array-length v0, v0

    if-gez v0, :cond_0

    goto/16 :goto_2

    .line 327
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "lanes:["

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 328
    :goto_0
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    array-length v5, v5

    if-ge v3, v5, :cond_3

    .line 329
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    aget-byte v6, v5, v3

    if-nez v6, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 333
    :cond_1
    aget-byte v5, v5, v3

    invoke-static {v5}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    aget-byte v6, v6, v3

    .line 334
    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    aget-byte v6, v6, v3

    .line 335
    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    aget-byte v6, v6, v3

    .line 336
    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    aget v8, v8, v3

    .line 337
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aput-object v8, v7, v2

    const-string v8, "%4f"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    aget v9, v9, v3

    .line 338
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    aget v9, v9, v3

    .line 339
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    aget v9, v9, v3

    .line 340
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    aget v9, v9, v3

    .line 341
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    aget v9, v9, v3

    .line 342
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    aget v9, v9, v3

    .line 343
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    aget v9, v9, v3

    .line 344
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    aget v9, v9, v3

    .line 345
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v5, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    aget v7, v7, v3

    .line 346
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v5, v2

    invoke-static {v8, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 347
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    array-length v5, v5

    sub-int/2addr v5, v6

    if-ge v3, v5, :cond_2

    const-string v5, "|"

    .line 348
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_3
    const-string v2, "]"

    .line 351
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 352
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",invalid data count is "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    :goto_2
    const-string v0, "printLanes : null"

    .line 324
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public printLog()V
    .locals 1

    .line 308
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;-><init>(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->postBackgroundTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public printSRLineObjs()V
    .locals 10

    .line 430
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    const-string v1, "EnvironmentData"

    if-eqz v0, :cond_4

    array-length v0, v0

    if-gez v0, :cond_0

    goto/16 :goto_2

    .line 434
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "SRLineObj:["

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 435
    :goto_0
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    array-length v6, v5

    if-ge v3, v6, :cond_3

    .line 436
    aget v6, v5, v3

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-nez v6, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    .line 440
    aget v5, v5, v3

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v7, v2

    const-string v5, "%4f"

    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v7, ","

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v8, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    aget v9, v9, v3

    .line 441
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v8, v2

    invoke-static {v5, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v8, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    aget v9, v9, v3

    .line 442
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v8, v2

    invoke-static {v5, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 443
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    array-length v5, v5

    sub-int/2addr v5, v6

    if-ge v3, v5, :cond_2

    const-string v5, "|"

    .line 444
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const-string v2, "]"

    .line 447
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 448
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",invalid data count is "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    :goto_2
    const-string v0, "SRLineObj : null"

    .line 431
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public printStaticObjs()V
    .locals 10

    .line 400
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    const-string v1, "EnvironmentData"

    if-eqz v0, :cond_4

    array-length v0, v0

    if-gez v0, :cond_0

    goto/16 :goto_2

    .line 404
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "sobjs:["

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 405
    :goto_0
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    array-length v6, v5

    if-ge v3, v6, :cond_3

    .line 406
    aget v6, v5, v3

    if-nez v6, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 410
    :cond_1
    aget v5, v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    aget-byte v6, v6, v3

    .line 411
    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    aget v8, v8, v3

    .line 412
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aput-object v8, v7, v2

    const-string v8, "%4f"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    aget v9, v9, v3

    .line 413
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    aget v9, v9, v3

    .line 414
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 415
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    array-length v5, v5

    sub-int/2addr v5, v6

    if-ge v3, v5, :cond_2

    const-string v5, "|"

    .line 416
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const-string v2, "]"

    .line 419
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 420
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",invalid data count is "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    :goto_2
    const-string v0, "StaticObjs : null"

    .line 401
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 2

    .line 220
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    .line 221
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    .line 222
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    .line 223
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    .line 224
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    .line 225
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    .line 226
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    .line 227
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    .line 228
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    .line 229
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    .line 230
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    .line 231
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    .line 232
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    .line 233
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    .line 234
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    .line 235
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    .line 236
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    .line 237
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    .line 238
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    .line 239
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    .line 240
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    .line 241
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    .line 242
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    .line 243
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    .line 244
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    .line 245
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    .line 246
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    .line 247
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    .line 248
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    .line 249
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    .line 250
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    .line 251
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    .line 252
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    .line 253
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    .line 254
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    return-void
.end method

.method public setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .locals 8

    .line 68
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->timestamp:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    .line 70
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->laneData:Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;

    if-eqz v0, :cond_0

    .line 72
    array-length v2, v0

    .line 73
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    .line 74
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    .line 75
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    .line 76
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    .line 77
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    .line 78
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    .line 79
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    .line 80
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    .line 81
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    .line 82
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    .line 83
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    .line 84
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    .line 85
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    .line 86
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_0

    .line 88
    aget-object v4, v0, v3

    .line 89
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_state:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 90
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_color:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 91
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 92
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_ID:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 93
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C0:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 94
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C1:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 95
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C2:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 96
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_equation_C3:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 97
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->laneWidth:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 98
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->laneLineWidth:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 99
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_start_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 100
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_start_Y:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 101
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_end_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 102
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;->lane_end_Y:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 105
    :cond_0
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->dynamicSRData:Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;

    if-eqz v0, :cond_1

    .line 107
    array-length v2, v0

    .line 108
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    .line 109
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    .line 110
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    .line 111
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    .line 112
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    .line 113
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    .line 114
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    .line 115
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    .line 116
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    .line 117
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    .line 118
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    .line 119
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    move v3, v1

    :goto_1
    if-ge v3, v2, :cond_1

    .line 121
    aget-object v4, v0, v3

    .line 122
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->id:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v5, v3

    .line 123
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 124
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->brakeLightStatus:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 125
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->carLightStatus:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 126
    iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    .line 127
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 128
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 129
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    aput v5, v6, v3

    .line 130
    iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->obSize:Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;

    .line 131
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_length:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 132
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_width:Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    aput v7, v6, v3

    .line 133
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;->obSize_height:Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    aput v5, v6, v3

    .line 134
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->heading:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 135
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;->isHighlight:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 139
    :cond_1
    iget-object v0, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->staticSRData:Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;

    if-eqz v0, :cond_2

    .line 141
    array-length v2, v0

    .line 142
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    .line 143
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    .line 144
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    .line 145
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    .line 146
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    move v3, v1

    :goto_2
    if-ge v3, v2, :cond_2

    .line 148
    aget-object v4, v0, v3

    .line 149
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->id:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v5, v3

    .line 150
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->type:Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v5, v3

    .line 151
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v6, v6, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 152
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v6, v6, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aput v6, v5, v3

    .line 153
    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;->localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 157
    :cond_2
    iget-object p1, p1, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;->decisionInfo:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_Array;

    if-eqz p1, :cond_4

    iget-object p1, p1, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_Array;->data:[Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;

    if-eqz p1, :cond_4

    .line 159
    array-length v0, p1

    .line 160
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    .line 161
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    .line 162
    new-array v2, v0, [F

    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    :goto_3
    if-ge v1, v0, :cond_4

    .line 164
    aget-object v2, p1, v1

    if-lez v1, :cond_3

    .line 165
    iget-object v3, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-double v3, v3

    const-wide/16 v5, 0x0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_3

    goto :goto_4

    .line 168
    :cond_3
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    iget-object v4, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_X:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v3, v1

    .line 169
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    iget-object v4, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Y:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v3, v1

    .line 170
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    iget-object v2, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;->posCoordLoca_Z:Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    aput v2, v3, v1

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F
    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F
    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F
    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B
    invoke-static {v0, v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->sample([F[F[F[F[B)V

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->generate()Z
    move-result v0
    if-nez v0, :generate_band
    const/4 v0, 0x0
    iput v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHold:I
    return-void

    :generate_band
    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->makeRibbonPoints()V

    return-void
.end method

.method public inheritRibbonState(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V
    .locals 1

    if-eqz p1, :done
    iget v0, p1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonLastZE:F
    iput v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonLastZE:F
    iget v0, p1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonLastXE:F
    iput v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonLastXE:F
    iget v0, p1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHold:I
    iput v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHold:I
    :done
    return-void
.end method

.method private static ribbonFinite(F)Z
    .locals 1

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z
    move-result v0
    if-nez v0, :invalid
    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z
    move-result v0
    if-nez v0, :invalid
    const/4 v0, 0x1
    return v0
    :invalid
    const/4 v0, 0x0
    return v0
.end method

.method private ribbonPoly(F)F
    .locals 3

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonC:[F
    const/4 v1, 0x3
    aget v2, v0, v1
    mul-float/2addr v2, p1
    const/4 v1, 0x2
    aget v1, v0, v1
    add-float/2addr v2, v1
    mul-float/2addr v2, p1
    const/4 v1, 0x1
    aget v1, v0, v1
    add-float/2addr v2, v1
    mul-float/2addr v2, p1
    const/4 v1, 0x0
    aget v0, v0, v1
    add-float/2addr v2, v0
    return v2
.end method

.method private static ribbonClamp5(F)F
    .locals 1

    const/high16 v0, -0x3f600000
    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F
    move-result p0
    const/high16 v0, 0x40a00000
    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F
    move-result p0
    return p0
.end method

.method private ribbonDiag(I[F)V
    .locals 2

    iget-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFrame:J
    invoke-static {p1, v0, v1, p2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbon(IJ[F)V
    return-void
.end method

.method private ribbonChooseLane()V
    .locals 13

    const/4 v0, 0x4
    new-array v0, v0, [F
    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonC:[F
    const/4 v1, -0x1
    const/4 v2, -0x1
    const/4 v3, 0x0
    const/4 v5, 0x0
    const/4 v12, 0x0
    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B
    if-eqz v4, :summary
    array-length v5, v4
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F
    if-eqz v6, :summary
    array-length v7, v6
    if-ne v7, v5, :summary
    iget-object v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F
    if-eqz v7, :summary
    array-length v8, v7
    if-ne v8, v5, :summary
    iget-object v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F
    if-eqz v7, :summary
    array-length v8, v7
    if-ne v8, v5, :summary
    iget-object v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F
    if-eqz v7, :summary
    array-length v8, v7
    if-ne v8, v5, :summary
    const/4 v12, 0x1
    const/4 v7, 0x0
    :scan
    if-ge v7, v5, :combine
    aget-byte v8, v4, v7
    const/4 v9, 0x1
    if-ne v8, v9, :next
    aget v8, v6, v7
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F
    move-result v9
    const/high16 v10, 0x40800000
    cmpg-float v9, v9, v10
    if-gtz v9, :next
    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F
    aget v9, v9, v7
    invoke-static {v9}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F
    aget v9, v9, v7
    invoke-static {v9}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    iget-object v9, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F
    aget v9, v9, v7
    invoke-static {v9}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    add-int/lit8 v3, v3, 0x1
    const/4 v9, 0x0
    cmpl-float v9, v8, v9
    if-gtz v9, :positive
    if-ltz v1, :take_left
    aget v9, v6, v1
    cmpg-float v9, v8, v9
    if-lez v9, :next
    :take_left
    move v1, v7
    goto :next
    :positive
    if-ltz v2, :take_right
    aget v9, v6, v2
    cmpl-float v9, v8, v9
    if-gez v9, :next
    :take_right
    move v2, v7
    :next
    add-int/lit8 v7, v7, 0x1
    goto :scan
    :combine
    const/4 v7, 0x0
    :coefficient
    const/4 v8, 0x4
    if-ge v7, v8, :summary
    if-eqz v7, :c0
    const/4 v8, 0x1
    if-eq v7, v8, :c1
    const/4 v8, 0x2
    if-eq v7, v8, :c2
    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F
    goto :value
    :c2
    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F
    goto :value
    :c1
    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F
    goto :value
    :c0
    move-object v8, v6
    :value
    const/4 v9, 0x0
    if-ltz v1, :right_only
    aget v9, v8, v1
    if-ltz v2, :store
    aget v10, v8, v2
    const/high16 v11, 0x40000000
    div-float/2addr v9, v11
    div-float/2addr v10, v11
    add-float/2addr v9, v10
    goto :store
    :right_only
    if-ltz v2, :store
    aget v9, v8, v2
    :store
    aput v9, v0, v7
    add-int/lit8 v7, v7, 0x1
    goto :coefficient
    :summary
    iget-wide v10, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFrame:J
    invoke-static {v10, v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->details(J)Z
    move-result v10
    if-nez v10, :lane_details
    return-void
    :lane_details
    const/16 v4, 0x9
    new-array v4, v4, [F
    const/4 v5, 0x0
    int-to-float v6, v1
    aput v6, v4, v5
    const/4 v5, 0x1
    int-to-float v6, v2
    aput v6, v4, v5
    const/4 v5, 0x2
    int-to-float v6, v3
    aput v6, v4, v5
    const/4 v5, 0x0
    :copy_summary
    const/4 v6, 0x4
    if-ge v5, v6, :zero_summary
    aget v6, v0, v5
    add-int/lit8 v7, v5, 0x3
    aput v6, v4, v7
    add-int/lit8 v5, v5, 0x1
    goto :copy_summary
    :zero_summary
    const/4 v5, 0x0
    if-ltz v1, :lane_emit
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F
    aget v6, v6, v1
    cmpl-float v6, v6, v5
    if-nez v6, :lane_emit
    const/high16 v5, 0x3f800000
    :lane_emit
    const/4 v6, 0x7
    aput v5, v4, v6
    const/16 v6, 0x8
    int-to-float v7, v12
    aput v7, v4, v6
    const/4 v5, 0x1
    invoke-direct {p0, v5, v4}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonDiag(I[F)V
    return-void
.end method

.method private ribbonDynamic()Z
    .locals 12

    const/4 v0, 0x0
    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F
    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F
    if-eqz v1, :done
    if-eqz v2, :done
    array-length v3, v1
    array-length v4, v2
    if-ne v3, v4, :done
    const/4 v4, 0x0
    const v5, 0x43160000
    :scan
    if-ge v4, v3, :done
    aget v6, v1, v4
    invoke-static {v6}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v7
    if-eqz v7, :next
    const/high16 v7, 0x40000000
    cmpg-float v7, v6, v7
    if-lez v7, :next
    const v7, 0x43160000
    cmpg-float v7, v6, v7
    if-gez v7, :next
    cmpg-float v7, v6, v5
    if-gez v7, :next
    invoke-direct {p0, v6}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonPoly(F)F
    move-result v7
    invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v8
    if-eqz v8, :next
    aget v8, v2, v4
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    sub-float/2addr v8, v7
    mul-float/2addr v8, v8
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v7
    if-eqz v7, :next
    const/high16 v7, 0x40800000
    cmpg-float v7, v8, v7
    if-gez v7, :next
    move v7, v6
    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F
    if-eqz v8, :cap
    array-length v9, v8
    if-ge v4, v9, :cap
    aget v8, v8, v4
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    const/4 v9, 0x0
    cmpl-float v9, v8, v9
    if-lez v9, :cap
    const/high16 v9, 0x40000000
    div-float/2addr v8, v9
    sub-float/2addr v7, v8
    :cap
    const v8, 0x43020000
    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F
    move-result v7
    invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v8
    if-eqz v8, :next
    invoke-direct {p0, v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonPoly(F)F
    move-result v8
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    iput v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonStop:F
    iput v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonLastZE:F
    iput v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonLastXE:F
    move v5, v6
    const/4 v0, 0x1
    :next
    add-int/lit8 v4, v4, 0x1
    goto :scan
    :done
    return v0
.end method

.method private ribbonStatic()Z
    .locals 13

    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonSobHit:Z
    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F
    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B
    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F
    if-eqz v1, :done
    if-eqz v2, :done
    if-eqz v3, :done
    if-eqz v4, :done
    array-length v5, v1
    array-length v6, v2
    if-ne v5, v6, :done
    array-length v6, v3
    if-lt v6, v5, :done
    array-length v6, v4
    if-lt v6, v5, :done
    const/4 v6, 0x0
    :scan
    if-ge v6, v5, :done
    aget v7, v1, v6
    invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v8
    if-eqz v8, :next
    aget v8, v2, v6
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v8
    if-eqz v8, :next
    const/high16 v8, 0x40000000
    cmpg-float v8, v7, v8
    if-lez v8, :next
    const v8, 0x43160000
    cmpg-float v8, v7, v8
    if-gez v8, :next
    iget v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonStop:F
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    cmpg-float v8, v7, v8
    if-gez v8, :next
    aget-byte v8, v3, v6
    const/16 v9, 0xf
    if-eq v8, v9, :residual
    if-nez v8, :next
    aget v8, v2, v6
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F
    move-result v8
    const v9, 0x40100000
    cmpg-float v8, v8, v9
    if-gez v8, :next
    aget v8, v4, v6
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    const/high16 v9, 0x3f000000
    cmpl-float v8, v8, v9
    if-lez v8, :next
    :residual
    invoke-direct {p0, v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonPoly(F)F
    move-result v8
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonClamp5(F)F
    move-result v8
    aget v9, v2, v6
    sub-float/2addr v9, v8
    mul-float/2addr v9, v9
    invoke-static {v9}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v8
    if-eqz v8, :next
    const/high16 v8, 0x40800000
    cmpg-float v8, v9, v8
    if-gez v8, :next
    const/high16 v8, 0x3f000000
    mul-float/2addr v9, v8
    sub-float/2addr v7, v9
    const v8, 0x3e99999a
    sub-float/2addr v7, v8
    const v8, 0x43020000
    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F
    move-result v7
    invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v8
    if-eqz v8, :next
    invoke-direct {p0, v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonPoly(F)F
    move-result v8
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v9
    if-eqz v9, :next
    invoke-static {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonClamp5(F)F
    move-result v8
    iput v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonStop:F
    iput v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonSobZE:F
    iput v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonSobXE:F
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonSobHit:Z
    :next
    add-int/lit8 v6, v6, 0x1
    goto :scan
    :done
    return v0
.end method

.method private makeRibbonPoints()V
    .locals 13

    :try_start
    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonChooseLane()V
    const v0, 0x43020000
    iput v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonStop:F
    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonDynamic()Z
    move-result v0
    iput-boolean v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHit:Z
    const/4 v1, 0x0
    if-nez v0, :static
    iget v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHold:I
    if-lez v2, :static
    add-int/lit8 v2, v2, -0x1
    iput v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHold:I
    if-lez v2, :static
    iget v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonLastZE:F
    invoke-static {v2}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v3
    if-eqz v3, :static
    const/4 v3, 0x0
    cmpg-float v3, v2, v3
    if-lez v3, :static
    iput v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonStop:F
    const/4 v1, 0x1
    iput-boolean v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHit:Z
    :static
    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonStatic()Z
    move-result v2
    if-eqz v0, :mark_endpoint
    const/16 v3, 0xa
    iput v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHold:I
    :mark_endpoint
    or-int v3, v0, v2
    if-eqz v3, :endpoint_summary
    const/4 v3, 0x1
    iput-boolean v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHit:Z
    :endpoint_summary
    iget-wide v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFrame:J
    invoke-static {v3, v4}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->details(J)Z
    move-result v3
    if-eqz v3, :build_points
    const/16 v3, 0xb
    new-array v3, v3, [F
    const/4 v4, 0x0
    int-to-float v5, v0
    aput v5, v3, v4
    const/4 v4, 0x1
    int-to-float v5, v1
    aput v5, v3, v4
    const/4 v4, 0x2
    int-to-float v5, v2
    aput v5, v3, v4
    const/4 v4, 0x3
    iget v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHold:I
    int-to-float v5, v5
    aput v5, v3, v4
    const/4 v4, 0x4
    iget v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonStop:F
    aput v5, v3, v4
    const/4 v4, 0x5
    invoke-direct {p0, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonPoly(F)F
    move-result v6
    invoke-static {v6}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonClamp5(F)F
    move-result v6
    aput v6, v3, v4
    const/4 v4, 0x6
    iget v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonLastZE:F
    aput v6, v3, v4
    const/4 v4, 0x7
    iget v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonLastXE:F
    aput v6, v3, v4
    const/16 v4, 0x8
    iget v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonSobZE:F
    aput v6, v3, v4
    const/16 v4, 0x9
    iget v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonSobXE:F
    aput v6, v3, v4
    const/16 v4, 0xa
    const/4 v6, 0x0
    cmpg-float v5, v5, v6
    if-gtz v5, :positive_endpoint
    const/high16 v6, 0x3f800000
    :positive_endpoint
    aput v6, v3, v4
    const/4 v4, 0x2
    invoke-direct {p0, v4, v3}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonDiag(I[F)V
    :build_points
    const/16 v0, 0x40
    new-array v1, v0, [F
    new-array v2, v0, [F
    new-array v3, v0, [F
    const/high16 v4, 0x40000000
    iget-boolean v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonHit:Z
    if-eqz v5, :generate
    iget v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonStop:F
    const/high16 v5, 0x427c0000
    div-float/2addr v4, v5
    :generate
    const/4 v5, 0x0
    :point
    if-ge v5, v0, :commit
    int-to-float v6, v5
    mul-float/2addr v6, v4
    invoke-static {v6}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v8
    if-eqz v8, :invalid_points
    invoke-direct {p0, v6}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonPoly(F)F
    move-result v7
    invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v8
    if-eqz v8, :invalid_points
    const v8, 0x3e19999a
    mul-float/2addr v8, v6
    const v9, 0x3f4ccccd
    add-float/2addr v8, v9
    neg-float v9, v8
    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F
    move-result v7
    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F
    move-result v7
    invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFinite(F)Z
    move-result v8
    if-eqz v8, :invalid_points
    aput v6, v1, v5
    aput v7, v2, v5
    add-int/lit8 v5, v5, 0x1
    goto :point
    :commit
    iput-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F
    iput-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F
    iput-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F
    const/4 v0, 0x3
    invoke-virtual {p0, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonSnapshot(I)V
    goto :done
    :invalid_points
    const/4 v0, 0x5
    const/4 v1, 0x0
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonDiag(I[F)V
    :try_end
    goto :done
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :failure
    :failure
    move-exception v0
    const/4 v0, 0x5
    const/4 v1, 0x0
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonDiag(I[F)V
    :done
    return-void
.end method

.method public ribbonSnapshot(I)V
    .locals 8

    iget-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFrame:J
    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->details(J)Z
    move-result v0
    if-nez v0, :snapshot_details
    return-void
    :snapshot_details
    const/16 v0, 0xa
    new-array v0, v0, [F
    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F
    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F
    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F
    const/4 v4, 0x0
    if-eqz v1, :emit
    if-eqz v2, :emit
    if-eqz v3, :emit
    array-length v5, v1
    int-to-float v6, v5
    aput v6, v0, v4
    array-length v6, v2
    const/4 v7, 0x1
    int-to-float v6, v6
    aput v6, v0, v7
    array-length v6, v3
    const/4 v7, 0x2
    int-to-float v6, v6
    aput v6, v0, v7
    if-lez v5, :emit
    array-length v6, v2
    if-ne v5, v6, :emit
    array-length v6, v3
    if-ne v5, v6, :emit
    aget v6, v1, v4
    const/4 v7, 0x3
    aput v6, v0, v7
    aget v6, v2, v4
    const/4 v7, 0x4
    aput v6, v0, v7
    aget v6, v3, v4
    const/4 v7, 0x5
    aput v6, v0, v7
    add-int/lit8 v5, v5, -0x1
    aget v6, v1, v5
    const/4 v7, 0x6
    aput v6, v0, v7
    aget v6, v2, v5
    const/4 v7, 0x7
    aput v6, v0, v7
    aget v6, v3, v5
    const/16 v7, 0x8
    aput v6, v0, v7
    :emit
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonDiag(I[F)V
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 182
    iget-wide v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->timestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 183
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 184
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 185
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 186
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 187
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 188
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 189
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 190
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 191
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 192
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 193
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 194
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 195
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 196
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 197
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 198
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 199
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 200
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 201
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 202
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 203
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 204
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 205
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 206
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 207
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 208
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 209
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 210
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 211
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 212
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 213
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 214
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 215
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 216
    iget-object p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    return-void
.end method
