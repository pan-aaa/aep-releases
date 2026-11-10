.class Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;
.super Ljava/lang/Object;
.source "HzFixedTabLayout.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;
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

    .line 485
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    return-void
.end method

.method public onPageScrolled(IFI)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "positionOffset",
            "positionOffsetPixels"
        }
    .end annotation

    .line 488
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    iget-object p3, p3, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    if-eqz p3, :cond_13

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p3

    if-eqz p3, :cond_13

    .line 489
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    iget-object p3, p3, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->cancel()V

    .line 491
    :cond_13
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {p3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$1100(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Landroid/view/View;

    move-result-object p3

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$900(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)I

    move-result v1

    mul-int/2addr p1, v1

    add-int/2addr v0, p1

    int-to-float p1, v0

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    add-float/2addr p1, v0

    float-to-int p1, p1

    int-to-float p1, p1

    invoke-virtual {p3, p1}, Landroid/view/View;->setX(F)V

    return-void
.end method

.method public onPageSelected(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 496
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$602(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;I)I

    .line 497
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->selectedChange(I)V

    return-void
.end method
