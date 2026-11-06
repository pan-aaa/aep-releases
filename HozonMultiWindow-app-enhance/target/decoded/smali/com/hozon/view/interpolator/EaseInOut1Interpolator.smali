.class public Lcom/hozon/view/interpolator/EaseInOut1Interpolator;
.super Landroid/view/animation/PathInterpolator;
.source "EaseInOut1Interpolator.java"


# direct methods
.method public constructor <init>()V
    .locals 4

    const v0, 0x3f2147ae    # 0.63f

    const v1, 0x3e23d70a    # 0.16f

    const v2, 0x3edc28f6    # 0.43f

    const v3, 0x3f6147ae    # 0.88f

    .line 11
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-void
.end method
