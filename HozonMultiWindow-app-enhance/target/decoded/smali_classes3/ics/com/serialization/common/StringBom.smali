.class public Lics/com/serialization/common/StringBom;
.super Ljava/lang/Object;
.source "StringBom.java"


# static fields
.field private static final BOMS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/nio/charset/Charset;",
            "Lics/com/serialization/common/StringBom;",
            ">;"
        }
    .end annotation
.end field

.field public static final UTF_16BE:Lics/com/serialization/common/StringBom;

.field public static final UTF_16LE:Lics/com/serialization/common/StringBom;

.field public static final UTF_8:Lics/com/serialization/common/StringBom;


# instance fields
.field private final bytes:[I

.field private final charsetName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 39
    new-instance v0, Lics/com/serialization/common/StringBom;

    const/4 v1, 0x3

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    const-string v2, "UTF-8"

    invoke-direct {v0, v2, v1}, Lics/com/serialization/common/StringBom;-><init>(Ljava/lang/String;[I)V

    sput-object v0, Lics/com/serialization/common/StringBom;->UTF_8:Lics/com/serialization/common/StringBom;

    .line 42
    new-instance v0, Lics/com/serialization/common/StringBom;

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const-string v3, "UTF-16BE"

    invoke-direct {v0, v3, v2}, Lics/com/serialization/common/StringBom;-><init>(Ljava/lang/String;[I)V

    sput-object v0, Lics/com/serialization/common/StringBom;->UTF_16BE:Lics/com/serialization/common/StringBom;

    .line 45
    new-instance v0, Lics/com/serialization/common/StringBom;

    new-array v1, v1, [I

    fill-array-data v1, :array_2

    const-string v2, "UTF-16LE"

    invoke-direct {v0, v2, v1}, Lics/com/serialization/common/StringBom;-><init>(Ljava/lang/String;[I)V

    sput-object v0, Lics/com/serialization/common/StringBom;->UTF_16LE:Lics/com/serialization/common/StringBom;

    .line 48
    new-instance v0, Lics/com/serialization/common/StringBom;

    const/4 v1, 0x4

    new-array v2, v1, [I

    fill-array-data v2, :array_3

    const-string v3, "UTF-32BE"

    invoke-direct {v0, v3, v2}, Lics/com/serialization/common/StringBom;-><init>(Ljava/lang/String;[I)V

    .line 51
    new-instance v0, Lics/com/serialization/common/StringBom;

    new-array v1, v1, [I

    fill-array-data v1, :array_4

    const-string v2, "UTF-32LE"

    invoke-direct {v0, v2, v1}, Lics/com/serialization/common/StringBom;-><init>(Ljava/lang/String;[I)V

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lics/com/serialization/common/StringBom;->BOMS:Ljava/util/Map;

    .line 61
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    sget-object v2, Lics/com/serialization/common/StringBom;->UTF_8:Lics/com/serialization/common/StringBom;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lics/com/serialization/common/StringBom;->BOMS:Ljava/util/Map;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    sget-object v2, Lics/com/serialization/common/StringBom;->UTF_16BE:Lics/com/serialization/common/StringBom;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lics/com/serialization/common/StringBom;->BOMS:Ljava/util/Map;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    sget-object v2, Lics/com/serialization/common/StringBom;->UTF_16LE:Lics/com/serialization/common/StringBom;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :array_0
    .array-data 4
        0xef
        0xbb
        0xbf
    .end array-data

    :array_1
    .array-data 4
        0xfe
        0xff
    .end array-data

    :array_2
    .array-data 4
        0xff
        0xfe
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
        0xfe
        0xff
    .end array-data

    :array_4
    .array-data 4
        0xff
        0xfe
        0x0
        0x0
    .end array-data
.end method

.method public varargs constructor <init>(Ljava/lang/String;[I)V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    .line 77
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p2, :cond_0

    .line 80
    array-length v0, p2

    if-eqz v0, :cond_0

    .line 83
    iput-object p1, p0, Lics/com/serialization/common/StringBom;->charsetName:Ljava/lang/String;

    .line 84
    invoke-virtual {p2}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    return-void

    .line 81
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No bytes specified"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 78
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No charsetName specified"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static checkBom(Ljava/nio/ByteBuffer;[B)Z
    .locals 4

    .line 199
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    array-length v1, p1

    const/4 v2, 0x0

    if-gt v0, v1, :cond_0

    return v2

    :cond_0
    move v0, v2

    .line 203
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    .line 204
    aget-byte v1, p1, v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    if-eq v1, v3, :cond_1

    return v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static getBom(Ljava/nio/charset/Charset;)Lics/com/serialization/common/StringBom;
    .locals 1

    .line 191
    sget-object v0, Lics/com/serialization/common/StringBom;->BOMS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    sget-object v0, Lics/com/serialization/common/StringBom;->BOMS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lics/com/serialization/common/StringBom;

    return-object p0

    .line 192
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "No charsetName specified (UTF_8 or UTF_16BE or UTF_16LE)"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    .line 96
    instance-of v0, p1, Lics/com/serialization/common/StringBom;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 99
    :cond_0
    check-cast p1, Lics/com/serialization/common/StringBom;

    .line 100
    iget-object v0, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    array-length v0, v0

    invoke-virtual {p1}, Lics/com/serialization/common/StringBom;->length()I

    move-result v2

    if-eq v0, v2, :cond_1

    return v1

    :cond_1
    move v0, v1

    .line 103
    :goto_0
    iget-object v2, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    array-length v3, v2

    if-ge v0, v3, :cond_3

    .line 104
    aget v2, v2, v0

    invoke-virtual {p1, v0}, Lics/com/serialization/common/StringBom;->get(I)I

    move-result v3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method public get(I)I
    .locals 1

    .line 118
    iget-object v0, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    aget p1, v0, p1

    return p1
.end method

.method public getBytes()[B
    .locals 4

    .line 127
    iget-object v0, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    array-length v0, v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 128
    :goto_0
    iget-object v2, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 129
    aget v2, v2, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public hashCode()I
    .locals 5

    .line 151
    const-class v0, Lics/com/serialization/common/StringBom;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 152
    iget-object v1, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget v4, v1, v3

    add-int/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public length()I
    .locals 1

    .line 164
    iget-object v0, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 175
    const-class v1, Lics/com/serialization/common/StringBom;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5b

    .line 176
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 177
    iget-object v1, p0, Lics/com/serialization/common/StringBom;->charsetName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    .line 178
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 179
    :goto_0
    iget-object v2, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    const-string v2, ","

    .line 181
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const-string v2, "0x"

    .line 183
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    iget-object v2, p0, Lics/com/serialization/common/StringBom;->bytes:[I

    aget v2, v2, v1

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0x5d

    .line 186
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 187
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
