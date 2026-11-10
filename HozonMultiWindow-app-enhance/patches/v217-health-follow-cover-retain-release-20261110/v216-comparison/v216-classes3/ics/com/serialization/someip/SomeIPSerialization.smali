.class public Lics/com/serialization/someip/SomeIPSerialization;
.super Ljava/lang/Object;
.source "SomeIPSerialization.java"

# interfaces
.implements Lics/com/serialization/api/Serialization;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createDeserializeFactory(Lics/com/serialization/api/TransformProperty;)Lics/com/serialization/api/ObjectInput;
    .registers 3

    if-nez p1, :cond_9

    .line 57
    new-instance p1, Lics/com/serialization/someip/SomeIPObjectInput;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lics/com/serialization/someip/SomeIPObjectInput;-><init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V

    return-object p1

    .line 60
    :cond_9
    instance-of v0, p1, Lics/com/serialization/someip/SomeIPTransformProperty;

    if-eqz v0, :cond_15

    .line 61
    new-instance v0, Lics/com/serialization/someip/SomeIPObjectInput;

    check-cast p1, Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-direct {v0, p1}, Lics/com/serialization/someip/SomeIPObjectInput;-><init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V

    return-object v0

    .line 64
    :cond_15
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "The instance is not a SomeIPTransformProperty type"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createSerializeFactory(Lics/com/serialization/api/TransformProperty;)Lics/com/serialization/api/ObjectOutput;
    .registers 3

    if-nez p1, :cond_9

    .line 44
    new-instance p1, Lics/com/serialization/someip/SomeIPObjectOutput;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lics/com/serialization/someip/SomeIPObjectOutput;-><init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V

    return-object p1

    .line 47
    :cond_9
    instance-of v0, p1, Lics/com/serialization/someip/SomeIPTransformProperty;

    if-eqz v0, :cond_15

    .line 48
    new-instance v0, Lics/com/serialization/someip/SomeIPObjectOutput;

    check-cast p1, Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-direct {v0, p1}, Lics/com/serialization/someip/SomeIPObjectOutput;-><init>(Lics/com/serialization/someip/SomeIPTransformProperty;)V

    return-object v0

    .line 51
    :cond_15
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "The instance is not a SomeIPTransformProperty type"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
