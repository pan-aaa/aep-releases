.class public Lcom/hozon/view/interpolator/EaseOutElasticInterpolator;
.super Landroid/view/animation/BaseInterpolator;
.source "EaseOutElasticInterpolator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/view/animation/BaseInterpolator;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "t"
        }
    .end annotation

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    const/high16 v0, -0x3ee00000    # -10.0f

    mul-float/2addr v0, p1

    float-to-double v5, v0

    .line 16
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr p1, v0

    float-to-double v5, p1

    const-wide/high16 v7, 0x3fe8000000000000L    # 0.75

    sub-double/2addr v5, v7

    const-wide v7, 0x4000c152382d7365L    # 2.0943951023931953

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    :goto_0
    double-to-float v0, v1

    :goto_1
    return v0
.end method
