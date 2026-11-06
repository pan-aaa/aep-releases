.class public Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;
.super Landroid/widget/HorizontalScrollView;
.source "HzHorizontalScrollView.java"


# instance fields
.field cRawX:F

.field isMoveRight:Z

.field rawX:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 18
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->isMoveRight:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 18
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->isMoveRight:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 18
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->isMoveRight:Z

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 34
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 37
    :cond_0
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_2

    iget-boolean v0, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->isMoveRight:Z

    if-nez v0, :cond_1

    goto :goto_0

    .line 40
    :cond_1
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 15
    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 15
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .locals 1

    .line 15
    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public onEvent(Landroid/view/MotionEvent;)V
    .locals 3

    .line 44
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 50
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->cRawX:F

    .line 52
    iget v0, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->rawX:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    return-void

    .line 54
    :cond_1
    iget p1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->cRawX:F

    iget v0, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->rawX:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->isMoveRight:Z

    .line 55
    iget p1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->rawX:F

    iget v0, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->cRawX:F

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_5

    .line 56
    iput v0, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->rawX:F

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    .line 60
    iput p1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->rawX:F

    .line 61
    iput p1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->cRawX:F

    .line 62
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->isMoveRight:Z

    goto :goto_1

    .line 47
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->rawX:F

    :cond_5
    :goto_1
    return-void
.end method
