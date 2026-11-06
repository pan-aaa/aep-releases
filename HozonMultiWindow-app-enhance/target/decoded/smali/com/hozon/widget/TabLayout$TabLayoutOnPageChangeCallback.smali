.class public Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;
.super Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
.source "TabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TabLayoutOnPageChangeCallback"
.end annotation


# instance fields
.field private mPreviousScrollState:I

.field private mScrollState:I

.field private final mTabLayoutRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozon/widget/TabLayout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/hozon/widget/TabLayout;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tabLayout"
        }
    .end annotation

    .line 2254
    invoke-direct {p0}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;-><init>()V

    .line 2255
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mTabLayoutRef:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "state"
        }
    .end annotation

    .line 2260
    iget v0, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mScrollState:I

    iput v0, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mPreviousScrollState:I

    .line 2261
    iput p1, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mScrollState:I

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "position",
            "positionOffset",
            "positionOffsetPixels"
        }
    .end annotation

    .line 2266
    iget-object p3, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mTabLayoutRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/hozon/widget/TabLayout;

    if-eqz p3, :cond_4

    .line 2270
    iget v0, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mScrollState:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mPreviousScrollState:I

    if-ne v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v3

    .line 2274
    :goto_1
    iget v4, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mScrollState:I

    if-ne v4, v2, :cond_2

    iget v2, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mPreviousScrollState:I

    if-eqz v2, :cond_3

    :cond_2
    move v1, v3

    .line 2275
    :cond_3
    invoke-virtual {p3, p1, p2, v0, v1}, Lcom/hozon/widget/TabLayout;->setScrollPosition(IFZZ)V

    :cond_4
    return-void
.end method

.method public onPageSelected(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "position"
        }
    .end annotation

    .line 2281
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mTabLayoutRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/widget/TabLayout;

    if-eqz v0, :cond_2

    .line 2282
    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout;->getSelectedTabPosition()I

    move-result v1

    if-eq v1, p1, :cond_2

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout;->getTabCount()I

    move-result v1

    if-ge p1, v1, :cond_2

    .line 2285
    iget v1, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mScrollState:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    iget v1, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mPreviousScrollState:I

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v2

    .line 2286
    :goto_1
    invoke-virtual {v0, p1}, Lcom/hozon/widget/TabLayout;->getTabAt(I)Lcom/hozon/widget/TabLayout$Tab;

    move-result-object p1

    invoke-virtual {v0, p1, v1, v2}, Lcom/hozon/widget/TabLayout;->selectTab(Lcom/hozon/widget/TabLayout$Tab;ZZ)V

    :cond_2
    return-void
.end method

.method reset()V
    .locals 1

    const/4 v0, 0x0

    .line 2291
    iput v0, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mScrollState:I

    iput v0, p0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->mPreviousScrollState:I

    return-void
.end method
