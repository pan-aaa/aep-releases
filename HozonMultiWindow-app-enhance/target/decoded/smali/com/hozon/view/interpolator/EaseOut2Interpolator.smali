.class public Lcom/hozon/view/interpolator/EaseOut2Interpolator;
.super Landroid/view/animation/PathInterpolator;
.source "EaseOut2Interpolator.java"


# direct methods
.method public constructor <init>()V
    .locals 4

    const v0, 0x3e8f5c29    # 0.28f

    const v1, 0x3f0ccccd    # 0.55f

    const v2, 0x3ef0a3d7    # 0.47f

    const/high16 v3, 0x3f800000    # 1.0f

    .line 11
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-void
.end method
