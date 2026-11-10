.class Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;
.super Ljava/lang/Object;
.source "HzVerticalTabLayout.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;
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

    .line 459
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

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

    .line 462
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    iget-object p3, p3, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->animator:Landroid/animation/ValueAnimator;

    if-eqz p3, :cond_13

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p3

    if-eqz p3, :cond_13

    .line 463
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    iget-object p3, p3, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->cancel()V

    .line 465
    :cond_13
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {p3}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    move-result-object p3

    invoke-virtual {p3}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result p3

    if-lt p1, p3, :cond_20

    return-void

    .line 468
    :cond_20
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {p3}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Landroid/view/View;

    move-result-object p3

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1100(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    invoke-virtual {p3, v0}, Landroid/view/View;->setY(F)V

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

    .line 473
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$702(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)I

    .line 474
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->selectedChange(I)V

    .line 476
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    if-nez p1, :cond_1b

    return-void

    .line 480
    :cond_1b
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    .line 481
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_aa

    .line 483
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 484
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_98

    .line 486
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/2addr v0, v1

    .line 487
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_145

    .line 489
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto/16 :goto_143

    .line 493
    :cond_98
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto/16 :goto_143

    .line 497
    :cond_aa
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_133

    .line 499
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_145

    .line 501
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1400(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 502
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_145

    .line 504
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_143

    .line 509
    :cond_133
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    :goto_143
    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 514
    :cond_145
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    if-gez v1, :cond_1ae

    .line 516
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 517
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-lez v1, :cond_19d

    .line 519
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    add-int/lit8 v1, v1, -0x1

    invoke-static {v2, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1500(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 520
    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 p1, p1, -0x1

    if-nez p1, :cond_222

    .line 522
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    goto/16 :goto_220

    .line 526
    :cond_19d
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    goto :goto_220

    .line 530
    :cond_1ae
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-lez v1, :cond_210

    .line 532
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    add-int/lit8 v1, v1, -0x1

    invoke-static {v2, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1500(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    if-gez v1, :cond_222

    .line 534
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1500(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 535
    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/lit8 p1, p1, -0x1

    if-nez p1, :cond_222

    .line 537
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    goto :goto_220

    .line 543
    :cond_210
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    :goto_220
    add-int/2addr p1, v1

    sub-int/2addr v0, p1

    .line 546
    :cond_222
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    sub-int/2addr v0, p1

    .line 547
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/ScrollView;->smoothScrollBy(II)V

    return-void
.end method
