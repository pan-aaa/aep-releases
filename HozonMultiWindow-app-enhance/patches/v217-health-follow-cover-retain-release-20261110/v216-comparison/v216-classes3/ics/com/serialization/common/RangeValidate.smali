.class public Lics/com/serialization/common/RangeValidate;
.super Ljava/lang/Object;
.source "RangeValidate.java"


# direct methods
.method public static validate(II)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne v1, p0, :cond_e

    const/16 p0, 0x7f

    if-gt p1, p0, :cond_d

    const/16 p0, -0x80

    if-lt p1, p0, :cond_d

    move v0, v1

    :cond_d
    return v0

    :cond_e
    const/4 v2, 0x2

    if-ne v2, p0, :cond_1b

    const/16 p0, 0x7fff

    if-gt p1, p0, :cond_1a

    const/16 p0, -0x8000

    if-lt p1, p0, :cond_1a

    move v0, v1

    :cond_1a
    return v0

    :cond_1b
    const/4 v2, 0x4

    if-ne v2, p0, :cond_28

    const p0, 0x7fffffff

    if-gt p1, p0, :cond_28

    const/high16 p0, -0x80000000

    if-lt p1, p0, :cond_28

    move v0, v1

    :cond_28
    return v0
.end method
