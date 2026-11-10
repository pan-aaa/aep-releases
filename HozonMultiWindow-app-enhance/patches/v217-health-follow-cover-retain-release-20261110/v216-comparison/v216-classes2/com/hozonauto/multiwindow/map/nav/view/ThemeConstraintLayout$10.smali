.class Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;
.super Ljava/lang/Object;
.source "ThemeConstraintLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->animteChangeSize()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

.field final synthetic val$cardSrcHeight:I

.field final synthetic val$cardTargetHeight:I

.field final synthetic val$srSrcHeight:I

.field final synthetic val$srTargetHeight:I


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;IIII)V
    .registers 6

    .line 678
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$srTargetHeight:I

    iput p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$srSrcHeight:I

    iput p4, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$cardTargetHeight:I

    iput p5, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$cardSrcHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 6

    .line 681
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$srTargetHeight:I

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$srSrcHeight:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v3

    mul-float/2addr v1, v3

    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$srSrcHeight:I

    int-to-float v3, v3

    add-float/2addr v1, v3

    float-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 682
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$cardTargetHeight:I

    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$cardSrcHeight:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    mul-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr v1, p1

    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->val$cardSrcHeight:I

    int-to-float p1, p1

    add-float/2addr v1, p1

    float-to-int p1, v1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 683
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 684
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 685
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/UnityViewHelper;->surfaceViewRequestLayout()V

    return-void
.end method
