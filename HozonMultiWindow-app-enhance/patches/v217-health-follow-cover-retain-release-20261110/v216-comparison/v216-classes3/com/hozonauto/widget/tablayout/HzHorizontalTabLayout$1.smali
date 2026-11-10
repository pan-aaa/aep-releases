.class Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;
.super Ljava/lang/Object;
.source "HzHorizontalTabLayout.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 420
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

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
    .registers 7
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

    .line 423
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    iget-object p3, p3, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->animator:Landroid/animation/ValueAnimator;

    if-eqz p3, :cond_13

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p3

    if-eqz p3, :cond_13

    .line 424
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    iget-object p3, p3, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->cancel()V

    .line 426
    :cond_13
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object p3

    invoke-virtual {p3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result p3

    if-lt p1, p3, :cond_20

    return-void

    .line 429
    :cond_20
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$900(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p3

    if-ge p1, p3, :cond_7e

    .line 430
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/FrameLayout;

    move-result-object p3

    invoke-virtual {p3}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1100(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    .line 431
    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    float-to-int v0, v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_d7

    :cond_7e
    add-int/lit8 p3, p1, 0x1

    .line 433
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v0

    if-ge p3, v0, :cond_d7

    .line 434
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v2

    invoke-virtual {v2, p3}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p3

    iget-object p3, p3, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    .line 435
    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr p3, v2

    int-to-float p3, p3

    mul-float/2addr p3, p2

    add-float/2addr v1, p3

    float-to-int p3, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr p3, v1

    iput p3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 438
    :cond_d7
    :goto_d7
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object p3

    invoke-virtual {p3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result p3

    if-le p3, p1, :cond_120

    .line 439
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/FrameLayout;

    move-result-object p3

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v0, p1

    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v0, p1

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->setX(F)V

    .line 441
    :cond_120
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    return-void
.end method

.method public onPageSelected(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 446
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0, p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1102(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;I)I

    .line 447
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->selectedChange(I)V

    .line 449
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    if-nez p1, :cond_1b

    return-void

    .line 453
    :cond_1b
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v0

    .line 454
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v2

    if-le v1, v2, :cond_ae

    .line 456
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 457
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_9c

    .line 459
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1500(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    .line 460
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_151

    .line 462
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getPaddingRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto/16 :goto_14f

    .line 466
    :cond_9c
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getPaddingRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto/16 :goto_14f

    .line 470
    :cond_ae
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_13f

    .line 472
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1500(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v2

    if-le v1, v2, :cond_151

    .line 474
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1500(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 475
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_151

    .line 477
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getPaddingRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_14f

    .line 482
    :cond_13f
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getPaddingRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    :goto_14f
    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 487
    :cond_151
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    if-gez v1, :cond_1c1

    .line 489
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 490
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-lez v1, :cond_1af

    .line 492
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1500(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    .line 493
    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 p1, p1, -0x1

    if-nez p1, :cond_23f

    .line 495
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    goto/16 :goto_23d

    .line 499
    :cond_1af
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    goto/16 :goto_23d

    .line 503
    :cond_1c1
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-lez v1, :cond_22d

    .line 505
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1500(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    if-gez v1, :cond_23f

    .line 507
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1500(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 508
    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 p1, p1, -0x1

    if-nez p1, :cond_23f

    .line 510
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    goto :goto_23d

    .line 516
    :cond_22d
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    :goto_23d
    add-int/2addr p1, v1

    sub-int/2addr v0, p1

    .line 519
    :cond_23f
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result p1

    sub-int/2addr v0, p1

    .line 520
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/HorizontalScrollView;->smoothScrollBy(II)V

    return-void
.end method
