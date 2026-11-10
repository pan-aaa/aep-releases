.class public Lics/com/runtime/utils/MathUtil;
.super Ljava/lang/Object;
.source "MathUtil.java"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static findNextPositivePowerOfTwo(I)I
    .registers 2

    const/4 v0, 0x1

    sub-int/2addr p0, v0

    .line 45
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p0

    rsub-int/lit8 p0, p0, 0x20

    shl-int p0, v0, p0

    return p0
.end method
