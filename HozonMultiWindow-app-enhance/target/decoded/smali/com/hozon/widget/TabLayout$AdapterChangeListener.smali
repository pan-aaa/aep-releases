.class Lcom/hozon/widget/TabLayout$AdapterChangeListener;
.super Ljava/lang/Object;
.source "TabLayout.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnAdapterChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AdapterChangeListener"
.end annotation


# instance fields
.field private mAutoRefresh:Z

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

    .line 2389
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$AdapterChangeListener;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdapterChanged(Landroidx/viewpager/widget/ViewPager;Landroidx/viewpager/widget/PagerAdapter;Landroidx/viewpager/widget/PagerAdapter;)V
    .locals 1
    .param p1    # Landroidx/viewpager/widget/ViewPager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/viewpager/widget/PagerAdapter;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroidx/viewpager/widget/PagerAdapter;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "viewPager",
            "oldAdapter",
            "newAdapter"
        }
    .end annotation

    .line 2394
    iget-object p2, p0, Lcom/hozon/widget/TabLayout$AdapterChangeListener;->this$0:Lcom/hozon/widget/TabLayout;

    iget-object v0, p2, Lcom/hozon/widget/TabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-ne v0, p1, :cond_0

    .line 2395
    iget-boolean p1, p0, Lcom/hozon/widget/TabLayout$AdapterChangeListener;->mAutoRefresh:Z

    invoke-virtual {p2, p3, p1}, Lcom/hozon/widget/TabLayout;->setPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;Z)V

    :cond_0
    return-void
.end method

.method setAutoRefresh(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "autoRefresh"
        }
    .end annotation

    .line 2400
    iput-boolean p1, p0, Lcom/hozon/widget/TabLayout$AdapterChangeListener;->mAutoRefresh:Z

    return-void
.end method
