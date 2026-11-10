.class public Lcom/hozonauto/commonbase/utils/UrlEncoderUtils;
.super Ljava/lang/Object;
.source "UrlEncoderUtils.java"


# direct methods
.method public static hasUrlEncoded(Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    .line 39
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_33

    .line 40
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x25

    if-ne v2, v4, :cond_30

    add-int/lit8 v2, v1, 0x2

    .line 41
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_30

    add-int/2addr v1, v3

    .line 43
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 44
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    .line 45
    invoke-static {v1}, Lcom/hozonauto/commonbase/utils/UrlEncoderUtils;->isValidHexChar(C)Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-static {p0}, Lcom/hozonauto/commonbase/utils/UrlEncoderUtils;->isValidHexChar(C)Z

    move-result p0

    if-eqz p0, :cond_33

    move v0, v3

    goto :goto_33

    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_33
    :goto_33
    return v0
.end method

.method private static isValidHexChar(C)Z
    .registers 2

    const/16 v0, 0x30

    if-gt v0, p0, :cond_8

    const/16 v0, 0x39

    if-le p0, v0, :cond_18

    :cond_8
    const/16 v0, 0x61

    if-gt v0, p0, :cond_10

    const/16 v0, 0x66

    if-le p0, v0, :cond_18

    :cond_10
    const/16 v0, 0x41

    if-gt v0, p0, :cond_1a

    const/16 v0, 0x46

    if-gt p0, v0, :cond_1a

    :cond_18
    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method
