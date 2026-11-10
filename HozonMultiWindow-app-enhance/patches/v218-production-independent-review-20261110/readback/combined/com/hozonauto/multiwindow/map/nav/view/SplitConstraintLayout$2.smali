.class final Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$2;
.super Ljava/lang/Object;
.source "SplitConstraintLayout.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->startCardAnimDown(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 152
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$2;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    .line 162
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$2;->val$view:Landroid/view/View;

    const v0, 0x3f7851ec    # 0.97f

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 163
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$2;->val$view:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 165
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$2;->val$view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/MainActivity;

    .line 166
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v0, v1, :cond_2f

    iget-object v0, p1, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    .line 167
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2f

    .line 168
    iget-object v0, p1, Lcom/hozonauto/multiwindow/MainActivity;->mUnityContainer:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 169
    iget-object p1, p1, Lcom/hozonauto/multiwindow/MainActivity;->mUnityContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setScaleY(F)V

    :cond_2f
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    .line 155
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$2;->val$view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    const v0, 0x7f090174

    .line 156
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 157
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$2;->val$view:Landroid/view/View;

    const/4 v0, 0x0

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$100(FLandroid/view/View;)V

    return-void
.end method
