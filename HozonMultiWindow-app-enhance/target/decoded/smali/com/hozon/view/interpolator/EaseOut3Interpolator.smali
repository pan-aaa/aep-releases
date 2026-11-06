.class public Lcom/hozon/view/interpolator/EaseOut3Interpolator;
.super Landroid/view/animation/PathInterpolator;
.source "EaseOut3Interpolator.java"


# direct methods
.method public constructor <init>()V
    .locals 4

    const/4 v0, 0x0

    const v1, 0x3f1eb852    # 0.62f

    const v2, 0x3ecccccd    # 0.4f

    const/high16 v3, 0x3f800000    # 1.0f

    .line 11
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-void
.end method
