.class Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$3;
.super Ljava/lang/Object;
.source "HzVerticalTabLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->onItemClick(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 671
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$3;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 674
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 675
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$3;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$3;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1100(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$3;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$3;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1600(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr p1, v2

    add-float/2addr v1, p1

    float-to-int p1, v1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setY(F)V

    return-void
.end method
