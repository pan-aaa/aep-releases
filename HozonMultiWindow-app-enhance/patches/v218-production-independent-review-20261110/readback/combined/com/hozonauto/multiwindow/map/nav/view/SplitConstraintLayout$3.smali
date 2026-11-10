.class Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;
.super Ljava/lang/Object;
.source "SplitConstraintLayout.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->startCardAnimUp(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;Landroid/view/View;)V
    .registers 3

    .line 193
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 6

    .line 201
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->sendDuriedData()V

    .line 203
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;->val$view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/MainActivity;

    .line 204
    iget-object v0, p1, Lcom/hozonauto/multiwindow/MainActivity;->mUnityContainer:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 205
    iget-object p1, p1, Lcom/hozonauto/multiwindow/MainActivity;->mUnityContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setScaleY(F)V

    .line 207
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;->val$view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 208
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "persist.hozon.car.activation"

    invoke-static {v0, v3, v2}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_44

    const v0, 0x7f090174

    .line 210
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 213
    :cond_44
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;->val$view:Landroid/view/View;

    invoke-static {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$100(FLandroid/view/View;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method
