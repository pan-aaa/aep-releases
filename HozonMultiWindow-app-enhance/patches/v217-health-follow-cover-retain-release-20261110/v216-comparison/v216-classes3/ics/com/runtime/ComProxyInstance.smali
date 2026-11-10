.class public Lics/com/runtime/ComProxyInstance;
.super Ljava/lang/Object;
.source "ComProxyInstance.java"

# interfaces
.implements Lics/com/runtime/ComTransportProxyCallback;


# static fields
.field protected static final MAP_FILE_GET:Ljava/lang/Integer;

.field protected static final MAP_FILE_SET:Ljava/lang/Integer;

.field protected static final MAP_METHOD:Ljava/lang/Integer;

.field protected static final TAG:Ljava/lang/String; = "ics_com_Proxy"

.field protected static final TYPE_COUNT:Ljava/lang/Integer;


# instance fields
.field protected event_notify_runner_count:Ljava/util/concurrent/atomic/AtomicLong;

.field protected field_notify_runner_count:Ljava/util/concurrent/atomic/AtomicLong;

.field private mEventNotifyCallback:[Lics/com/runtime/ComProxyNotifyCallback;

.field private mEventSubscribedStatusChangeCallback:[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

.field private mEventSubscriptionState:[Ljava/lang/Integer;

.field private mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

.field private mFieldGetResponseCallback:[Lics/com/runtime/ComProxyResponseCallback;

.field private mFieldNotifyCallback:[Lics/com/runtime/ComProxyNotifyCallback;

.field private mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

.field private mFieldSetResponseCallback:[Lics/com/runtime/ComProxyResponseCallback;

.field private mFieldSubscribedState:[Ljava/lang/Integer;

.field private mFieldSubscribedStatusChangeCallback:[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

.field private mHandler:Landroid/os/Handler;

.field private mInstanceHandle:Lics/com/runtime/InstanceHandle;

.field private mLooper:Landroid/os/Looper;

.field private mManifest:Lics/com/runtime/ComTransportManifest;

.field private mMethodCallback:[Lics/com/runtime/ComProxyResponseCallback;

.field private mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

.field private mReader:Lics/com/serialization/someip/SomeIPStreamReader;

.field private mServiceState:Ljava/lang/Integer;

.field private mSessionMap:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Lics/com/runtime/ComTransportSession;",
            "Lics/com/runtime/PromiseTag;",
            ">;"
        }
    .end annotation
.end field

.field private mStateChangeCallback:Lics/com/runtime/ComProxyStateChangedCallback;

.field private mTransProxy:Lics/com/runtime/ComTransportProxy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 28
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lics/com/runtime/ComProxyInstance;->MAP_METHOD:Ljava/lang/Integer;

    const/4 v0, 0x1

    .line 29
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lics/com/runtime/ComProxyInstance;->MAP_FILE_GET:Ljava/lang/Integer;

    const/4 v0, 0x2

    .line 30
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lics/com/runtime/ComProxyInstance;->MAP_FILE_SET:Ljava/lang/Integer;

    const/4 v0, 0x3

    .line 31
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lics/com/runtime/ComProxyInstance;->TYPE_COUNT:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Lics/com/runtime/InstanceHandle;Landroid/os/Looper;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 111
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 45
    sget-object v3, Lics/com/runtime/ComProxyInstance;->TYPE_COUNT:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    new-array v3, v3, [Ljava/util/Map;

    iput-object v3, v0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    .line 50
    new-instance v3, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v3, v0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 51
    new-instance v3, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v3, v0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 52
    new-instance v3, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v3, v0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    const-string v3, "ics_com_Proxy"

    const-string v4, "ComProxyInstance: start"

    .line 112
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iput-object v2, v0, Lics/com/runtime/ComProxyInstance;->mLooper:Landroid/os/Looper;

    .line 114
    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mInstanceHandle:Lics/com/runtime/InstanceHandle;

    .line 115
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object v4

    invoke-virtual {v4, v1}, Lics/com/runtime/ComTransportManager;->makeProxy(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportProxy;

    move-result-object v4

    iput-object v4, v0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    .line 116
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object v4

    iget-object v1, v1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-virtual {v4, v1}, Lics/com/runtime/ComTransportManager;->queryManifest(Ljava/lang/String;)Lics/com/runtime/ComTransportManifest;

    move-result-object v1

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mManifest:Lics/com/runtime/ComTransportManifest;

    .line 117
    iget-object v4, v1, Lics/com/runtime/ComTransportManifest;->events:[Ljava/lang/String;

    array-length v5, v4

    new-array v5, v5, [Lics/com/runtime/ComProxyNotifyCallback;

    iput-object v5, v0, Lics/com/runtime/ComProxyInstance;->mEventNotifyCallback:[Lics/com/runtime/ComProxyNotifyCallback;

    .line 118
    iget-object v5, v1, Lics/com/runtime/ComTransportManifest;->fields:[Ljava/lang/String;

    array-length v6, v5

    new-array v6, v6, [Lics/com/runtime/ComProxyNotifyCallback;

    iput-object v6, v0, Lics/com/runtime/ComProxyInstance;->mFieldNotifyCallback:[Lics/com/runtime/ComProxyNotifyCallback;

    .line 119
    iget-object v1, v1, Lics/com/runtime/ComTransportManifest;->methods:[Ljava/lang/String;

    array-length v1, v1

    new-array v1, v1, [Lics/com/runtime/ComProxyResponseCallback;

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mMethodCallback:[Lics/com/runtime/ComProxyResponseCallback;

    .line 120
    array-length v1, v5

    new-array v1, v1, [Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mFieldSubscribedStatusChangeCallback:[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    .line 121
    array-length v1, v4

    new-array v1, v1, [Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mEventSubscribedStatusChangeCallback:[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    .line 122
    array-length v1, v5

    new-array v1, v1, [Lics/com/runtime/ComProxyResponseCallback;

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mFieldSetResponseCallback:[Lics/com/runtime/ComProxyResponseCallback;

    .line 123
    array-length v1, v5

    new-array v1, v1, [Lics/com/runtime/ComProxyResponseCallback;

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mFieldGetResponseCallback:[Lics/com/runtime/ComProxyResponseCallback;

    .line 124
    array-length v1, v5

    new-array v1, v1, [Ljava/lang/Integer;

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mFieldSubscribedState:[Ljava/lang/Integer;

    .line 125
    array-length v1, v4

    new-array v1, v1, [Ljava/lang/Integer;

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mEventSubscriptionState:[Ljava/lang/Integer;

    .line 126
    iget-object v1, v0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v4, Lics/com/runtime/ComProxyInstance;->MAP_METHOD:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    aput-object v5, v1, v4

    .line 127
    iget-object v1, v0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v4, Lics/com/runtime/ComProxyInstance;->MAP_FILE_GET:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    aput-object v5, v1, v4

    .line 128
    iget-object v1, v0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v4, Lics/com/runtime/ComProxyInstance;->MAP_FILE_SET:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    aput-object v5, v1, v4

    .line 129
    new-instance v1, Lics/com/serialization/someip/SomeIPTransformProperty;

    sget-object v7, Lics/com/serialization/common/Alignment;->ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;

    sget-object v8, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    sget-object v10, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_16BIT:Lics/com/serialization/common/LengthFieldSize;

    sget-object v11, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    sget-object v12, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_16BIT:Lics/com/serialization/common/LengthFieldSize;

    sget-object v13, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    sget-object v14, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_8BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v6, v1

    invoke-direct/range {v6 .. v17}, Lics/com/serialization/someip/SomeIPTransformProperty;-><init>(Lics/com/serialization/common/Alignment;Ljava/nio/ByteOrder;Ljava/nio/charset/Charset;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/UnionTypeFieldSize;ZZZ)V

    .line 134
    new-instance v4, Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-direct {v4, v1}, Lics/com/serialization/someip/SomeIPStreamReader;-><init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V

    iput-object v4, v0, Lics/com/runtime/ComProxyInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    .line 135
    iput-object v2, v0, Lics/com/runtime/ComProxyInstance;->mLooper:Landroid/os/Looper;

    if-eqz v2, :cond_d8

    .line 137
    new-instance v1, Landroid/os/Handler;

    iget-object v2, v0, Lics/com/runtime/ComProxyInstance;->mLooper:Landroid/os/Looper;

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->mHandler:Landroid/os/Handler;

    .line 139
    :cond_d8
    iget-object v1, v0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    invoke-virtual {v1, v0}, Lics/com/runtime/ComTransportProxy;->setCallback(Lics/com/runtime/ComTransportProxyCallback;)V

    .line 140
    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v4, 0x0

    invoke-direct {v1, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->event_notify_runner_count:Ljava/util/concurrent/atomic/AtomicLong;

    .line 141
    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v1, v0, Lics/com/runtime/ComProxyInstance;->field_notify_runner_count:Ljava/util/concurrent/atomic/AtomicLong;

    const-string v1, "ComProxyInstance: end"

    .line 142
    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic access$000(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyResponseCallback;
    .registers 1

    .line 26
    iget-object p0, p0, Lics/com/runtime/ComProxyInstance;->mMethodCallback:[Lics/com/runtime/ComProxyResponseCallback;

    return-object p0
.end method

.method static synthetic access$100(Lics/com/runtime/ComProxyInstance;)Lics/com/serialization/someip/SomeIPStreamReader;
    .registers 1

    .line 26
    iget-object p0, p0, Lics/com/runtime/ComProxyInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    return-object p0
.end method

.method static synthetic access$200(Lics/com/runtime/ComProxyInstance;)Lics/com/runtime/ErrorCode;
    .registers 1

    .line 26
    invoke-direct {p0}, Lics/com/runtime/ComProxyInstance;->readErrorCode()Lics/com/runtime/ErrorCode;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyResponseCallback;
    .registers 1

    .line 26
    iget-object p0, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetResponseCallback:[Lics/com/runtime/ComProxyResponseCallback;

    return-object p0
.end method

.method static synthetic access$400(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyResponseCallback;
    .registers 1

    .line 26
    iget-object p0, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetResponseCallback:[Lics/com/runtime/ComProxyResponseCallback;

    return-object p0
.end method

.method static synthetic access$500(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyNotifyCallback;
    .registers 1

    .line 26
    iget-object p0, p0, Lics/com/runtime/ComProxyInstance;->mEventNotifyCallback:[Lics/com/runtime/ComProxyNotifyCallback;

    return-object p0
.end method

.method static synthetic access$600(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyNotifyCallback;
    .registers 1

    .line 26
    iget-object p0, p0, Lics/com/runtime/ComProxyInstance;->mFieldNotifyCallback:[Lics/com/runtime/ComProxyNotifyCallback;

    return-object p0
.end method

.method static synthetic access$700(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxySubscribedStateChangedCallback;
    .registers 1

    .line 26
    iget-object p0, p0, Lics/com/runtime/ComProxyInstance;->mEventSubscribedStatusChangeCallback:[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    return-object p0
.end method

.method static synthetic access$800(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxySubscribedStateChangedCallback;
    .registers 1

    .line 26
    iget-object p0, p0, Lics/com/runtime/ComProxyInstance;->mFieldSubscribedStatusChangeCallback:[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    return-object p0
.end method

.method public static queryInstances(Lics/com/runtime/InstanceHandle;)[Ljava/lang/String;
    .registers 5

    const-string v0, "ics_com_Proxy"

    const-string v1, "queryInstances: "

    .line 58
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lics/com/runtime/ComTransportManager;->makeMonitor(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportMonitor;

    move-result-object p0

    if-eqz p0, :cond_43

    .line 61
    invoke-virtual {p0}, Lics/com/runtime/ComTransportMonitor;->query()[Lics/com/runtime/InstanceHandle;

    move-result-object p0

    .line 62
    array-length v1, p0

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 63
    :goto_19
    array-length v3, p0

    if-ge v2, v3, :cond_25

    .line 64
    aget-object v3, p0, v2

    iget-object v3, v3, Lics/com/runtime/InstanceHandle;->instanceId:Ljava/lang/String;

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    .line 66
    :cond_25
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "queryInstances: ret is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "instanceHandle value is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p0, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_43
    const-string p0, "queryInstances: mTransMonitor is null"

    .line 70
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private readErrorCode()Lics/com/runtime/ErrorCode;
    .registers 10

    const-string v0, "ics_com_Proxy"

    const-string v1, "readErrorCode: start"

    .line 410
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    iget-object v1, p0, Lics/com/runtime/ComProxyInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    const/4 v2, 0x0

    if-nez v1, :cond_12

    const-string v1, "readErrorCode: mReader is null"

    .line 412
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 422
    :cond_12
    invoke-virtual {v1}, Lics/com/serialization/someip/SomeIPStreamReader;->readInt()I

    move-result v1

    .line 423
    iget-object v3, p0, Lics/com/runtime/ComProxyInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v3}, Lics/com/serialization/someip/SomeIPStreamReader;->readByte()B

    move-result v3

    .line 424
    iget-object v4, p0, Lics/com/runtime/ComProxyInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v4}, Lics/com/serialization/someip/SomeIPStreamReader;->readShort()S

    move-result v4

    .line 425
    iget-object v5, p0, Lics/com/runtime/ComProxyInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

    invoke-virtual {v5}, Lics/com/serialization/someip/SomeIPStreamReader;->readLong()J

    move-result-wide v5

    .line 426
    iget-object v7, p0, Lics/com/runtime/ComProxyInstance;->mReader:Lics/com/serialization/someip/SomeIPStreamReader;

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

    .line 432
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 435
    :cond_43
    sget-object v1, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v1, v3, v5

    if-nez v1, :cond_64

    .line 436
    invoke-static {v7}, Lics/com/runtime/ComError;->getErrorCode(I)Lics/com/runtime/ErrorCode;

    move-result-object v1

    .line 437
    invoke-virtual {v1}, Lics/com/runtime/ErrorCode;->getCode()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_5e

    return-object v1

    :cond_5e
    const-string v1, "readErrorCode: failed, ComError is unKnown"

    .line 440
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 445
    :cond_64
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Lics/com/runtime/ComErrorDomainsRegistry;->getDomain(Ljava/lang/Long;)Lics/com/runtime/ErrorDomain;

    move-result-object v1

    if-eqz v1, :cond_7f

    .line 447
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lics/com/runtime/ErrorDomain;->getErrorCode(Ljava/lang/Integer;)Lics/com/runtime/ErrorCode;

    move-result-object v1

    if-eqz v1, :cond_79

    return-object v1

    :cond_79
    const-string v1, "readErrorCode: failed, errorCode is null"

    .line 451
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 456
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

.method public static startFindService(Lics/com/runtime/InstanceHandle;Lics/com/runtime/FindHandleCallback;Landroid/os/Looper;)Lics/com/runtime/FindHandle;
    .registers 5

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeFindHandle: service info is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "service id is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/InstanceHandle;->instanceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lics/com/runtime/ComTransportManager;->makeMonitor(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportMonitor;

    move-result-object p0

    if-nez p0, :cond_33

    const-string p0, "makeFindHandle: mTransMonitor is null"

    .line 79
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 82
    :cond_33
    new-instance v0, Lics/com/runtime/FindInstance;

    invoke-direct {v0, p0}, Lics/com/runtime/FindInstance;-><init>(Lics/com/runtime/ComTransportMonitor;)V

    .line 83
    new-instance p0, Lics/com/runtime/FindHandle;

    invoke-direct {p0}, Lics/com/runtime/FindHandle;-><init>()V

    .line 88
    invoke-virtual {v0, p1, p2}, Lics/com/runtime/FindInstance;->start(Lics/com/runtime/FindHandleCallback;Landroid/os/Looper;)I

    .line 89
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object p1

    if-eqz p1, :cond_4d

    .line 90
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object p1

    invoke-virtual {p1, v0, p0}, Lics/com/runtime/ComTransportManager;->addFindInstance(Lics/com/runtime/FindInstance;Lics/com/runtime/FindHandle;)V

    :cond_4d
    return-object p0
.end method

.method public static stopFindService(Lics/com/runtime/InstanceHandle;Lics/com/runtime/FindHandle;)V
    .registers 3

    const-string p0, "ics_com_Proxy"

    const-string v0, "stopFindInstance: "

    .line 96
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object p0

    if-eqz p0, :cond_1a

    .line 98
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lics/com/runtime/ComTransportManager;->getFindInstance(Lics/com/runtime/FindHandle;)Lics/com/runtime/FindInstance;

    move-result-object p0

    if-eqz p0, :cond_1a

    .line 100
    invoke-virtual {p0}, Lics/com/runtime/FindInstance;->stop()V

    .line 104
    :cond_1a
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lics/com/runtime/ComTransportManager;->removeFindInstance(Lics/com/runtime/FindHandle;)V

    return-void
.end method


# virtual methods
.method public getEventIndex(Ljava/lang/String;)I
    .registers 8

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getEventIndex: name is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mManifest:Lics/com/runtime/ComTransportManifest;

    if-nez v0, :cond_21

    const-string p1, "getEventIndex: mManifest is null"

    .line 238
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    :cond_21
    const/4 v2, 0x0

    .line 242
    iget-object v0, v0, Lics/com/runtime/ComTransportManifest;->events:[Ljava/lang/String;

    const/4 v3, 0x0

    .line 243
    :goto_25
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    array-length v5, v0

    if-ge v4, v5, :cond_41

    .line 244
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v4, v0, v4

    if-ne p1, v4, :cond_3a

    move-object v2, v3

    goto :goto_41

    .line 243
    :cond_3a
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 249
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

    .line 250
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getEventSubscriptionState(I)I
    .registers 4

    .line 324
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getEventSubscriptionState: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mEventSubscriptionState:[Ljava/lang/Integer;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getFieldIndex(Ljava/lang/String;)I
    .registers 7

    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getFieldIndex: name is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mManifest:Lics/com/runtime/ComTransportManifest;

    iget-object v0, v0, Lics/com/runtime/ComTransportManifest;->fields:[Ljava/lang/String;

    const/4 v2, 0x0

    .line 257
    :goto_1b
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    array-length v4, v0

    if-ge v3, v4, :cond_36

    .line 258
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v3, v0, v3

    if-ne p1, v3, :cond_2f

    goto :goto_37

    .line 257
    :cond_2f
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_36
    const/4 v2, 0x0

    .line 263
    :goto_37
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getFieldIndex: index is "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getFieldSubscriptionState(I)I
    .registers 4

    .line 405
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getFieldSubscriptionState: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mFieldSubscribedState:[Ljava/lang/Integer;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getInstanceHandle()Lics/com/runtime/InstanceHandle;
    .registers 2

    .line 108
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mInstanceHandle:Lics/com/runtime/InstanceHandle;

    return-object v0
.end method

.method public getMethodIndex(Ljava/lang/String;)I
    .registers 8

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getMethodIndex: name is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mManifest:Lics/com/runtime/ComTransportManifest;

    if-nez v0, :cond_21

    const-string p1, "getMethodIndex: mManifest is null"

    .line 220
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    :cond_21
    const/4 v2, 0x0

    .line 224
    iget-object v0, v0, Lics/com/runtime/ComTransportManifest;->methods:[Ljava/lang/String;

    const/4 v3, 0x0

    .line 225
    :goto_25
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    array-length v5, v0

    if-ge v4, v5, :cond_41

    .line 226
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v4, v0, v4

    if-ne p1, v4, :cond_3a

    move-object v2, v3

    goto :goto_41

    .line 225
    :cond_3a
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 231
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

    .line 232
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getState()I
    .registers 3

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getState: status is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lics/com/runtime/ComProxyInstance;->mServiceState:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mServiceState:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public onEventNotify(I[BLics/com/runtime/ComTransportSession;)V
    .registers 6

    .line 629
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onEventNotify: index is "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "ics_com_Proxy"

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->event_notify_runner_count:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    const-string p3, "onEventNotify"

    invoke-static {p3, v0, v1}, Landroid/os/Trace;->setCounter(Ljava/lang/String;J)V

    .line 631
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mHandler:Landroid/os/Handler;

    new-instance v0, Lics/com/runtime/ComProxyInstance$4;

    invoke-direct {v0, p0, p1, p2}, Lics/com/runtime/ComProxyInstance$4;-><init>(Lics/com/runtime/ComProxyInstance;I[B)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onEventSubscribedStateChanged(II)V
    .registers 5

    .line 663
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onEventSubscribedStateChanged: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "state is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mEventSubscriptionState:[Ljava/lang/Integer;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, p1

    .line 665
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mHandler:Landroid/os/Handler;

    new-instance v1, Lics/com/runtime/ComProxyInstance$6;

    invoke-direct {v1, p0, p1, p2}, Lics/com/runtime/ComProxyInstance$6;-><init>(Lics/com/runtime/ComProxyInstance;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onFieldGetResponse(II[BLics/com/runtime/ComTransportSession;)V
    .registers 12

    .line 581
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFieldGetResponse: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "errorCode is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v0, 0x0

    .line 585
    :try_start_28
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v3, Lics/com/runtime/ComProxyInstance;->MAP_FILE_GET:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 586
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lics/com/runtime/ComTransportSession;

    invoke-virtual {p4, v4}, Lics/com/runtime/ComTransportSession;->match(Lics/com/runtime/ComTransportSession;)Z

    move-result v4

    if-eqz v4, :cond_3a

    const-string p4, "onFieldGetResponse: session is exist."

    .line 587
    invoke-static {v1, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    move-object v0, p4

    check-cast v0, Lics/com/runtime/PromiseTag;

    .line 589
    iget-object p4, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v2, Lics/com/runtime/ComProxyInstance;->MAP_FILE_GET:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object p4, p4, v2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p4, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6f
    move-object v5, v0

    if-nez v5, :cond_81

    const-string p1, "onFieldGetResponse: Tag is null."

    .line 597
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_77
    .catchall {:try_start_28 .. :try_end_77} :catchall_9a

    .line 622
    iget-object p1, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 600
    :cond_81
    :try_start_81
    iget-object p4, p0, Lics/com/runtime/ComProxyInstance;->mHandler:Landroid/os/Handler;

    new-instance v6, Lics/com/runtime/ComProxyInstance$3;

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lics/com/runtime/ComProxyInstance$3;-><init>(Lics/com/runtime/ComProxyInstance;II[BLics/com/runtime/PromiseTag;)V

    invoke-virtual {p4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_90
    .catchall {:try_start_81 .. :try_end_90} :catchall_9a

    .line 622
    iget-object p1, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_9a
    move-exception p1

    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 623
    throw p1
.end method

.method public onFieldNotify(I[BLics/com/runtime/ComTransportSession;)V
    .registers 6

    .line 646
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onFieldNotify: index is "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "ics_com_Proxy"

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->field_notify_runner_count:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    const-string p3, "onFieldNotify"

    invoke-static {p3, v0, v1}, Landroid/os/Trace;->setCounter(Ljava/lang/String;J)V

    .line 648
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mHandler:Landroid/os/Handler;

    new-instance v0, Lics/com/runtime/ComProxyInstance$5;

    invoke-direct {v0, p0, p1, p2}, Lics/com/runtime/ComProxyInstance$5;-><init>(Lics/com/runtime/ComProxyInstance;I[B)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onFieldSetResponse(II[BLics/com/runtime/ComTransportSession;)V
    .registers 12

    .line 532
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFieldSetResponse: index is :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "errorCode is :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v0, 0x0

    .line 536
    :try_start_28
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v3, Lics/com/runtime/ComProxyInstance;->MAP_FILE_SET:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 537
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lics/com/runtime/ComTransportSession;

    invoke-virtual {p4, v4}, Lics/com/runtime/ComTransportSession;->match(Lics/com/runtime/ComTransportSession;)Z

    move-result v4

    if-eqz v4, :cond_3a

    const-string p4, "onFieldSetResponse: session is exist."

    .line 538
    invoke-static {v1, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    move-object v0, p4

    check-cast v0, Lics/com/runtime/PromiseTag;

    .line 540
    iget-object p4, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v2, Lics/com/runtime/ComProxyInstance;->MAP_FILE_SET:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object p4, p4, v2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p4, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6f
    move-object v5, v0

    if-nez v5, :cond_81

    const-string p1, "onFieldSetResponse: Tag is null."

    .line 549
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_77
    .catchall {:try_start_28 .. :try_end_77} :catchall_9a

    .line 574
    iget-object p1, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 552
    :cond_81
    :try_start_81
    iget-object p4, p0, Lics/com/runtime/ComProxyInstance;->mHandler:Landroid/os/Handler;

    new-instance v6, Lics/com/runtime/ComProxyInstance$2;

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lics/com/runtime/ComProxyInstance$2;-><init>(Lics/com/runtime/ComProxyInstance;II[BLics/com/runtime/PromiseTag;)V

    invoke-virtual {p4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_90
    .catchall {:try_start_81 .. :try_end_90} :catchall_9a

    .line 574
    iget-object p1, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_9a
    move-exception p1

    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 575
    throw p1
.end method

.method public onFieldSubscribedStateChanged(II)V
    .registers 5

    .line 677
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFieldSubscribedStateChanged: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "state is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 678
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mFieldSubscribedState:[Ljava/lang/Integer;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, p1

    .line 679
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mHandler:Landroid/os/Handler;

    new-instance v1, Lics/com/runtime/ComProxyInstance$7;

    invoke-direct {v1, p0, p1, p2}, Lics/com/runtime/ComProxyInstance$7;-><init>(Lics/com/runtime/ComProxyInstance;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onMethodResponse(II[BLics/com/runtime/ComTransportSession;)V
    .registers 13

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMethodResponse: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "errorCode is: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v0, 0x0

    .line 483
    :try_start_28
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v3, Lics/com/runtime/ComProxyInstance;->MAP_METHOD:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 484
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lics/com/runtime/ComTransportSession;

    invoke-virtual {p4, v4}, Lics/com/runtime/ComTransportSession;->match(Lics/com/runtime/ComTransportSession;)Z

    move-result v4

    if-eqz v4, :cond_3a

    const-string p4, "onMethodResponse: session is exist."

    .line 485
    invoke-static {v1, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    move-object v0, p4

    check-cast v0, Lics/com/runtime/PromiseTag;

    .line 487
    iget-object p4, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v2, Lics/com/runtime/ComProxyInstance;->MAP_METHOD:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object p4, p4, v2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p4, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6f
    move-object v7, v0

    if-nez v7, :cond_81

    const-string p1, "onMethodResponse: Tag is null."

    .line 494
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_77} :catch_93
    .catchall {:try_start_28 .. :try_end_77} :catchall_91

    .line 524
    iget-object p1, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 498
    :cond_81
    :try_start_81
    iget-object p4, p0, Lics/com/runtime/ComProxyInstance;->mHandler:Landroid/os/Handler;

    new-instance v0, Lics/com/runtime/ComProxyInstance$1;

    move-object v2, v0

    move-object v3, p0

    move v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lics/com/runtime/ComProxyInstance$1;-><init>(Lics/com/runtime/ComProxyInstance;II[BLics/com/runtime/PromiseTag;)V

    invoke-virtual {p4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_81 .. :try_end_90} :catch_93
    .catchall {:try_start_81 .. :try_end_90} :catchall_91

    goto :goto_98

    :catchall_91
    move-exception p1

    goto :goto_a2

    :catch_93
    :try_start_93
    const-string p1, "onMethodResponse: error"

    .line 520
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_98
    .catchall {:try_start_93 .. :try_end_98} :catchall_91

    .line 524
    :goto_98
    iget-object p1, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :goto_a2
    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 526
    throw p1
.end method

.method public onServiceStateChanged(I)V
    .registers 4

    .line 466
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServiceStateChanged: state is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x1

    .line 468
    iput v1, v0, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    .line 469
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 471
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mStateChangeCallback:Lics/com/runtime/ComProxyStateChangedCallback;

    if-eqz v0, :cond_28

    .line 472
    invoke-interface {v0, p1}, Lics/com/runtime/ComProxyStateChangedCallback;->onStateChanged(I)V

    .line 474
    :cond_28
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lics/com/runtime/ComProxyInstance;->mServiceState:Ljava/lang/Integer;

    return-void
.end method

.method public sendFieldGetRequest(I[BLics/com/runtime/PromiseTag;)I
    .registers 8

    .line 359
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    const-string v1, "ics_com_Proxy"

    if-nez v0, :cond_d

    const-string p1, "sendFieldGetRequest: mTransProxy is null"

    .line 360
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 363
    :cond_d
    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportProxy;->createFieldGetSession(I)Lics/com/runtime/ComTransportSession;

    move-result-object v0

    .line 364
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 366
    :try_start_1a
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v3, Lics/com/runtime/ComProxyInstance;->MAP_FILE_GET:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    invoke-interface {v2, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_27
    .catchall {:try_start_1a .. :try_end_27} :catchall_8c

    .line 369
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p3}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 371
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    invoke-virtual {p3, p1, p2, v0}, Lics/com/runtime/ComTransportProxy;->sendFieldGetRequest(I[BLics/com/runtime/ComTransportSession;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 372
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p3

    if-eqz p3, :cond_6b

    .line 373
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p3}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 375
    :try_start_49
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v2, Lics/com/runtime/ComProxyInstance;->MAP_FILE_GET:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object p3, p3, v2

    invoke-interface {p3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_56
    .catchall {:try_start_49 .. :try_end_56} :catchall_60

    .line 378
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p3}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_6b

    :catchall_60
    move-exception p1

    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 379
    throw p1

    .line 381
    :cond_6b
    :goto_6b
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "sendFieldGetRequest: index is: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ret is "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :catchall_8c
    move-exception p1

    .line 369
    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 370
    throw p1
.end method

.method public sendFieldSetRequest(I[BLics/com/runtime/PromiseTag;)I
    .registers 8

    .line 330
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    const-string v1, "ics_com_Proxy"

    if-nez v0, :cond_d

    const-string p1, "sendFieldSetRequest: mTransProxy is null"

    .line 331
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 334
    :cond_d
    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportProxy;->createFieldSetSession(I)Lics/com/runtime/ComTransportSession;

    move-result-object v0

    .line 336
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 338
    :try_start_1a
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v3, Lics/com/runtime/ComProxyInstance;->MAP_FILE_SET:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    invoke-interface {v2, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_27
    .catchall {:try_start_1a .. :try_end_27} :catchall_8c

    .line 341
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p3}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 344
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    invoke-virtual {p3, p1, p2, v0}, Lics/com/runtime/ComTransportProxy;->sendFieldSetRequest(I[BLics/com/runtime/ComTransportSession;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 345
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p3

    if-eqz p3, :cond_6b

    .line 346
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p3}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 348
    :try_start_49
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v2, Lics/com/runtime/ComProxyInstance;->MAP_FILE_SET:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object p3, p3, v2

    invoke-interface {p3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_56
    .catchall {:try_start_49 .. :try_end_56} :catchall_60

    .line 351
    iget-object p3, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p3}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_6b

    :catchall_60
    move-exception p1

    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 352
    throw p1

    .line 354
    :cond_6b
    :goto_6b
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "sendFieldSetRequest: index is : "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ret is "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :catchall_8c
    move-exception p1

    .line 341
    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 342
    throw p1
.end method

.method public sendMethodRequest(IZ[BLics/com/runtime/PromiseTag;)I
    .registers 9

    .line 275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMethodRequest: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",fireAndForget is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    if-nez v0, :cond_29

    const-string p1, "sendMethodRequest: mTransProxy is null"

    .line 277
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    .line 280
    :cond_29
    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportProxy;->createMethodSession(I)Lics/com/runtime/ComTransportSession;

    move-result-object v0

    if-nez p2, :cond_5a

    .line 282
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 284
    :try_start_38
    iget-object v2, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object v3, Lics/com/runtime/ComProxyInstance;->MAP_METHOD:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    invoke-interface {v2, v0, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_45
    .catchall {:try_start_38 .. :try_end_45} :catchall_4f

    .line 287
    iget-object p4, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p4}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_5a

    :catchall_4f
    move-exception p1

    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 288
    throw p1

    .line 290
    :cond_5a
    :goto_5a
    iget-object p4, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    invoke-virtual {p4, p1, p3, p2, v0}, Lics/com/runtime/ComTransportProxy;->sendMethodRequest(I[BZLics/com/runtime/ComTransportSession;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 291
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p3

    if-eqz p3, :cond_97

    if-nez p2, :cond_97

    .line 292
    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 294
    :try_start_75
    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mSessionMap:[Ljava/util/Map;

    sget-object p3, Lics/com/runtime/ComProxyInstance;->MAP_METHOD:Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    aget-object p2, p2, p3

    invoke-interface {p2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_82
    .catchall {:try_start_75 .. :try_end_82} :catchall_8c

    .line 297
    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_97

    :catchall_8c
    move-exception p1

    iget-object p2, p0, Lics/com/runtime/ComProxyInstance;->mMethodLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 298
    throw p1

    .line 300
    :cond_97
    :goto_97
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "sendMethodRequest: ret is : "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public setEventNotifyCallback(ILics/com/runtime/ComProxyNotifyCallback;)V
    .registers 5

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEventNotifyCallback: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mEventNotifyCallback:[Lics/com/runtime/ComProxyNotifyCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setEventSubscribedStateChangedCallback(ILics/com/runtime/ComProxySubscribedStateChangedCallback;)V
    .registers 5

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEventSubscribedStateChangedCallback: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mEventSubscribedStatusChangeCallback:[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setFieldGetResponseCallback(ILics/com/runtime/ComProxyResponseCallback;)V
    .registers 5

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFieldGetResponseCallback: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mFieldGetResponseCallback:[Lics/com/runtime/ComProxyResponseCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setFieldNotifyCallback(ILics/com/runtime/ComProxyNotifyCallback;)V
    .registers 5

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFieldNotifyCallback: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mFieldNotifyCallback:[Lics/com/runtime/ComProxyNotifyCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setFieldSetResponseCallback(ILics/com/runtime/ComProxyResponseCallback;)V
    .registers 5

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFieldSetResponseCallback: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mFieldSetResponseCallback:[Lics/com/runtime/ComProxyResponseCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setFieldSubscribedStateChangedCallback(ILics/com/runtime/ComProxySubscribedStateChangedCallback;)V
    .registers 5

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFieldSubscribedStateChangedCallback: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mFieldSubscribedStatusChangeCallback:[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setMethodResponseCallback(ILics/com/runtime/ComProxyResponseCallback;)V
    .registers 5

    const-string v0, "ics_com_Proxy"

    const-string v1, "setMethodResponseCallback: "

    .line 155
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mMethodCallback:[Lics/com/runtime/ComProxyResponseCallback;

    aput-object p2, v0, p1

    return-void
.end method

.method public setStateChangedCallback(Lics/com/runtime/ComProxyStateChangedCallback;)V
    .registers 4

    const-string v0, "ics_com_Proxy"

    const-string v1, "setStateChangedCallback: "

    .line 149
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    iput-object p1, p0, Lics/com/runtime/ComProxyInstance;->mStateChangeCallback:Lics/com/runtime/ComProxyStateChangedCallback;

    return-void
.end method

.method public start()V
    .registers 3

    const-string v0, "ics_com_Proxy"

    const-string v1, "start: "

    .line 195
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    iget-object v1, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    if-nez v1, :cond_11

    const-string v1, "start: mTransProxy is null"

    .line 197
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_11
    const-wide/16 v0, 0x3e8

    .line 201
    :try_start_13
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_16} :catch_17

    goto :goto_1b

    :catch_17
    move-exception v0

    .line 203
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 205
    :goto_1b
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    invoke-virtual {v0}, Lics/com/runtime/ComTransportProxy;->start()I

    return-void
.end method

.method public stop()V
    .registers 3

    const-string v0, "ics_com_Proxy"

    const-string v1, "stop: "

    .line 209
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iget-object v1, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    if-nez v1, :cond_11

    const-string v1, "stop: mTransProxy is null"

    .line 211
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 214
    :cond_11
    invoke-virtual {v1}, Lics/com/runtime/ComTransportProxy;->stop()V

    return-void
.end method

.method public subscribeEvent(I)V
    .registers 4

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "subscribeEvent: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    if-nez v0, :cond_20

    const-string p1, "subscribeEvent: mTransProxy is null"

    .line 308
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 311
    :cond_20
    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportProxy;->subscribeEvent(I)V

    return-void
.end method

.method public subscribeField(I)V
    .registers 4

    .line 386
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "subscribeField: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    if-nez v0, :cond_20

    const-string p1, "subscribeField: mTransProxy is null"

    .line 388
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 391
    :cond_20
    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportProxy;->subscribeField(I)V

    return-void
.end method

.method public unsubscribeEvent(I)V
    .registers 4

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unsubscribeEvent: index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    if-nez v0, :cond_20

    const-string p1, "unsubscribeEvent: mTransProxy is null"

    .line 317
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 320
    :cond_20
    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportProxy;->unsubscribeEvent(I)V

    return-void
.end method

.method public unsubscribeField(I)V
    .registers 4

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unsubscribeField: index id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_Proxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance;->mTransProxy:Lics/com/runtime/ComTransportProxy;

    if-nez v0, :cond_20

    const-string p1, "unsubscribeField: mTransProxy is null"

    .line 398
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 401
    :cond_20
    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportProxy;->unsubscribeField(I)V

    return-void
.end method
