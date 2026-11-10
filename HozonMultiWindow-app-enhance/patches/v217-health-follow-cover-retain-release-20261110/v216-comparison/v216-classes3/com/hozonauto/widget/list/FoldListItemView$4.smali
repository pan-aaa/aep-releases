.class Lcom/hozonauto/widget/list/FoldListItemView$4;
.super Ljava/lang/Object;
.source "FoldListItemView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/list/FoldListItemView;->startInAnimSetStyleTwo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/list/FoldListItemView;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/list/FoldListItemView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 429
    iput-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView$4;->this$0:Lcom/hozonauto/widget/list/FoldListItemView;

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
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 437
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView$4;->this$0:Lcom/hozonauto/widget/list/FoldListItemView;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 438
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView$4;->this$0:Lcom/hozonauto/widget/list/FoldListItemView;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->invalidate()V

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

    .line 432
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView$4;->this$0:Lcom/hozonauto/widget/list/FoldListItemView;

    invoke-static {p1}, Lcom/hozonauto/widget/list/FoldListItemView;->access$100(Lcom/hozonauto/widget/list/FoldListItemView;)V

    return-void
.end method
