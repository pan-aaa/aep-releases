.class public final Lics/com/runtime/utils/StringUtil;
.super Ljava/lang/Object;
.source "StringUtil.java"


# static fields
.field private static final BYTE2HEX_NOPAD:[Ljava/lang/String;

.field private static final BYTE2HEX_PAD:[Ljava/lang/String;

.field private static final HEX2B:[B


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const-string v0, "([_.a-zA-Z0-9][-_.a-zA-Z0-9]*)[=](.*)"

    .line 30
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    const-string v0, "^\\d+$"

    .line 31
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    const-string v0, "^\\[((\\s*\\{\\s*[\\w_\\-\\.]+\\s*:\\s*.+?\\s*\\}\\s*,?\\s*)+)\\s*\\]$"

    .line 32
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    const-string v0, "^\\{\\s*([\\w-_\\.]+)\\s*:\\s*(.+)\\s*\\}$"

    .line 33
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    const-string v0, "\\s*[,]+\\s*"

    .line 34
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    const/16 v0, 0x100

    new-array v1, v0, [Ljava/lang/String;

    .line 36
    sput-object v1, Lics/com/runtime/utils/StringUtil;->BYTE2HEX_PAD:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    .line 37
    sput-object v0, Lics/com/runtime/utils/StringUtil;->BYTE2HEX_NOPAD:[Ljava/lang/String;

    const/4 v0, 0x0

    move v1, v0

    .line 49
    :goto_25
    sget-object v2, Lics/com/runtime/utils/StringUtil;->BYTE2HEX_PAD:[Ljava/lang/String;

    array-length v2, v2

    const/16 v3, 0x30

    const/16 v4, 0xf

    if-ge v1, v2, :cond_50

    .line 50
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 51
    sget-object v5, Lics/com/runtime/utils/StringUtil;->BYTE2HEX_PAD:[Ljava/lang/String;

    if-le v1, v4, :cond_38

    move-object v3, v2

    goto :goto_47

    :cond_38
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_47
    aput-object v3, v5, v1

    .line 52
    sget-object v3, Lics/com/runtime/utils/StringUtil;->BYTE2HEX_NOPAD:[Ljava/lang/String;

    aput-object v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    :cond_50
    const/high16 v1, 0x10000

    new-array v1, v1, [B

    .line 57
    sput-object v1, Lics/com/runtime/utils/StringUtil;->HEX2B:[B

    const/4 v2, -0x1

    .line 58
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 59
    sget-object v1, Lics/com/runtime/utils/StringUtil;->HEX2B:[B

    aput-byte v0, v1, v3

    const/16 v0, 0x31

    const/4 v2, 0x1

    .line 60
    aput-byte v2, v1, v0

    const/16 v0, 0x32

    const/4 v2, 0x2

    .line 61
    aput-byte v2, v1, v0

    const/16 v0, 0x33

    const/4 v2, 0x3

    .line 62
    aput-byte v2, v1, v0

    const/16 v0, 0x34

    const/4 v2, 0x4

    .line 63
    aput-byte v2, v1, v0

    const/16 v0, 0x35

    const/4 v2, 0x5

    .line 64
    aput-byte v2, v1, v0

    const/16 v0, 0x36

    const/4 v2, 0x6

    .line 65
    aput-byte v2, v1, v0

    const/16 v0, 0x37

    const/4 v2, 0x7

    .line 66
    aput-byte v2, v1, v0

    const/16 v0, 0x38

    const/16 v2, 0x8

    .line 67
    aput-byte v2, v1, v0

    const/16 v0, 0x39

    const/16 v2, 0x9

    .line 68
    aput-byte v2, v1, v0

    const/16 v0, 0x41

    const/16 v2, 0xa

    .line 69
    aput-byte v2, v1, v0

    const/16 v0, 0x42

    const/16 v3, 0xb

    .line 70
    aput-byte v3, v1, v0

    const/16 v0, 0x43

    const/16 v5, 0xc

    .line 71
    aput-byte v5, v1, v0

    const/16 v0, 0x44

    const/16 v6, 0xd

    .line 72
    aput-byte v6, v1, v0

    const/16 v0, 0x45

    const/16 v7, 0xe

    .line 73
    aput-byte v7, v1, v0

    const/16 v0, 0x46

    .line 74
    aput-byte v4, v1, v0

    const/16 v0, 0x61

    .line 75
    aput-byte v2, v1, v0

    const/16 v0, 0x62

    .line 76
    aput-byte v3, v1, v0

    const/16 v0, 0x63

    .line 77
    aput-byte v5, v1, v0

    const/16 v0, 0x64

    .line 78
    aput-byte v6, v1, v0

    const/16 v0, 0x65

    .line 79
    aput-byte v7, v1, v0

    const/16 v0, 0x66

    .line 80
    aput-byte v4, v1, v0

    return-void
.end method

.method public static isEquals(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    if-eqz p0, :cond_10

    if-nez p1, :cond_b

    goto :goto_10

    .line 827
    :cond_b
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_10
    :goto_10
    const/4 p0, 0x0

    return p0
.end method

.method public static simpleClassName(Ljava/lang/Class;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "clazz"

    .line 301
    invoke-static {p0, v0}, Lics/com/runtime/utils/CheckUtil;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p0, Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    .line 302
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_1a

    add-int/lit8 v0, v0, 0x1

    .line 304
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1a
    return-object p0
.end method

.method public static simpleClassName(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_5

    const-string p0, "null_object"

    return-object p0

    .line 292
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lics/com/runtime/utils/StringUtil;->simpleClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
