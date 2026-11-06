.class public Lics/com/serialization/common/RangeValidate;
.super Ljava/lang/Object;
.source "RangeValidate.java"


# direct methods
.method public static validate(II)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne v1, p0, :cond_1

    const/16 p0, 0x7f

    if-gt p1, p0, :cond_0

    const/16 p0, -0x80

    if-lt p1, p0, :cond_0

    move v0, v1

    :cond_0
    return v0

    :cond_1
    const/4 v2, 0x2

    if-ne v2, p0, :cond_3

    const/16 p0, 0x7fff

    if-gt p1, p0, :cond_2

    const/16 p0, -0x8000

    if-lt p1, p0, :cond_2

    move v0, v1

    :cond_2
    return v0

    :cond_3
    const/4 v2, 0x4

    if-ne v2, p0, :cond_4

    const p0, 0x7fffffff

    if-gt p1, p0, :cond_4

    const/high16 p0, -0x80000000

    if-lt p1, p0, :cond_4

    move v0, v1

    :cond_4
    return v0
.end method
