.class Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$4;
.super Ljava/lang/Object;
.source "HzFixedTabLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->onItemClick(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 572
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$4;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 575
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 576
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$4;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$1100(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setX(F)V

    return-void
.end method
