.class public Lics/com/serialization/someip/SomeIPTransformProperty;
.super Ljava/lang/Object;
.source "SomeIPTransformProperty.java"

# interfaces
.implements Lics/com/serialization/api/TransformProperty;


# static fields
.field public static final DEFAULT_ALIGNMENT:Lics/com/serialization/common/Alignment;

.field public static final DEFAULT_ARRAY_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

.field public static final DEFAULT_BYTE_ORDER:Ljava/nio/ByteOrder;

.field public static final DEFAULT_MAP_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

.field public static final DEFAULT_STRING_ENCODING:Ljava/nio/charset/Charset;

.field public static final DEFAULT_STRING_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

.field public static final DEFAULT_STRUCT_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

.field public static final DEFAULT_UNION_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

.field public static final DEFAULT_UNION_TYPE_FIELD_SIZE:Lics/com/serialization/common/UnionTypeFieldSize;

.field public static final DEFAULT_VECTOR_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;


# instance fields
.field private alignment:Lics/com/serialization/common/Alignment;

.field private arrayLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

.field private byteOrder:Ljava/nio/ByteOrder;

.field private implementsLegacyString:Z

.field private mapLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

.field private stringEncoding:Ljava/nio/charset/Charset;

.field private stringLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

.field private structLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

.field private unionLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

.field private unionTypeFieldSize:Lics/com/serialization/common/UnionTypeFieldSize;

.field private vectorLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 40
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_BYTE_ORDER:Ljava/nio/ByteOrder;

    .line 41
    sget-object v0, Lics/com/serialization/common/Alignment;->ALIGNMENT_8BIT:Lics/com/serialization/common/Alignment;

    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_ALIGNMENT:Lics/com/serialization/common/Alignment;

    .line 42
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_STRING_ENCODING:Ljava/nio/charset/Charset;

    .line 46
    sget-object v0, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_STRING_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    .line 47
    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_ARRAY_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    .line 48
    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_VECTOR_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    .line 49
    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_MAP_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    .line 50
    sget-object v0, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_0BIT:Lics/com/serialization/common/LengthFieldSize;

    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_STRUCT_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    .line 51
    sget-object v0, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_UNION_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    .line 52
    sget-object v0, Lics/com/serialization/common/UnionTypeFieldSize;->UNION_TYPE_FIELD_SIZE_32BIT:Lics/com/serialization/common/UnionTypeFieldSize;

    sput-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_UNION_TYPE_FIELD_SIZE:Lics/com/serialization/common/UnionTypeFieldSize;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_ALIGNMENT:Lics/com/serialization/common/Alignment;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->alignment:Lics/com/serialization/common/Alignment;

    .line 100
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_BYTE_ORDER:Ljava/nio/ByteOrder;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->byteOrder:Ljava/nio/ByteOrder;

    .line 101
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_STRING_ENCODING:Ljava/nio/charset/Charset;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->stringEncoding:Ljava/nio/charset/Charset;

    .line 102
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_STRING_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->stringLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 103
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_ARRAY_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->arrayLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 104
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_VECTOR_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->vectorLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 105
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_MAP_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->mapLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 106
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_STRUCT_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->structLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 107
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_UNION_LENGTH_FIELD_SIZE:Lics/com/serialization/common/LengthFieldSize;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->unionLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 108
    sget-object v0, Lics/com/serialization/someip/SomeIPTransformProperty;->DEFAULT_UNION_TYPE_FIELD_SIZE:Lics/com/serialization/common/UnionTypeFieldSize;

    iput-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->unionTypeFieldSize:Lics/com/serialization/common/UnionTypeFieldSize;

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->implementsLegacyString:Z

    return-void
.end method

.method public constructor <init>(Lics/com/serialization/common/Alignment;Ljava/nio/ByteOrder;Ljava/nio/charset/Charset;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/LengthFieldSize;Lics/com/serialization/common/UnionTypeFieldSize;ZZZ)V
    .registers 12

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->alignment:Lics/com/serialization/common/Alignment;

    .line 120
    iput-object p2, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->byteOrder:Ljava/nio/ByteOrder;

    .line 121
    iput-object p3, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->stringEncoding:Ljava/nio/charset/Charset;

    .line 122
    iput-object p4, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->stringLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 123
    iput-object p5, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->arrayLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 124
    iput-object p6, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->structLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 125
    iput-object p7, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->unionLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 126
    iput-object p8, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->unionTypeFieldSize:Lics/com/serialization/common/UnionTypeFieldSize;

    .line 129
    iput-boolean p11, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->implementsLegacyString:Z

    .line 130
    sget-object p1, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_0BIT:Lics/com/serialization/common/LengthFieldSize;

    if-ne p5, p1, :cond_20

    .line 131
    sget-object p1, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->vectorLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 132
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->mapLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    goto :goto_24

    .line 134
    :cond_20
    iput-object p5, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->vectorLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 135
    iput-object p5, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->mapLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    :goto_24
    return-void
.end method


# virtual methods
.method public getAlignment()Lics/com/serialization/common/Alignment;
    .registers 2

    .line 141
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->alignment:Lics/com/serialization/common/Alignment;

    return-object v0
.end method

.method public getArrayLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;
    .registers 2

    .line 181
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->arrayLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    return-object v0
.end method

.method public getByteOrder()Ljava/nio/ByteOrder;
    .registers 2

    .line 151
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->byteOrder:Ljava/nio/ByteOrder;

    return-object v0
.end method

.method public getMapLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;
    .registers 2

    .line 201
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->mapLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    return-object v0
.end method

.method public getStringEncoding()Ljava/nio/charset/Charset;
    .registers 2

    .line 161
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->stringEncoding:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method public getStringLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;
    .registers 2

    .line 171
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->stringLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    return-object v0
.end method

.method public getStructLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;
    .registers 2

    .line 206
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->structLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    return-object v0
.end method

.method public getUnionLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;
    .registers 2

    .line 216
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->unionLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    return-object v0
.end method

.method public getUnionTypeFieldSize()Lics/com/serialization/common/UnionTypeFieldSize;
    .registers 2

    .line 226
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->unionTypeFieldSize:Lics/com/serialization/common/UnionTypeFieldSize;

    return-object v0
.end method

.method public getVectorLengthFieldSize()Lics/com/serialization/common/LengthFieldSize;
    .registers 2

    .line 197
    iget-object v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->vectorLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    return-object v0
.end method

.method public isImplementsLegacyString()Z
    .registers 2

    .line 256
    iget-boolean v0, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->implementsLegacyString:Z

    return v0
.end method

.method public setAlignment(Lics/com/serialization/common/Alignment;)V
    .registers 2

    .line 146
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->alignment:Lics/com/serialization/common/Alignment;

    return-void
.end method

.method public setArrayLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V
    .registers 3

    .line 186
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->arrayLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 187
    sget-object v0, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_0BIT:Lics/com/serialization/common/LengthFieldSize;

    if-ne p1, v0, :cond_d

    .line 188
    sget-object p1, Lics/com/serialization/common/LengthFieldSize;->LENGTH_FIELD_SIZE_32BIT:Lics/com/serialization/common/LengthFieldSize;

    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->vectorLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 189
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->mapLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    goto :goto_11

    .line 191
    :cond_d
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->vectorLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    .line 192
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->mapLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    :goto_11
    return-void
.end method

.method public setByteOrder(Ljava/nio/ByteOrder;)V
    .registers 2

    .line 156
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->byteOrder:Ljava/nio/ByteOrder;

    return-void
.end method

.method public setDynamicLengthFieldSize(Z)V
    .registers 2

    return-void
.end method

.method public setImplementsLegacyString(Z)V
    .registers 2

    .line 261
    iput-boolean p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->implementsLegacyString:Z

    return-void
.end method

.method public setSessionHandling(Z)V
    .registers 2

    return-void
.end method

.method public setStringEncoding(Ljava/nio/charset/Charset;)V
    .registers 2

    .line 166
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->stringEncoding:Ljava/nio/charset/Charset;

    return-void
.end method

.method public setStringLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V
    .registers 2

    .line 176
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->stringLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    return-void
.end method

.method public setStructLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V
    .registers 2

    .line 211
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->structLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    return-void
.end method

.method public setUnionLengthFieldSize(Lics/com/serialization/common/LengthFieldSize;)V
    .registers 2

    .line 221
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->unionLengthFieldSize:Lics/com/serialization/common/LengthFieldSize;

    return-void
.end method

.method public setUnionTypeFieldSize(Lics/com/serialization/common/UnionTypeFieldSize;)V
    .registers 2

    .line 231
    iput-object p1, p0, Lics/com/serialization/someip/SomeIPTransformProperty;->unionTypeFieldSize:Lics/com/serialization/common/UnionTypeFieldSize;

    return-void
.end method
