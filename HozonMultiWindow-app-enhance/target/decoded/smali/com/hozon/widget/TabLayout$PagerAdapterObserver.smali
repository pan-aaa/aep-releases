.class Lcom/hozon/widget/TabLayout$PagerAdapterObserver;
.super Landroid/database/DataSetObserver;
.source "TabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PagerAdapterObserver"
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

    .line 2356
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$PagerAdapterObserver;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 2361
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$PagerAdapterObserver;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout;->populateFromPagerAdapter()V

    return-void
.end method

.method public onInvalidated()V
    .locals 1

    .line 2366
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$PagerAdapterObserver;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout;->populateFromPagerAdapter()V

    return-void
.end method
