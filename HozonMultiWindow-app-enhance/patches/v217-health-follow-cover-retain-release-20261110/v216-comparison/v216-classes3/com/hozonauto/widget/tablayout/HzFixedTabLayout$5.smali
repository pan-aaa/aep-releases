.class Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "HzFixedTabLayout.java"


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

.field final synthetic val$holder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$holder"
        }
    .end annotation

    .line 579
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;->val$holder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 582
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 583
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$1100(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$900(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;->val$holder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    iget v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)I

    move-result v2

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setX(F)V

    .line 584
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$1100(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
