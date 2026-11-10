.class public Lcom/hozonauto/widget/animation/BezierInterpolator;
.super Ljava/lang/Object;
.source "BezierInterpolator.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# instance fields
.field private mBezierPoints:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private mControlPoints:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(FFFF)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "cx1",
            "cy1",
            "cx2",
            "cy2"
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 22
    new-instance v1, Landroid/graphics/PointF;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, p1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 24
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1, p3, p4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    new-instance p1, Landroid/graphics/PointF;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, p2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/animation/BezierInterpolator;->initBezierPoint(Ljava/util/ArrayList;)V

    return-void
.end method

.method private bezierPointX(IIF)F
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "i",
            "j",
            "t"
        }
    .end annotation

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1f

    sub-float/2addr v0, p3

    .line 79
    iget-object p1, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mControlPoints:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    mul-float/2addr v0, p1

    iget-object p1, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mControlPoints:Ljava/util/ArrayList;

    add-int/2addr p2, v1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    :goto_1c
    mul-float/2addr p3, p1

    add-float/2addr v0, p3

    return v0

    :cond_1f
    sub-float/2addr v0, p3

    sub-int/2addr p1, v1

    .line 81
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/animation/BezierInterpolator;->bezierPointX(IIF)F

    move-result v2

    mul-float/2addr v0, v2

    add-int/2addr p2, v1

    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/animation/BezierInterpolator;->bezierPointX(IIF)F

    move-result p1

    goto :goto_1c
.end method

.method private bezierPointY(IIF)F
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "i",
            "j",
            "t"
        }
    .end annotation

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1f

    sub-float/2addr v0, p3

    .line 94
    iget-object p1, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mControlPoints:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->y:F

    mul-float/2addr v0, p1

    iget-object p1, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mControlPoints:Ljava/util/ArrayList;

    add-int/2addr p2, v1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->y:F

    :goto_1c
    mul-float/2addr p3, p1

    add-float/2addr v0, p3

    return v0

    :cond_1f
    sub-float/2addr v0, p3

    sub-int/2addr p1, v1

    .line 96
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/animation/BezierInterpolator;->bezierPointY(IIF)F

    move-result v2

    mul-float/2addr v0, v2

    add-int/2addr p2, v1

    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/animation/BezierInterpolator;->bezierPointY(IIF)F

    move-result p1

    goto :goto_1c
.end method

.method private initBezierPoint(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "points"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/PointF;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 30
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_47

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_47

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_47

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_47

    .line 33
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/animation/BezierInterpolator;->buildBezierPoints(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mBezierPoints:Ljava/util/ArrayList;

    return-void

    .line 31
    :cond_47
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u63a7\u5236\u70b9\u8d77\u59cb\u5fc5\u987b\u4e3a(0,0)\uff0c \u7ec8\u70b9\u5fc5\u987b\u4e3a(1,1)"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public buildBezierPoints(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "controlPoints"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/PointF;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_36

    .line 107
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_36

    .line 110
    iput-object p1, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mControlPoints:Ljava/util/ArrayList;

    .line 111
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 113
    iget-object v0, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mControlPoints:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const v1, 0x3a83126f    # 0.001f

    const/4 v2, 0x0

    :goto_1c
    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_35

    .line 117
    new-instance v3, Landroid/graphics/PointF;

    const/4 v4, 0x0

    invoke-direct {p0, v0, v4, v2}, Lcom/hozonauto/widget/animation/BezierInterpolator;->bezierPointX(IIF)F

    move-result v5

    invoke-direct {p0, v0, v4, v2}, Lcom/hozonauto/widget/animation/BezierInterpolator;->bezierPointY(IIF)F

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-float/2addr v2, v1

    goto :goto_1c

    :cond_35
    return-object p1

    .line 108
    :cond_36
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u63a7\u5236\u70b9\u96c6\u5408\u4e0d\u80fd\u4e3a\u7a7a\uff0c\u4e14\u63a7\u5236\u70b9\u4e2a\u6570\u5fc5\u987b\u5927\u4e8e2"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getInterpolation(F)F
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "t"
        }
    .end annotation

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_6

    return v0

    :cond_6
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p1, v1

    if-ltz v2, :cond_d

    return v1

    :cond_d
    const/4 v1, 0x0

    .line 45
    iget-object v2, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mBezierPoints:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_16
    sub-int v4, v2, v1

    if-le v4, v3, :cond_30

    add-int v4, v1, v2

    .line 48
    div-int/lit8 v4, v4, 0x2

    .line 49
    iget-object v5, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mBezierPoints:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    cmpg-float v5, p1, v5

    if-gez v5, :cond_2e

    move v2, v4

    goto :goto_16

    :cond_2e
    move v1, v4

    goto :goto_16

    .line 56
    :cond_30
    iget-object v3, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mBezierPoints:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mBezierPoints:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v4

    cmpl-float v0, v3, v0

    if-nez v0, :cond_54

    .line 58
    iget-object p1, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mBezierPoints:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    return p1

    .line 61
    :cond_54
    iget-object v0, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mBezierPoints:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v0

    div-float/2addr p1, v3

    .line 64
    iget-object v0, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mBezierPoints:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    .line 65
    iget-object v1, p0, Lcom/hozonauto/widget/animation/BezierInterpolator;->mBezierPoints:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v0

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method
