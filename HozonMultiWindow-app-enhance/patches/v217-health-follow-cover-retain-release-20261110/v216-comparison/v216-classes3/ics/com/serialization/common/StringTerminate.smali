.class public Lics/com/serialization/common/StringTerminate;
.super Ljava/lang/Object;
.source "StringTerminate.java"


# static fields
.field private static final TERMINATES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/nio/charset/Charset;",
            "Lics/com/serialization/common/StringTerminate;",
            ">;"
        }
    .end annotation
.end field

.field public static final UTF_16BE:Lics/com/serialization/common/StringTerminate;

.field public static final UTF_16LE:Lics/com/serialization/common/StringTerminate;

.field public static final UTF_8:Lics/com/serialization/common/StringTerminate;


# instance fields
.field private final bytes:[I

.field private final charsetName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 38
    new-instance v0, Lics/com/serialization/common/StringTerminate;

    const/4 v1, 0x1

    new-array v1, v1, [I

    const/4 v2, 0x0

    aput v2, v1, v2

    const-string v2, "UTF-8"

    invoke-direct {v0, v2, v1}, Lics/com/serialization/common/StringTerminate;-><init>(Ljava/lang/String;[I)V

    sput-object v0, Lics/com/serialization/common/StringTerminate;->UTF_8:Lics/com/serialization/common/StringTerminate;

    .line 41
    new-instance v0, Lics/com/serialization/common/StringTerminate;

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_4e

    const-string v3, "UTF-16BE"

    invoke-direct {v0, v3, v2}, Lics/com/serialization/common/StringTerminate;-><init>(Ljava/lang/String;[I)V

    sput-object v0, Lics/com/serialization/common/StringTerminate;->UTF_16BE:Lics/com/serialization/common/StringTerminate;

    .line 44
    new-instance v0, Lics/com/serialization/common/StringTerminate;

    new-array v1, v1, [I

    fill-array-data v1, :array_56

    const-string v2, "UTF-16LE"

    invoke-direct {v0, v2, v1}, Lics/com/serialization/common/StringTerminate;-><init>(Ljava/lang/String;[I)V

    sput-object v0, Lics/com/serialization/common/StringTerminate;->UTF_16LE:Lics/com/serialization/common/StringTerminate;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lics/com/serialization/common/StringTerminate;->TERMINATES:Ljava/util/Map;

    .line 51
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    sget-object v2, Lics/com/serialization/common/StringTerminate;->UTF_8:Lics/com/serialization/common/StringTerminate;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lics/com/serialization/common/StringTerminate;->TERMINATES:Ljava/util/Map;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    sget-object v2, Lics/com/serialization/common/StringTerminate;->UTF_16BE:Lics/com/serialization/common/StringTerminate;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lics/com/serialization/common/StringTerminate;->TERMINATES:Ljava/util/Map;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    sget-object v2, Lics/com/serialization/common/StringTerminate;->UTF_16LE:Lics/com/serialization/common/StringTerminate;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :array_4e
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_56
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public varargs constructor <init>(Ljava/lang/String;[I)V
    .registers 4

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_23

    .line 67
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    if-eqz p2, :cond_1b

    .line 70
    array-length v0, p2

    if-eqz v0, :cond_1b

    .line 73
    iput-object p1, p0, Lics/com/serialization/common/StringTerminate;->charsetName:Ljava/lang/String;

    .line 74
    invoke-virtual {p2}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    return-void

    .line 71
    :cond_1b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No bytes specified"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 68
    :cond_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No charsetName specified"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static getTerminates(Ljava/nio/charset/Charset;)Lics/com/serialization/common/StringTerminate;
    .registers 2

    .line 181
    sget-object v0, Lics/com/serialization/common/StringTerminate;->TERMINATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 184
    sget-object v0, Lics/com/serialization/common/StringTerminate;->TERMINATES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lics/com/serialization/common/StringTerminate;

    return-object p0

    .line 182
    :cond_11
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "No charsetName specified (UTF_8 or UTF_16BE or UTF_16LE)"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 86
    instance-of v0, p1, Lics/com/serialization/common/StringTerminate;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 89
    :cond_6
    check-cast p1, Lics/com/serialization/common/StringTerminate;

    .line 90
    iget-object v0, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    array-length v0, v0

    invoke-virtual {p1}, Lics/com/serialization/common/StringTerminate;->length()I

    move-result v2

    if-eq v0, v2, :cond_12

    return v1

    :cond_12
    move v0, v1

    .line 93
    :goto_13
    iget-object v2, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    array-length v3, v2

    if-ge v0, v3, :cond_24

    .line 94
    aget v2, v2, v0

    invoke-virtual {p1, v0}, Lics/com/serialization/common/StringTerminate;->get(I)I

    move-result v3

    if-eq v2, v3, :cond_21

    return v1

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_24
    const/4 p1, 0x1

    return p1
.end method

.method public get(I)I
    .registers 3

    .line 108
    iget-object v0, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    aget p1, v0, p1

    return p1
.end method

.method public getBytes()[B
    .registers 5

    .line 117
    iget-object v0, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    array-length v0, v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 118
    :goto_6
    iget-object v2, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    array-length v3, v2

    if-ge v1, v3, :cond_13

    .line 119
    aget v2, v2, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_13
    return-object v0
.end method

.method public hashCode()I
    .registers 6

    .line 141
    const-class v0, Lics/com/serialization/common/StringTerminate;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 142
    iget-object v1, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_12

    aget v4, v1, v3

    add-int/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_12
    return v0
.end method

.method public length()I
    .registers 2

    .line 154
    iget-object v0, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 165
    const-class v1, Lics/com/serialization/common/StringTerminate;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5b

    .line 166
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 167
    iget-object v1, p0, Lics/com/serialization/common/StringTerminate;->charsetName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    .line 168
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 169
    :goto_1e
    iget-object v2, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    array-length v2, v2

    if-ge v1, v2, :cond_45

    if-lez v1, :cond_2a

    const-string v2, ","

    .line 171
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2a
    const-string v2, "0x"

    .line 173
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    iget-object v2, p0, Lics/com/serialization/common/StringTerminate;->bytes:[I

    aget v2, v2, v1

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    :cond_45
    const/16 v1, 0x5d

    .line 176
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 177
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
