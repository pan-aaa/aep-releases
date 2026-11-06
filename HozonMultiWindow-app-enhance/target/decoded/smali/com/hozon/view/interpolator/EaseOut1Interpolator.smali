.class public Lcom/hozon/view/interpolator/EaseOut1Interpolator;
.super Landroid/view/animation/PathInterpolator;
.source "EaseOut1Interpolator.java"


# direct methods
.method public constructor <init>()V
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const v2, 0x3f266666    # 0.65f

    .line 11
    invoke-direct {p0, v1, v2, v0, v0}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-void
.end method
