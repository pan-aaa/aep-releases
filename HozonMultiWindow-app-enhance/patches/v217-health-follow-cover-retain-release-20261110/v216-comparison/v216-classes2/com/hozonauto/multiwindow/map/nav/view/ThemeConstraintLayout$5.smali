.class Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;
.super Ljava/lang/Object;
.source "ThemeConstraintLayout.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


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

.field final synthetic val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field final synthetic val$x:F


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;F)V
    .registers 5

    .line 405
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;->val$dragDest:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput p4, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;->val$x:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 413
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    .line 414
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;->val$dragDest:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rightLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    .line 415
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;->val$x:F

    iput v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->startX:F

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
