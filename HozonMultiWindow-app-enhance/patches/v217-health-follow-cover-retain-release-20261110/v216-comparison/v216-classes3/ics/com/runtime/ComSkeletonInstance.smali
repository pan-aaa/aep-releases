.class public Lics/com/runtime/ComSkeletonInstance;
.super Ljava/lang/Object;
.source "ComSkeletonInstance.java"

# interfaces
.implements Lics/com/runtime/ComTransportSkeletonCallback;


# static fields
.field protected static final TAG:Ljava/lang/String; = "ics_com_Skeleton"


# instance fields
.field private mFieldGetReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

.field private mFieldSetReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

.field private mHandler:Landroid/os/Handler;

.field private mManifest:Lics/com/runtime/ComTransportManifest;

.field private mMethodReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

.field private mReader:Lics/com/serialization/someip/SomeIPStreamReader;

.field private mServiceState:Ljava/lang/Integer;

.field private mStateChangeCallback:Lics/com/runtime/ComSkeletonStateChangedCallback;

.field private mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

.field private mWriter:Lics/com/serialization/someip/SomeIPStreamWriter;


# direct methods
.method public constructor <init>(Lics/com/runtime/InstanceHandle;Landroid/os/Looper;)V
    .registers 16

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ics_com_Skeleton"

    const-string v1, "ComSkeletonInstance: start"

    .line 32
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Lics/com/runtime/ComTransportManager;->makeSkeleton(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportSkeleton;

    move-result-object v1

    iput-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    .line 34
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object v1

    iget-object p1, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lics/com/runtime/ComTransportManager;->queryManifest(Ljava/lang/String;)Lics/com/runtime/ComTransportManifest;

    move-result-object p1

    iput-object p1, p0, Lics/com/runtime/ComSkeletonInstance;->mManifest:Lics/com/runtime/ComTransportManifest;

    if-eqz p1, :cond_66

    .line 36
    iget-object p1, p1, Lics/com/runtime/ComTransportManifest;->fields:[Ljava/lang/String;

    array-length p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 37
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mManifest:Lics/com/runtime/ComTransportManifest;

    iget-object v1, v1, Lics/com/runtime/ComTransportManifest;->methods:[Ljava/lang/String;

    array-length v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 38
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ComSkeletonInstance: mFilesSize is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ". mMethodSize is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    new-array v1, v1, [Lics/com/runtime/ComSkeletonRequestCallback;

    iput-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mMethodReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

    .line 40
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    new-array v1, v1, [Lics/com/runtime/ComSkeletonRequestCallback;

    iput-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mFieldGetReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

    .line 41
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    new-array p1, p1, [Lics/com/runtime/ComSkeletonRequestCallback;

    iput-object p1, p0, Lics/com/runtime/ComSkeletonInstance;->mFieldSetReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

    .line 43
    :cond_66
    iget-object p1, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-eqz p1, :cond_74

    const-string p1, "ComSkeletonInstance: setcallback"

    .line 44
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    iget-object p1, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    invoke-virtual {p1, p0}, Lics/com/runtime/ComTransportSkeleton;->setCallback(Lics/com/runtime/ComTransportSkeletonCallback;)V

    .line 47
    :cond_74
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lics/com/runtime/ComSkeletonInstance;->mHandler:Landroid/os/Handler;

    .line 48
    new-instance p1, Lics/com/serialization/someip/SomeIPTransformProperty;

    sget-object v2, Lics/com/serialization/common/Alignment;->ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;

    sget-object v3, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    sget-object v5, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_16BIT:Lics/com/serialization/common/LengthFieldSize;

    sget-object v6, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    sget-object v7, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_16BIT:Lics/com/serialization/common/LengthFieldSize;

    sget-object v8, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    sget-object v9, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_8BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v12}, Lics/com/serialization/someip/SomeIPTransformProperty;-><init>(Lics/com/serialization/common/Alignment;Ljava/nio/ByteOrder;Ljava/nio/charset/Charset;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/UnionTypeFieldSize;ZZZ)V

    .line 53
    new-instance p2, Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-direct {p2, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;-><init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V

    iput-object p2, p0, Lics/com/runtime/ComSkeletonInstance;->mWriter:Lics/com/serialization/someip/SomeIPStreamWriter;

    .line 54
    new-instance p2, Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-direct {p2, p1}, Lics/com/serialization/someip/SomeIPStreamReader;-><init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V

    iput-object p2, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    const-string p1, "ComSkeletonInstance: end"

    .line 55
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic access$000(Lics/com/runtime/ComSkeletonInstance;)Lics/com/runtime/ComSkeletonStateChangedCallback;
    .registers 1

    .line 18
    iget-object p0, p0, Lics/com/runtime/ComSkeletonInstance;->mStateChangeCallback:Lics/com/runtime/ComSkeletonStateChangedCallback;

    return-object p0
.end method

.method static synthetic access$100(Lics/com/runtime/ComSkeletonInstance;)[Lics/com/runtime/ComSkeletonRequestCallback;
    .registers 1

    .line 18
    iget-object p0, p0, Lics/com/runtime/ComSkeletonInstance;->mMethodReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

    return-object p0
.end method

.method static synthetic access$200(Lics/com/runtime/ComSkeletonInstance;)Lics/com/serialization/someip/SomeIPStreamReader;
    .registers 1

    .line 18
    iget-object p0, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    return-object p0
.end method

.method static synthetic access$300(Lics/com/runtime/ComSkeletonInstance;)Lics/com/runtime/ErrorCode;
    .registers 1

    .line 18
    invoke-direct {p0}, Lics/com/runtime/ComSkeletonInstance;->createErrorCode()Lics/com/runtime/ErrorCode;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lics/com/runtime/ComSkeletonInstance;)[Lics/com/runtime/ComSkeletonRequestCallback;
    .registers 1

    .line 18
    iget-object p0, p0, Lics/com/runtime/ComSkeletonInstance;->mFieldSetReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

    return-object p0
.end method

.method static synthetic access$500(Lics/com/runtime/ComSkeletonInstance;)[Lics/com/runtime/ComSkeletonRequestCallback;
    .registers 1

    .line 18
    iget-object p0, p0, Lics/com/runtime/ComSkeletonInstance;->mFieldGetReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

    return-object p0
.end method

.method private createErrorCode()Lics/com/runtime/ErrorCode;
    .registers 10

    .line 330
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    const/4 v1, 0x0

    const-string v2, "ics_com_Skeleton"

    if-nez v0, :cond_d

    const-string v0, "createErrorCode: mReader is null"

    .line 331
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 341
    :cond_d
    invoke-virtual {v0}, Lics/com/serialization/someip/SomeIPStreamReader;->readInt()I

    move-result v0

    .line 342
    iget-object v3, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v3}, Lics/com/serialization/someip/SomeIPStreamReader;->readByte()B

    move-result v3

    .line 343
    iget-object v4, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v4}, Lics/com/serialization/someip/SomeIPStreamReader;->readShort()S

    move-result v4

    .line 344
    iget-object v5, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v5}, Lics/com/serialization/someip/SomeIPStreamReader;->readLong()J

    move-result-wide v5

    .line 345
    iget-object v7, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v7}, Lics/com/serialization/someip/SomeIPStreamReader;->readInt()I

    move-result v7

    const/4 v8, 0x1

    if-ne v3, v8, :cond_35

    const/16 v3, 0xe

    if-ne v0, v3, :cond_35

    const/16 v0, 0xc

    if-ne v4, v0, :cond_35

    goto :goto_36

    :cond_35
    const/4 v8, 0x0

    :goto_36
    if-nez v8, :cond_3e

    const-string v0, "createErrorCode: failed, inconsistent data"

    .line 351
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 354
    :cond_3e
    sget-object v0, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v3, v5

    if-nez v0, :cond_5f

    .line 355
    invoke-static {v7}, Lics/com/runtime/ComError;->getErrorCode(I)Lics/com/runtime/ErrorCode;

    move-result-object v0

    .line 356
    invoke-virtual {v0}, Lics/com/runtime/ErrorCode;->getCode()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_59

    return-object v0

    :cond_59
    const-string v0, "createErrorCode: failed, ComError is unKnown"

    .line 359
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 364
    :cond_5f
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lics/com/runtime/ComErrorDomainsRegistry;->getDomain(Ljava/lang/Long;)Lics/com/runtime/ErrorDomain;

    move-result-object v0

    if-eqz v0, :cond_7a

    .line 366
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lics/com/runtime/ErrorDomain;->getErrorCode(Ljava/lang/Integer;)Lics/com/runtime/ErrorCode;

    move-result-object v0

    if-eqz v0, :cond_74

    return-object v0

    :cond_74
    const-string v0, "createErrorCode: failed, errorCode is null"

    .line 370
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 375
    :cond_7a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "createErrorCode: failed, errorDomain is null, domain_value: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private createErrorCode(Lics/com/runtime/ErrorCode;)[B
    .registers 6

    const-string v0, "ics_com_Skeleton"

    const-string v1, "createErrorCode: start"

    .line 197
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mWriter:Lics/com/serialization/someip/SomeIPStreamWriter;

    if-nez v1, :cond_12

    const-string p1, "createErrorCode: mTransSkeleton is null"

    .line 199
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    :cond_12
    const/16 v0, 0xc

    const-wide/16 v2, 0xe

    long-to-int v2, v2

    .line 205
    invoke-virtual {v1, v2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeInt(I)V

    .line 206
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mWriter:Lics/com/serialization/someip/SomeIPStreamWriter;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeByte(B)V

    .line 207
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mWriter:Lics/com/serialization/someip/SomeIPStreamWriter;

    int-to-short v0, v0

    invoke-virtual {v1, v0}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeShort(S)V

    .line 208
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mWriter:Lics/com/serialization/someip/SomeIPStreamWriter;

    iget-object v1, p1, Lics/com/runtime/ErrorCode;->id:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeLong(J)V

    .line 209
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mWriter:Lics/com/serialization/someip/SomeIPStreamWriter;

    iget-object p1, p1, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->writeInt(I)V

    .line 210
    iget-object p1, p0, Lics/com/runtime/ComSkeletonInstance;->mWriter:Lics/com/serialization/someip/SomeIPStreamWriter;

    invoke-virtual {p1}, Lics/com/serialization/someip/SomeIPStreamWriter;->toBuffer()[B

    move-result-object p1

    return-object p1
.end method

.method private readErrorCode()Lics/com/runtime/ErrorCode;
    .registers 10

    const-string v0, "ics_com_Skeleton"

    const-string v1, "readErrorCode: start"

    .line 275
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    const/4 v2, 0x0

    if-nez v1, :cond_12

    const-string v1, "readErrorCode: mReader is null"

    .line 277
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 287
    :cond_12
    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPStreamReader;->readInt()I

    move-result v1

    .line 288
    iget-object v3, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v3}, Lics/com/serialization/someip/SomeIPStreamReader;->readByte()B

    move-result v3

    .line 289
    iget-object v4, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v4}, Lics/com/serialization/someip/SomeIPStreamReader;->readShort()S

    move-result v4

    .line 290
    iget-object v5, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v5}, Lics/com/serialization/someip/SomeIPStreamReader;->readLong()J

    move-result-wide v5

    .line 291
    iget-object v7, p0, Lics/com/runtime/ComSkeletonInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v7}, Lics/com/serialization/someip/SomeIPStreamReader;->readInt()I

    move-result v7

    const/4 v8, 0x1

    if-ne v3, v8, :cond_3a

    const/16 v3, 0xe

    if-ne v1, v3, :cond_3a

    const/16 v1, 0xc

    if-ne v4, v1, :cond_3a

    goto :goto_3b

    :cond_3a
    const/4 v8, 0x0

    :goto_3b
    if-nez v8, :cond_43

    const-string v1, "readErrorCode: failed, inconsistent data"

    .line 297
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 300
    :cond_43
    sget-object v1, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v1, v3, v5

    if-nez v1, :cond_64

    .line 301
    invoke-static {v7}, Lics/com/runtime/ComError;->getErrorCode(I)Lics/com/runtime/ErrorCode;

    move-result-object v1

    .line 302
    invoke-virtual {v1}, Lics/com/runtime/ErrorCode;->getCode()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_5e

    return-object v1

    :cond_5e
    const-string v1, "readErrorCode: failed, ComError is unKnown"

    .line 305
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 310
    :cond_64
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Lics/com/runtime/ComErrorDomainsRegistry;->getDomain(Ljava/lang/Long;)Lics/com/runtime/ErrorDomain;

    move-result-object v1

    if-eqz v1, :cond_7f

    .line 312
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lics/com/runtime/ErrorDomain;->getErrorCode(Ljava/lang/Integer;)Lics/com/runtime/ErrorCode;

    move-result-object v1

    if-eqz v1, :cond_79

    return-object v1

    :cond_79
    const-string v1, "readErrorCode: failed, errorCode is null"

    .line 316
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 321
    :cond_7f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "readErrorCode: failed, errorDomain is null, domain_value: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method


# virtual methods
.method public getEventIndex(Ljava/lang/String;)I
    .registers 8

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getEventIndex: name is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mManifest:Lics/com/runtime/ComTransportManifest;

    if-nez v0, :cond_21

    const-string p1, "getEventIndex: mManifest is null"

    .line 235
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    :cond_21
    const/4 v2, 0x0

    .line 239
    iget-object v0, v0, Lics/com/runtime/ComTransportManifest;->events:[Ljava/lang/String;

    const/4 v3, 0x0

    .line 240
    :goto_25
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    array-length v5, v0

    if-ge v4, v5, :cond_41

    .line 241
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v4, v0, v4

    if-ne p1, v4, :cond_3a

    move-object v2, v3

    goto :goto_41

    .line 240
    :cond_3a
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 246
    :cond_41
    :goto_41
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getEventIndex: index is "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getFieldIndex(Ljava/lang/String;)I
    .registers 8

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getFieldIndex: name is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mManifest:Lics/com/runtime/ComTransportManifest;

    if-nez v0, :cond_21

    const-string p1, "getFieldIndex: mManifest is null"

    .line 253
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    :cond_21
    const/4 v2, 0x0

    .line 257
    iget-object v0, v0, Lics/com/runtime/ComTransportManifest;->fields:[Ljava/lang/String;

    const/4 v3, 0x0

    .line 258
    :goto_25
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    array-length v5, v0

    if-ge v4, v5, :cond_41

    .line 259
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v4, v0, v4

    if-ne p1, v4, :cond_3a

    move-object v2, v3

    goto :goto_41

    .line 258
    :cond_3a
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 264
    :cond_41
    :goto_41
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getFieldIndex: index is "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getMethodIndex(Ljava/lang/String;)I
    .registers 8

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getMethodIndex: name is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mManifest:Lics/com/runtime/ComTransportManifest;

    if-nez v0, :cond_21

    const-string p1, "getMethodIndex: mManifest is null"

    .line 217
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    :cond_21
    const/4 v2, 0x0

    .line 221
    iget-object v0, v0, Lics/com/runtime/ComTransportManifest;->methods:[Ljava/lang/String;

    const/4 v3, 0x0

    .line 222
    :goto_25
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    array-length v5, v0

    if-ge v4, v5, :cond_41

    .line 223
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v4, v0, v4

    if-ne p1, v4, :cond_3a

    move-object v2, v3

    goto :goto_41

    .line 222
    :cond_3a
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 228
    :cond_41
    :goto_41
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getMethodIndex: index is "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getState()I
    .registers 3

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getState: state is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mServiceState:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mServiceState:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public onFieldGetRequest(II[BLics/com/runtime/ComTransportClientInfo;Lics/com/runtime/ComTransportSession;)V
    .registers 14

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFieldGetRequest: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "errorCode is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    new-instance v7, Lics/com/runtime/SessionTag;

    invoke-direct {v7}, Lics/com/runtime/SessionTag;-><init>()V

    .line 467
    iput-object p4, v7, Lics/com/runtime/SessionTag;->mClientInfo:Lics/com/runtime/ComTransportClientInfo;

    .line 468
    iput-object p5, v7, Lics/com/runtime/SessionTag;->mSession:Lics/com/runtime/ComTransportSession;

    .line 469
    iget-object p4, p0, Lics/com/runtime/ComSkeletonInstance;->mHandler:Landroid/os/Handler;

    if-nez p4, :cond_31

    const-string p1, "onFieldGetRequest: mHandler is null"

    .line 470
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 473
    :cond_31
    new-instance p5, Lics/com/runtime/ComSkeletonInstance$4;

    move-object v2, p5

    move-object v3, p0

    move v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lics/com/runtime/ComSkeletonInstance$4;-><init>(Lics/com/runtime/ComSkeletonInstance;II[BLics/com/runtime/SessionTag;)V

    invoke-virtual {p4, p5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onFieldSetRequest(II[BLics/com/runtime/ComTransportClientInfo;Lics/com/runtime/ComTransportSession;)V
    .registers 14

    .line 433
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFieldSetRequest: index is"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "errorCode is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    new-instance v7, Lics/com/runtime/SessionTag;

    invoke-direct {v7}, Lics/com/runtime/SessionTag;-><init>()V

    .line 435
    iput-object p5, v7, Lics/com/runtime/SessionTag;->mSession:Lics/com/runtime/ComTransportSession;

    .line 436
    iput-object p4, v7, Lics/com/runtime/SessionTag;->mClientInfo:Lics/com/runtime/ComTransportClientInfo;

    .line 437
    iget-object p4, p0, Lics/com/runtime/ComSkeletonInstance;->mHandler:Landroid/os/Handler;

    if-nez p4, :cond_31

    const-string p1, "onFieldSetRequest: mHandler is null"

    .line 438
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 441
    :cond_31
    new-instance p5, Lics/com/runtime/ComSkeletonInstance$3;

    move-object v2, p5

    move-object v3, p0

    move v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lics/com/runtime/ComSkeletonInstance$3;-><init>(Lics/com/runtime/ComSkeletonInstance;II[BLics/com/runtime/SessionTag;)V

    invoke-virtual {p4, p5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onMethodRequest(II[BLics/com/runtime/ComTransportClientInfo;Lics/com/runtime/ComTransportSession;)V
    .registers 14

    .line 403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMethodRequest: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "errorCode is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    new-instance v7, Lics/com/runtime/SessionTag;

    invoke-direct {v7}, Lics/com/runtime/SessionTag;-><init>()V

    .line 405
    iput-object p4, v7, Lics/com/runtime/SessionTag;->mClientInfo:Lics/com/runtime/ComTransportClientInfo;

    .line 406
    iput-object p5, v7, Lics/com/runtime/SessionTag;->mSession:Lics/com/runtime/ComTransportSession;

    .line 407
    iget-object p4, p0, Lics/com/runtime/ComSkeletonInstance;->mHandler:Landroid/os/Handler;

    if-nez p4, :cond_31

    const-string p1, "onMethodRequest: mHandler is null"

    .line 408
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 411
    :cond_31
    new-instance p5, Lics/com/runtime/ComSkeletonInstance$2;

    move-object v2, p5

    move-object v3, p0

    move v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lics/com/runtime/ComSkeletonInstance$2;-><init>(Lics/com/runtime/ComSkeletonInstance;II[BLics/com/runtime/SessionTag;)V

    invoke-virtual {p4, p5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceStateChanged(I)V
    .registers 4

    .line 384
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServiceStateChanged: state is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mServiceState:Ljava/lang/Integer;

    .line 386
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_26

    const-string p1, "onServiceStateChanged: mHandler is null"

    .line 387
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 390
    :cond_26
    new-instance v1, Lics/com/runtime/ComSkeletonInstance$1;

    invoke-direct {v1, p0, p1}, Lics/com/runtime/ComSkeletonInstance$1;-><init>(Lics/com/runtime/ComSkeletonInstance;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public sendEventNotify(I[B)I
    .registers 5

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendEventNotify: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v0, :cond_21

    const-string p1, "sendEventNotify: mTransSkeleton is null"

    .line 117
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 120
    :cond_21
    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportSkeleton;->createEventNotifySession(I)Lics/com/runtime/ComTransportSession;

    move-result-object v0

    .line 121
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    invoke-virtual {v1, p1, p2, v0}, Lics/com/runtime/ComTransportSkeleton;->sendEventNotify(I[BLics/com/runtime/ComTransportSession;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 122
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public sendFieldGetErrorResponse(ILics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)I
    .registers 10

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendFieldGetErrorResponse: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v0, :cond_21

    const-string p1, "sendFieldGetErrorResponse: mTransSkeleton is null"

    .line 187
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 190
    :cond_21
    invoke-direct {p0, p2}, Lics/com/runtime/ComSkeletonInstance;->createErrorCode(Lics/com/runtime/ErrorCode;)[B

    move-result-object v4

    .line 191
    iget-object p2, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    const/4 v0, 0x1

    iget-object v1, p3, Lics/com/runtime/SessionTag;->mSession:Lics/com/runtime/ComTransportSession;

    invoke-virtual {p2, v0, v1}, Lics/com/runtime/ComTransportSkeleton;->createResponseSession(ILics/com/runtime/ComTransportSession;)Lics/com/runtime/ComTransportSession;

    move-result-object v5

    .line 192
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    iget-object v1, p3, Lics/com/runtime/SessionTag;->mClientInfo:Lics/com/runtime/ComTransportClientInfo;

    const/4 v3, 0x1

    move v2, p1

    invoke-virtual/range {v0 .. v5}, Lics/com/runtime/ComTransportSkeleton;->sendFieldGetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 193
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public sendFieldGetResponse(II[BLics/com/runtime/SessionTag;)I
    .registers 13

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendFieldGetResponse: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v0, :cond_21

    const-string p1, "sendFieldGetResponse: mTransSkeleton is null"

    .line 140
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 143
    :cond_21
    iget-object v1, p4, Lics/com/runtime/SessionTag;->mSession:Lics/com/runtime/ComTransportSession;

    invoke-virtual {v0, p2, v1}, Lics/com/runtime/ComTransportSkeleton;->createResponseSession(ILics/com/runtime/ComTransportSession;)Lics/com/runtime/ComTransportSession;

    move-result-object v7

    .line 144
    iget-object v2, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    iget-object v3, p4, Lics/com/runtime/SessionTag;->mClientInfo:Lics/com/runtime/ComTransportClientInfo;

    move v4, p1

    move v5, p2

    move-object v6, p3

    invoke-virtual/range {v2 .. v7}, Lics/com/runtime/ComTransportSkeleton;->sendFieldGetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 145
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public sendFieldNotify(I[B)I
    .registers 5

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendFieldNotify: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v0, :cond_21

    const-string p1, "sendFieldNotify: mTransSkeleton is null"

    .line 151
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 154
    :cond_21
    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportSkeleton;->createFieldNotifySession(I)Lics/com/runtime/ComTransportSession;

    move-result-object v0

    .line 155
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    invoke-virtual {v1, p1, p2, v0}, Lics/com/runtime/ComTransportSkeleton;->sendFieldNotify(I[BLics/com/runtime/ComTransportSession;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 156
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public sendFieldSetErrorResponse(ILics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)I
    .registers 10

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendFieldSetErrorResponse: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v0, :cond_21

    const-string p1, "sendFieldSetErrorResponse: mTransSkeleton is null"

    .line 175
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 178
    :cond_21
    invoke-direct {p0, p2}, Lics/com/runtime/ComSkeletonInstance;->createErrorCode(Lics/com/runtime/ErrorCode;)[B

    move-result-object v4

    .line 179
    iget-object p2, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    const/4 v0, 0x1

    iget-object v1, p3, Lics/com/runtime/SessionTag;->mSession:Lics/com/runtime/ComTransportSession;

    invoke-virtual {p2, v0, v1}, Lics/com/runtime/ComTransportSkeleton;->createResponseSession(ILics/com/runtime/ComTransportSession;)Lics/com/runtime/ComTransportSession;

    move-result-object v5

    .line 180
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    iget-object v1, p3, Lics/com/runtime/SessionTag;->mClientInfo:Lics/com/runtime/ComTransportClientInfo;

    const/4 v3, 0x1

    move v2, p1

    invoke-virtual/range {v0 .. v5}, Lics/com/runtime/ComTransportSkeleton;->sendFieldSetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 181
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public sendFieldSetResponse(II[BLics/com/runtime/SessionTag;)I
    .registers 13

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendFieldSetResponse: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v0, :cond_21

    const-string p1, "sendFieldSetResponse: mTransSkeleton is null"

    .line 129
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 132
    :cond_21
    iget-object v1, p4, Lics/com/runtime/SessionTag;->mSession:Lics/com/runtime/ComTransportSession;

    invoke-virtual {v0, p2, v1}, Lics/com/runtime/ComTransportSkeleton;->createResponseSession(ILics/com/runtime/ComTransportSession;)Lics/com/runtime/ComTransportSession;

    move-result-object v7

    .line 133
    iget-object v2, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    iget-object v3, p4, Lics/com/runtime/SessionTag;->mClientInfo:Lics/com/runtime/ComTransportClientInfo;

    move v4, p1

    move v5, p2

    move-object v6, p3

    invoke-virtual/range {v2 .. v7}, Lics/com/runtime/ComTransportSkeleton;->sendFieldSetResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 134
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public sendMethodErrorResponse(ILics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)I
    .registers 10

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMethodErrorResponse: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v0, :cond_21

    const-string p1, "sendMethodErrorResponse: mTransSkeleton is null"

    .line 162
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 165
    :cond_21
    invoke-direct {p0, p2}, Lics/com/runtime/ComSkeletonInstance;->createErrorCode(Lics/com/runtime/ErrorCode;)[B

    move-result-object v4

    .line 166
    iget-object p2, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    const/4 v0, 0x1

    iget-object v1, p3, Lics/com/runtime/SessionTag;->mSession:Lics/com/runtime/ComTransportSession;

    invoke-virtual {p2, v0, v1}, Lics/com/runtime/ComTransportSkeleton;->createResponseSession(ILics/com/runtime/ComTransportSession;)Lics/com/runtime/ComTransportSession;

    move-result-object v5

    .line 167
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    iget-object v1, p3, Lics/com/runtime/SessionTag;->mClientInfo:Lics/com/runtime/ComTransportClientInfo;

    const/4 v3, 0x1

    move v2, p1

    invoke-virtual/range {v0 .. v5}, Lics/com/runtime/ComTransportSkeleton;->sendMethodResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 168
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public sendMethodResponse(II[BLics/com/runtime/SessionTag;)I
    .registers 13

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMethodResponse: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "errorCode is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v0, :cond_29

    const-string p1, "sendMethodResponse: mTransSkeleton is null"

    .line 105
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 108
    :cond_29
    iget-object v1, p4, Lics/com/runtime/SessionTag;->mSession:Lics/com/runtime/ComTransportSession;

    invoke-virtual {v0, p2, v1}, Lics/com/runtime/ComTransportSkeleton;->createResponseSession(ILics/com/runtime/ComTransportSession;)Lics/com/runtime/ComTransportSession;

    move-result-object v7

    .line 109
    iget-object v2, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    iget-object v3, p4, Lics/com/runtime/SessionTag;->mClientInfo:Lics/com/runtime/ComTransportClientInfo;

    move v4, p1

    move v5, p2

    move-object v6, p3

    invoke-virtual/range {v2 .. v7}, Lics/com/runtime/ComTransportSkeleton;->sendMethodResponse(Lics/com/runtime/ComTransportClientInfo;II[BLics/com/runtime/ComTransportSession;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 110
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public setFieldGetRequestCallback(ILics/com/runtime/ComSkeletonRequestCallback;)V
    .registers 5

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFieldGetRequestCallback: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mFieldGetReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setFieldSetRequestCallback(ILics/com/runtime/ComSkeletonRequestCallback;)V
    .registers 5

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFieldSetRequestCallback: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mFieldSetReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setMethodRequestCallback(ILics/com/runtime/ComSkeletonRequestCallback;)V
    .registers 5

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setMethodRequestCallback: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Skeleton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget-object v0, p0, Lics/com/runtime/ComSkeletonInstance;->mMethodReqCallback:[Lics/com/runtime/ComSkeletonRequestCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setStateChangedCallback(Lics/com/runtime/ComSkeletonStateChangedCallback;)V
    .registers 4

    const-string v0, "ics_com_Skeleton"

    const-string v1, "setStateChangedCallback: "

    .line 80
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    iput-object p1, p0, Lics/com/runtime/ComSkeletonInstance;->mStateChangeCallback:Lics/com/runtime/ComSkeletonStateChangedCallback;

    return-void
.end method

.method public start()V
    .registers 3

    const-string v0, "ics_com_Skeleton"

    const-string v1, "start: "

    .line 61
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v1, :cond_11

    const-string v1, "start: mTransSkeleton is null"

    .line 63
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 66
    :cond_11
    invoke-virtual {v1}, Lics/com/runtime/ComTransportSkeleton;->start()I

    return-void
.end method

.method public stop()V
    .registers 3

    const-string v0, "ics_com_Skeleton"

    const-string v1, "stop: "

    .line 71
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget-object v1, p0, Lics/com/runtime/ComSkeletonInstance;->mTransSkeleton:Lics/com/runtime/ComTransportSkeleton;

    if-nez v1, :cond_11

    const-string v1, "start: mTransSkeleton is null"

    .line 73
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 76
    :cond_11
    invoke-virtual {v1}, Lics/com/runtime/ComTransportSkeleton;->stop()V

    return-void
.end method
