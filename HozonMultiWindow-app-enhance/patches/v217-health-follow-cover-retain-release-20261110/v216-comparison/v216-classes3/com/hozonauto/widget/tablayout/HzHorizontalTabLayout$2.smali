.class Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "HzHorizontalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->onItemClick(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

.field final synthetic val$holder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V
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

    .line 624
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->val$holder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 627
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 628
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$900(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    if-eqz p1, :cond_37

    .line 629
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$900(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1600(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 630
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$900(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->val$holder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    iget v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    .line 631
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$900(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1600(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 633
    :cond_37
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1700(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    move-result-object p1

    if-eqz p1, :cond_4e

    .line 634
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->this$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->access$1700(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;->val$holder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    iget v1, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-boolean v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isUserClick:Z

    invoke-interface {p1, v1, v0}, Lcom/hozonauto/widget/tablayout/HzPageChangeListener;->onPageSelected(IZ)V

    :cond_4e
    return-void
.end method
