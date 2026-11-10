.class Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;
.super Ljava/lang/Object;
.source "ThemeConstraintLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->splitDragging(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

.field final synthetic val$dragDest:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field final synthetic val$leftMargin:I


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;I)V
    .registers 4

    .line 357
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;->val$dragDest:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;->val$leftMargin:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .line 360
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;->val$dragDest:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 361
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;->val$leftMargin:I

    rsub-int/lit8 v1, v1, 0x10

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr v1, p1

    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;->val$leftMargin:I

    int-to-float p1, p1

    add-float/2addr v1, p1

    float-to-int p1, v1

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 362
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;->val$dragDest:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->requestLayout()V

    return-void
.end method
