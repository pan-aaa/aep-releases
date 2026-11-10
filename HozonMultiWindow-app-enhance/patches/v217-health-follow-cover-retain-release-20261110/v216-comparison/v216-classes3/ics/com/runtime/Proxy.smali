.class public Lics/com/runtime/Proxy;
.super Ljava/lang/Object;
.source "Proxy.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static SerializationStructure(Lics/com/serialization/common/Structure;Lics/com/serialization/api/TransformProperty;)[B
    .registers 3

    .line 50
    new-instance v0, Lics/com/serialization/someip/SomeIPSerialization;

    invoke-direct {v0}, Lics/com/serialization/someip/SomeIPSerialization;-><init>()V

    .line 51
    invoke-interface {v0, p1}, Lics/com/serialization/api/Serialization;->createSerializeFactory(Lics/com/serialization/api/TransformProperty;)Lics/com/serialization/api/ObjectOutput;

    move-result-object p1

    .line 52
    invoke-virtual {p1, p0}, Lics/com/serialization/api/ObjectOutput;->serialize(Ljava/lang/Object;)[B

    move-result-object p0

    return-object p0
.end method

.method private static SerializationWrapper(Lics/com/serialization/common/Wrapper;Lics/com/serialization/api/TransformProperty;)[B
    .registers 3

    .line 56
    new-instance v0, Lics/com/serialization/someip/SomeIPSerialization;

    invoke-direct {v0}, Lics/com/serialization/someip/SomeIPSerialization;-><init>()V

    .line 57
    invoke-interface {v0, p1}, Lics/com/serialization/api/Serialization;->createSerializeFactory(Lics/com/serialization/api/TransformProperty;)Lics/com/serialization/api/ObjectOutput;

    move-result-object p1

    .line 58
    invoke-virtual {p1, p0}, Lics/com/serialization/api/ObjectOutput;->serialize(Ljava/lang/Object;)[B

    move-result-object p0

    return-object p0
.end method

.method public static executeRRMethodAsyncResponse(ILics/com/runtime/ComProxyInstance;[BLics/com/serialization/api/TransformProperty;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    .registers 5

    .line 44
    new-instance p0, Lics/com/serialization/someip/SomeIPSerialization;

    invoke-direct {p0}, Lics/com/serialization/someip/SomeIPSerialization;-><init>()V

    .line 45
    invoke-interface {p0, p3}, Lics/com/serialization/api/Serialization;->createDeserializeFactory(Lics/com/serialization/api/TransformProperty;)Lics/com/serialization/api/ObjectInput;

    move-result-object p0

    .line 46
    invoke-virtual {p0, p2, p4}, Lics/com/serialization/api/ObjectInput;->deserialize([BLjava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static sendFFMethodRequest(ILics/com/runtime/ComProxyInstance;Lics/com/serialization/api/TransformProperty;Lics/com/serialization/common/Wrapper;)V
    .registers 5

    const/4 v0, 0x0

    new-array v0, v0, [B

    if-eqz p3, :cond_9

    .line 28
    invoke-static {p3, p2}, Lics/com/runtime/Proxy;->SerializationWrapper(Lics/com/serialization/common/Wrapper;Lics/com/serialization/api/TransformProperty;)[B

    move-result-object v0

    :cond_9
    const/4 p2, 0x1

    const/4 p3, 0x0

    .line 30
    invoke-virtual {p1, p0, p2, v0, p3}, Lics/com/runtime/ComProxyInstance;->sendMethodRequest(IZ[BLics/com/runtime/PromiseTag;)I

    return-void
.end method

.method public static sendFieldGetRequest(ILics/com/runtime/ComProxyInstance;Lics/com/runtime/PromiseTag;)V
    .registers 4

    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 35
    invoke-virtual {p1, p0, v0, p2}, Lics/com/runtime/ComProxyInstance;->sendFieldGetRequest(I[BLics/com/runtime/PromiseTag;)I

    return-void
.end method

.method public static sendFieldSetRequest(ILics/com/runtime/ComProxyInstance;Lics/com/serialization/api/TransformProperty;Lics/com/runtime/PromiseTag;Lics/com/serialization/common/Wrapper;)V
    .registers 5

    .line 39
    invoke-static {p4, p2}, Lics/com/runtime/Proxy;->SerializationWrapper(Lics/com/serialization/common/Wrapper;Lics/com/serialization/api/TransformProperty;)[B

    move-result-object p2

    .line 40
    invoke-virtual {p1, p0, p2, p3}, Lics/com/runtime/ComProxyInstance;->sendFieldSetRequest(I[BLics/com/runtime/PromiseTag;)I

    return-void
.end method

.method public static sendRRMethodRequest(ILics/com/runtime/ComProxyInstance;Lics/com/serialization/api/TransformProperty;Lics/com/runtime/PromiseTag;Lics/com/serialization/common/Wrapper;)V
    .registers 7

    const/4 v0, 0x0

    new-array v1, v0, [B

    if-eqz p4, :cond_9

    .line 20
    invoke-static {p4, p2}, Lics/com/runtime/Proxy;->SerializationWrapper(Lics/com/serialization/common/Wrapper;Lics/com/serialization/api/TransformProperty;)[B

    move-result-object v1

    .line 22
    :cond_9
    invoke-virtual {p1, p0, v0, v1, p3}, Lics/com/runtime/ComProxyInstance;->sendMethodRequest(IZ[BLics/com/runtime/PromiseTag;)I

    return-void
.end method
