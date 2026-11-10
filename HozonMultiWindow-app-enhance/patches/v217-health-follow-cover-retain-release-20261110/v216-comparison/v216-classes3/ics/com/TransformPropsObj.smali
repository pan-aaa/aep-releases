.class public Lics/com/TransformPropsObj;
.super Ljava/lang/Object;
.source "TransformPropsObj.java"


# static fields
.field private static instance:Lics/com/TransformPropsObj;


# instance fields
.field public AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

.field public kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Lics/com/TransformPropsObj;

    invoke-direct {v0}, Lics/com/TransformPropsObj;-><init>()V

    sput-object v0, Lics/com/TransformPropsObj;->instance:Lics/com/TransformPropsObj;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-direct {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;-><init>()V

    iput-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    .line 52
    sget-object v1, Lics/com/serialization/common/Alignment;->ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setAlignment(Lics/com/serialization/common/Alignment;)V

    .line 53
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setByteOrder(Ljava/nio/ByteOrder;)V

    .line 54
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setImplementsLegacyString(Z)V

    .line 55
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setDynamicLengthFieldSize(Z)V

    .line 56
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setSessionHandling(Z)V

    .line 57
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    sget-object v2, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    invoke-interface {v0, v2}, Lics/com/serialization/api/TransformProperty;->setArrayLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V

    .line 58
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    sget-object v2, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    invoke-interface {v0, v2}, Lics/com/serialization/api/TransformProperty;->setStringLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V

    .line 59
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    sget-object v2, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_0BIT:Lics/com/serialization/common/LengthFieldSize;

    invoke-interface {v0, v2}, Lics/com/serialization/api/TransformProperty;->setStructLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V

    .line 60
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    sget-object v2, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    invoke-interface {v0, v2}, Lics/com/serialization/api/TransformProperty;->setUnionLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V

    .line 61
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    sget-object v2, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_32BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    invoke-interface {v0, v2}, Lics/com/serialization/api/TransformProperty;->setUnionTypeFieldSize(Lics/com/serialization/common/UnionTypeFieldSize;)V

    .line 62
    iget-object v0, p0, Lics/com/TransformPropsObj;->kDefaultSomeipTransformationProps:Lics/com/serialization/api/TransformProperty;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-interface {v0, v2}, Lics/com/serialization/api/TransformProperty;->setStringEncoding(Ljava/nio/charset/Charset;)V

    .line 64
    new-instance v0, Lics/com/serialization/someip/SomeIPTransformProperty;

    invoke-direct {v0}, Lics/com/serialization/someip/SomeIPTransformProperty;-><init>()V

    iput-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    .line 65
    sget-object v2, Lics/com/serialization/common/Alignment;->ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;

    invoke-interface {v0, v2}, Lics/com/serialization/api/TransformProperty;->setAlignment(Lics/com/serialization/common/Alignment;)V

    .line 66
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-interface {v0, v2}, Lics/com/serialization/api/TransformProperty;->setByteOrder(Ljava/nio/ByteOrder;)V

    .line 67
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setImplementsLegacyString(Z)V

    .line 68
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setDynamicLengthFieldSize(Z)V

    .line 69
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setSessionHandling(Z)V

    .line 70
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    sget-object v1, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_0BIT:Lics/com/serialization/common/LengthFieldSize;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setArrayLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V

    .line 71
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    sget-object v1, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setStringLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V

    .line 72
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    sget-object v1, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_0BIT:Lics/com/serialization/common/LengthFieldSize;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setStructLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V

    .line 73
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    sget-object v1, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setUnionLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V

    .line 74
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    sget-object v1, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_32BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setUnionTypeFieldSize(Lics/com/serialization/common/UnionTypeFieldSize;)V

    .line 75
    iget-object v0, p0, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-interface {v0, v1}, Lics/com/serialization/api/TransformProperty;->setStringEncoding(Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public static instance()Lics/com/TransformPropsObj;
    .registers 1

    .line 47
    sget-object v0, Lics/com/TransformPropsObj;->instance:Lics/com/TransformPropsObj;

    return-object v0
.end method
