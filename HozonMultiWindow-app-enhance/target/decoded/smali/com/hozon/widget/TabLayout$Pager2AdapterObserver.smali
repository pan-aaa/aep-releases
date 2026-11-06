.class Lcom/hozon/widget/TabLayout$Pager2AdapterObserver;
.super Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
.source "TabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Pager2AdapterObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/TabLayout;


# direct methods
.method constructor <init>(Lcom/hozon/widget/TabLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 2371
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$Pager2AdapterObserver;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 2376
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$Pager2AdapterObserver;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout;->populateFromPagerAdapter()V

    return-void
.end method

.method public onItemRangeRemoved(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "positionStart",
            "itemCount"
        }
    .end annotation

    .line 2381
    iget-object p1, p0, Lcom/hozon/widget/TabLayout$Pager2AdapterObserver;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-virtual {p1}, Lcom/hozon/widget/TabLayout;->populateFromPagerAdapter()V

    return-void
.end method
