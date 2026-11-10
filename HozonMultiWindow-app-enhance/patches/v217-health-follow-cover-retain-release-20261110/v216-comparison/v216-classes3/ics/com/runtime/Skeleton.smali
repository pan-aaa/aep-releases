.class public Lics/com/runtime/Skeleton;
.super Ljava/lang/Object;
.source "Skeleton.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static SendFieldGetErrorResponse(ILics/com/runtime/ComSkeletonInstance;Lics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)V
    .registers 4

    .line 67
    invoke-virtual {p1, p0, p2, p3}, Lics/com/runtime/ComSkeletonInstance;->sendFieldGetErrorResponse(ILics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)I

    return-void
.end method

.method public static SendFieldGetResponse(Lics/com/serialization/common/Wrapper;ILics/com/runtime/ComSkeletonInstance;Lics/com/serialization/api/TransformProperty;Lics/com/runtime/SessionTag;)V
    .registers 5

    if-eqz p0, :cond_a

    .line 73
    invoke-static {p0, p3}, Lics/com/runtime/Skeleton;->SerializationWrapper(Lics/com/serialization/common/Wrapper;Lics/com/serialization/api/TransformProperty;)[B

    move-result-object p0

    const/4 p3, 0x0

    .line 74
    invoke-virtual {p2, p1, p3, p0, p4}, Lics/com/runtime/ComSkeletonInstance;->sendFieldGetResponse(II[BLics/com/runtime/SessionTag;)I

    :cond_a
    return-void
.end method

.method public static SendFieldSetErrorResponse(ILics/com/runtime/ComSkeletonInstance;Lics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)V
    .registers 4

    .line 63
    invoke-virtual {p1, p0, p2, p3}, Lics/com/runtime/ComSkeletonInstance;->sendFieldSetErrorResponse(ILics/com/runtime/ErrorCode;Lics/com/runtime/SessionTag;)I

    return-void
.end method

.method public static SendFieldSetResponse(Lics/com/serialization/common/Wrapper;ILics/com/runtime/ComSkeletonInstance;Lics/com/serialization/api/TransformProperty;Lics/com/runtime/SessionTag;)V
    .registers 5

    if-eqz p0, :cond_a

    .line 84
    invoke-static {p0, p3}, Lics/com/runtime/Skeleton;->SerializationWrapper(Lics/com/serialization/common/Wrapper;Lics/com/serialization/api/TransformProperty;)[B

    move-result-object p0

    const/4 p3, 0x0

    .line 85
    invoke-virtual {p2, p1, p3, p0, p4}, Lics/com/runtime/ComSkeletonInstance;->sendFieldSetResponse(II[BLics/com/runtime/SessionTag;)I

    :cond_a
    return-void
.end method

.method private static SerializationStructure(Lics/com/serialization/common/Structure;Lics/com/serialization/api/TransformProperty;)[B
    .registers 3

    .line 99
    new-instance v0, Lics/com/serialization/someip/SomeIPSerialization;

    invoke-direct {v0}, Lics/com/serialization/someip/SomeIPSerialization;-><init>()V

    .line 100
    invoke-interface {v0, p1}, Lics/com/serialization/api/Serialization;->createSerializeFactory(Lics/com/serialization/api/TransformProperty;)Lics/com/serialization/api/ObjectOutput;

    move-result-object p1

    .line 101
    invoke-virtual {p1, p0}, Lics/com/serialization/api/ObjectOutput;->serialize(Ljava/lang/Object;)[B

    move-result-object p0

    return-object p0
.end method

.method private static SerializationWrapper(Lics/com/serialization/common/Wrapper;Lics/com/serialization/api/TransformProperty;)[B
    .registers 3

    .line 104
    new-instance v0, Lics/com/serialization/someip/SomeIPSerialization;

    invoke-direct {v0}, Lics/com/serialization/someip/SomeIPSerialization;-><init>()V

    .line 105
    invoke-interface {v0, p1}, Lics/com/serialization/api/Serialization;->createSerializeFactory(Lics/com/serialization/api/TransformProperty;)Lics/com/serialization/api/ObjectOutput;

    move-result-object p1

    .line 106
    invoke-virtual {p1, p0}, Lics/com/serialization/api/ObjectOutput;->serialize(Ljava/lang/Object;)[B

    move-result-object p0

    return-object p0
.end method

.method public static executeRRMethodAsyncRequest(ILics/com/runtime/ComSkeletonInstance;[BLics/com/serialization/api/TransformProperty;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    .registers 5

    .line 93
    new-instance p0, Lics/com/serialization/someip/SomeIPSerialization;

    invoke-direct {p0}, Lics/com/serialization/someip/SomeIPSerialization;-><init>()V

    .line 94
    invoke-interface {p0, p3}, Lics/com/serialization/api/Serialization;->createDeserializeFactory(Lics/com/serialization/api/TransformProperty;)Lics/com/serialization/api/ObjectInput;

    move-result-object p0

    .line 95
    invoke-virtual {p0, p2, p4}, Lics/com/serialization/api/ObjectInput;->deserialize([BLjava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static sendEventNotify(ILics/com/runtime/ComSkeletonInstance;Lics/com/serialization/api/TransformProperty;Lics/com/serialization/common/Wrapper;)I
    .registers 4

    .line 19
    invoke-static {p3, p2}, Lics/com/runtime/Skeleton;->SerializationWrapper(Lics/com/serialization/common/Wrapper;Lics/com/serialization/api/TransformProperty;)[B

    move-result-object p2

    .line 20
    invoke-virtual {p1, p0, p2}, Lics/com/runtime/ComSkeletonInstance;->sendEventNotify(I[B)I

    move-result p0

    return p0
.end method

.method public static sendFieldNotify(ILics/com/runtime/ComSkeletonInstance;Lics/com/serialization/api/TransformProperty;Lics/com/serialization/common/Wrapper;)I
    .registers 4

    .line 24
    invoke-static {p3, p2}, Lics/com/runtime/Skeleton;->SerializationWrapper(Lics/com/serialization/common/Wrapper;Lics/com/serialization/api/TransformProperty;)[B

    move-result-object p2

    .line 25
    invoke-virtual {p1, p0, p2}, Lics/com/runtime/ComSkeletonInstance;->sendFieldNotify(I[B)I

    move-result p0

    return p0
.end method

.method public static sendMethodResponse(Lics/com/runtime/utils/concurrent/Future;ILics/com/runtime/ComSkeletonInstance;Lics/com/serialization/api/TransformProperty;Lics/com/runtime/SessionTag;)V
    .registers 6

    .line 29
    new-instance v0, Lics/com/runtime/Skeleton$1;

    invoke-direct {v0, p3, p2, p1, p4}, Lics/com/runtime/Skeleton$1;-><init>(Lics/com/serialization/api/TransformProperty;Lics/com/runtime/ComSkeletonInstance;ILics/com/runtime/SessionTag;)V

    .line 58
    invoke-interface {p0, v0}, Lics/com/runtime/utils/concurrent/Future;->addListener(Lics/com/runtime/utils/concurrent/FutureListenerBase;)Lics/com/runtime/utils/concurrent/Future;

    return-void
.end method
