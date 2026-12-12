.class public final Lcom/hozonauto/multiwindow/fresh/SrButtonRow;
.super Landroid/view/ViewGroup;
.source "SrButtonRow.java"


# instance fields
.field private capacity:Z

.field private diameter:I

.field private drawnState:[I

.field private gap:I

.field private generation:J

.field private itemCount:I

.field private mask:I

.field private measuredState:[I

.field private naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

.field private occupied:I

.field private final origin:Landroid/graphics/Point;

.field private required:I

.field private final visible:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 21
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->visible:Landroid/graphics/Rect;

    .line 22
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->origin:Landroid/graphics/Point;

    .line 26
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->setClickable(Z)V

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->setFocusable(Z)V

    .line 28
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->setClipChildren(Z)V

    .line 29
    return-void
.end method


# virtual methods
.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 156
    instance-of p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    return p1
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 22

    .line 102
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->capacity:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->isShown()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getWindowVisibility()I

    move-result v1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 103
    :goto_0
    if-eqz v1, :cond_1

    iget-object v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->visible:Landroid/graphics/Rect;

    iget-object v5, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->origin:Landroid/graphics/Point;

    invoke-virtual {v0, v4, v5}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getGlobalVisibleRect(Landroid/graphics/Rect;Landroid/graphics/Point;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->visible:Landroid/graphics/Rect;

    iget-object v5, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->origin:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    iget-object v6, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    .line 104
    invoke-virtual {v6}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getLeft()I

    move-result v6

    add-int/2addr v5, v6

    iget-object v6, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->origin:Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->y:I

    iget-object v7, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    invoke-virtual {v7}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getTop()I

    move-result v7

    add-int/2addr v6, v7

    iget-object v7, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->origin:Landroid/graphics/Point;

    iget v7, v7, Landroid/graphics/Point;->x:I

    iget-object v8, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    .line 105
    invoke-virtual {v8}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getRight()I

    move-result v8

    add-int/2addr v7, v8

    iget-object v8, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->origin:Landroid/graphics/Point;

    iget v8, v8, Landroid/graphics/Point;->y:I

    iget-object v9, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    invoke-virtual {v9}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getBottom()I

    move-result v9

    add-int/2addr v8, v9

    .line 104
    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/graphics/Rect;->contains(IIII)Z

    move-result v4

    if-eqz v4, :cond_1

    move v11, v2

    goto :goto_1

    :cond_1
    move v11, v3

    .line 106
    :goto_1
    invoke-super/range {p0 .. p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 107
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getHeight()I

    move-result v6

    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-nez v2, :cond_2

    move v7, v3

    goto :goto_2

    :cond_2
    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    invoke-virtual {v2}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getLeft()I

    move-result v2

    move v7, v2

    .line 108
    :goto_2
    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    invoke-virtual {v2}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getTop()I

    move-result v3

    :goto_3
    move v8, v3

    iget v9, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    iget v10, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->mask:I

    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->visible:Landroid/graphics/Rect;

    iget v12, v2, Landroid/graphics/Rect;->left:I

    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->visible:Landroid/graphics/Rect;

    iget v13, v2, Landroid/graphics/Rect;->top:I

    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->visible:Landroid/graphics/Rect;

    iget v14, v2, Landroid/graphics/Rect;->right:I

    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->visible:Landroid/graphics/Rect;

    iget v15, v2, Landroid/graphics/Rect;->bottom:I

    filled-new-array/range {v5 .. v15}, [I

    move-result-object v2

    .line 110
    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->drawnState:[I

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v3

    if-nez v3, :cond_8

    .line 111
    iput-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->drawnState:[I

    .line 112
    sget-object v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->layout_draw:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v11, :cond_4

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_4

    :cond_4
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_4
    move-object/from16 v17, v3

    .line 113
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->capacity:Z

    if-nez v3, :cond_5

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->layout_capacity:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_5
    move-object/from16 v18, v1

    goto :goto_6

    :cond_5
    if-nez v1, :cond_6

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->not_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_5

    :cond_6
    if-eqz v11, :cond_7

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_5

    :cond_7
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->clipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_5

    :goto_6
    iget-wide v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->generation:J

    .line 112
    move-object/from16 v21, v2

    move-wide/from16 v19, v3

    invoke-static/range {v16 .. v21}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->srGeometry(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;J[I)V

    .line 116
    :cond_8
    return-void
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 148
    new-instance v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 144
    new-instance v0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 152
    new-instance v0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 119
    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    .line 120
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->initialize(Landroid/content/Context;)V

    .line 121
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->requestLayout()V

    .line 122
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 138
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 139
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->measuredState:[I

    .line 140
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->requestLayout()V

    .line 141
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 7

    .line 125
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->layout_visibility:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_parent:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-wide v3, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->generation:J

    iget v5, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->mask:I

    const/4 v6, 0x0

    filled-new-array {v5, v6}, [I

    move-result-object v5

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->srGeometry(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;J[I)V

    .line 127
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->measuredState:[I

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->drawnState:[I

    .line 128
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    invoke-virtual {v0, v6}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setPressed(Z)V

    .line 129
    :cond_0
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    .line 130
    return-void
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 32
    invoke-super {p0}, Landroid/view/ViewGroup;->onFinishInflate()V

    .line 33
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 34
    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 35
    instance-of v2, v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    .line 33
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 37
    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 2

    .line 81
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    iget-boolean p3, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->capacity:Z

    if-eqz p3, :cond_0

    move p3, p2

    goto :goto_0

    :cond_0
    const/4 p3, 0x4

    :goto_0
    invoke-virtual {p1, p3}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setVisibility(I)V

    .line 82
    :cond_1
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->capacity:Z

    if-eqz p1, :cond_2

    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->required:I

    goto :goto_1

    :cond_2
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->occupied:I

    .line 83
    :goto_1
    iget p3, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->itemCount:I

    .line 84
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingLeft()I

    move-result p4

    .line 85
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getWidth()I

    move-result p5

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p5, v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingRight()I

    move-result v0

    sub-int/2addr p5, v0

    sub-int/2addr p5, p1

    div-int/lit8 p5, p5, 0x2

    .line 84
    invoke-static {p2, p5}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/2addr p4, p1

    .line 86
    nop

    :goto_2
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getChildCount()I

    move-result p1

    if-ge p2, p1, :cond_6

    .line 87
    invoke-virtual {p0, p2}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 88
    iget-object p5, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-eq p1, p5, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p5

    const/16 v0, 0x8

    if-ne p5, v0, :cond_3

    goto :goto_3

    .line 89
    :cond_3
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getHeight()I

    move-result p5

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    sub-int/2addr p5, v0

    div-int/lit8 p5, p5, 0x2

    .line 90
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int/2addr v0, p4

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int/2addr v1, p5

    invoke-virtual {p1, p4, p5, v0, v1}, Landroid/view/View;->layout(IIII)V

    .line 91
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    add-int/2addr p4, p1

    .line 92
    add-int/lit8 p3, p3, -0x1

    .line 93
    if-gtz p3, :cond_4

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->capacity:Z

    if-eqz p1, :cond_5

    :cond_4
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->gap:I

    add-int/2addr p4, p1

    .line 86
    :cond_5
    :goto_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 95
    :cond_6
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-eqz p1, :cond_7

    .line 96
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getHeight()I

    move-result p1

    iget p2, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    sub-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    .line 97
    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    iget p3, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    add-int/2addr p3, p4

    iget p5, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    add-int/2addr p5, p1

    invoke-virtual {p2, p4, p1, p3, p5}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->layout(IIII)V

    .line 99
    :cond_7
    return-void
.end method

.method protected onMeasure(II)V
    .locals 22

    .line 40
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    iput v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->mask:I

    iput v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    iput v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->gap:I

    iput v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->occupied:I

    .line 41
    nop

    .line 42
    move v4, v3

    move v5, v4

    move v13, v5

    :goto_0
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getChildCount()I

    move-result v6

    const/4 v7, 0x1

    if-ge v4, v6, :cond_2

    .line 43
    invoke-virtual {v0, v4}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 44
    iget-object v8, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-eq v6, v8, :cond_1

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v8

    const/16 v9, 0x8

    if-ne v8, v9, :cond_0

    goto :goto_1

    .line 45
    :cond_0
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 46
    invoke-virtual {v0, v6, v1, v2}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->measureChild(Landroid/view/View;II)V

    .line 47
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    .line 48
    iget v10, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->occupied:I

    add-int/2addr v10, v9

    iput v10, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->occupied:I

    .line 49
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 50
    iget v10, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    invoke-static {v9, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v10, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    .line 51
    iget v6, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->gap:I

    iget v9, v8, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v8, v8, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->gap:I

    .line 52
    iget v6, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->mask:I

    shl-int/2addr v7, v4

    or-int/2addr v6, v7

    iput v6, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->mask:I

    .line 53
    add-int/lit8 v13, v13, 0x1

    .line 42
    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 55
    :cond_2
    iget v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->occupied:I

    add-int/lit8 v6, v13, -0x1

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v8, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->gap:I

    mul-int/2addr v6, v8

    add-int/2addr v4, v6

    iput v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->occupied:I

    .line 56
    iput v13, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->itemCount:I

    .line 57
    iget v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->occupied:I

    if-nez v13, :cond_3

    move v6, v3

    goto :goto_2

    :cond_3
    iget v6, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->gap:I

    :goto_2
    add-int/2addr v4, v6

    iget v6, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    add-int/2addr v4, v6

    iput v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->required:I

    .line 58
    iget v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->required:I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingLeft()I

    move-result v6

    add-int/2addr v4, v6

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingRight()I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v4, v1}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->resolveSize(II)I

    move-result v1

    .line 59
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingTop()I

    move-result v4

    add-int/2addr v5, v4

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingBottom()I

    move-result v4

    add-int/2addr v5, v4

    invoke-static {v5, v2}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->resolveSize(II)I

    move-result v6

    .line 60
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingLeft()I

    move-result v2

    sub-int v2, v1, v2

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingRight()I

    move-result v4

    sub-int/2addr v2, v4

    .line 61
    iget-object v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-eqz v4, :cond_4

    if-lez v13, :cond_4

    iget v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    if-lez v4, :cond_4

    iget v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->required:I

    if-gt v4, v2, :cond_4

    iget v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    .line 62
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingTop()I

    move-result v5

    sub-int v5, v6, v5

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getPaddingBottom()I

    move-result v8

    sub-int/2addr v5, v8

    if-gt v4, v5, :cond_4

    move v3, v7

    goto :goto_3

    :cond_4
    nop

    :goto_3
    iput-boolean v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->capacity:Z

    .line 63
    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    if-eqz v3, :cond_5

    .line 64
    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->naming:Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;

    iget v4, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    iget v7, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    .line 65
    invoke-static {v7, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 64
    invoke-virtual {v3, v4, v5}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->measure(II)V

    .line 67
    :cond_5
    invoke-virtual {v0, v1, v6}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->setMeasuredDimension(II)V

    .line 68
    iget v8, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->required:I

    iget v9, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->occupied:I

    iget v10, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->diameter:I

    iget v11, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->gap:I

    iget v12, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->mask:I

    .line 69
    iget-boolean v14, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->capacity:Z

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v15, v3, Landroid/content/res/Configuration;->orientation:I

    .line 70
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->densityDpi:I

    move v5, v1

    move v7, v2

    move/from16 v16, v3

    filled-new-array/range {v5 .. v16}, [I

    move-result-object v1

    .line 71
    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->measuredState:[I

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v2

    if-nez v2, :cond_8

    .line 72
    iput-object v1, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->measuredState:[I

    .line 73
    iget-wide v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->generation:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->generation:J

    .line 74
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->drawnState:[I

    .line 75
    sget-object v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->layout_measure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->capacity:Z

    if-eqz v2, :cond_6

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_4

    :cond_6
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_4
    move-object/from16 v17, v2

    .line 76
    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->capacity:Z

    if-eqz v2, :cond_7

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_5

    :cond_7
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->layout_capacity:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_5
    move-object/from16 v18, v2

    iget-wide v2, v0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->generation:J

    .line 75
    move-object/from16 v21, v1

    move-wide/from16 v19, v2

    invoke-static/range {v16 .. v21}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->srGeometry(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;J[I)V

    .line 78
    :cond_8
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 133
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onVisibilityChanged(Landroid/view/View;I)V

    .line 134
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrButtonRow;->drawnState:[I

    .line 135
    return-void
.end method
