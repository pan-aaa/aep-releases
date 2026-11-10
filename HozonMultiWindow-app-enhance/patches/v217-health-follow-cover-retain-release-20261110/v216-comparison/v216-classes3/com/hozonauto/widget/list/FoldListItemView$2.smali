.class Lcom/hozonauto/widget/list/FoldListItemView$2;
.super Ljava/lang/Object;
.source "FoldListItemView.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/list/FoldListItemView;->startInAnimSetStyleOne(Landroid/content/Context;)V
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

    .line 199
    iput-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView$2;->this$0:Lcom/hozonauto/widget/list/FoldListItemView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 207
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView$2;->this$0:Lcom/hozonauto/widget/list/FoldListItemView;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 208
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView$2;->this$0:Lcom/hozonauto/widget/list/FoldListItemView;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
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

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 202
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView$2;->this$0:Lcom/hozonauto/widget/list/FoldListItemView;

    invoke-static {p1}, Lcom/hozonauto/widget/list/FoldListItemView;->access$100(Lcom/hozonauto/widget/list/FoldListItemView;)V

    return-void
.end method
