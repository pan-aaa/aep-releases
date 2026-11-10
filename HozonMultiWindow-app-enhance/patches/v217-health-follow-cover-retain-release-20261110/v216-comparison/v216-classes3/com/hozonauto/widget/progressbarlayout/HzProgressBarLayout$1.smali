.class Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout$1;
.super Ljava/lang/Object;
.source "HzProgressBarLayout.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->showEndTextView(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout$1;->this$0:Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 264
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout$1;->this$0:Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->access$000(Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;)Landroid/widget/RelativeLayout;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    return-void
.end method
