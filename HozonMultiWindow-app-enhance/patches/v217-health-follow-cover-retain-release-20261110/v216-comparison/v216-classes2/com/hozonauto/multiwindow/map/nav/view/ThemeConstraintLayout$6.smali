.class Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;
.super Ljava/lang/Object;
.source "ThemeConstraintLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->splitDragEnd(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

.field final synthetic val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field final synthetic val$left:I


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;I)V
    .registers 4

    .line 442
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$left:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 6

    .line 445
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 446
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget v2, v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    iget v3, v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_RIGHT:I

    if-ne v2, v3, :cond_28

    .line 447
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    rsub-int v1, v1, 0x630

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$left:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr v1, p1

    float-to-int p1, v1

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$left:I

    add-int/2addr p1, v1

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_6b

    .line 448
    :cond_28
    iget v3, v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_LEFT:I

    if-ne v2, v3, :cond_3e

    .line 449
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$left:I

    rsub-int/lit8 v1, v1, 0x10

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr v1, p1

    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$left:I

    int-to-float p1, p1

    add-float/2addr v1, p1

    float-to-int p1, v1

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_6b

    .line 451
    :cond_3e
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    if-ne v2, v1, :cond_56

    .line 452
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$left:I

    rsub-int/lit8 v1, v1, 0x10

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr v1, p1

    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$left:I

    int-to-float p1, p1

    add-float/2addr v1, p1

    float-to-int p1, v1

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_6b

    .line 454
    :cond_56
    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    rsub-int v1, v1, 0x630

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$left:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr v1, p1

    float-to-int p1, v1

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$left:I

    add-int/2addr p1, v1

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 457
    :goto_6b
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->requestLayout()V

    return-void
.end method
