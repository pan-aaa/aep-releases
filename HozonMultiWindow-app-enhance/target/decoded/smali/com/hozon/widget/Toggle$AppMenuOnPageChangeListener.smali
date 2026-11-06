.class public Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;
.super Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
.source "Toggle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/Toggle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppMenuOnPageChangeListener"
.end annotation


# instance fields
.field private final mAppMenuRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozon/widget/Toggle;",
            ">;"
        }
    .end annotation
.end field

.field private mPreviousScrollState:I

.field private mScrollState:I


# direct methods
.method public constructor <init>(Lcom/hozon/widget/Toggle;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "toggle"
        }
    .end annotation

    .line 976
    invoke-direct {p0}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;-><init>()V

    .line 977
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;->mAppMenuRef:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    .line 1001
    invoke-super {p0, p1}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageScrollStateChanged(I)V

    .line 1002
    iget v0, p0, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;->mScrollState:I

    iput v0, p0, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;->mPreviousScrollState:I

    .line 1003
    iput p1, p0, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;->mScrollState:I

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0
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

    .line 982
    invoke-super {p0, p1, p2, p3}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageScrolled(IFI)V

    return-void
.end method

.method public onPageSelected(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 987
    invoke-super {p0, p1}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageSelected(I)V

    .line 988
    iget-object v0, p0, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;->mAppMenuRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/widget/Toggle;

    if-eqz v0, :cond_1

    .line 989
    invoke-virtual {v0}, Lcom/hozon/widget/Toggle;->getSelectedPosition()I

    move-result v1

    if-eq v1, p1, :cond_1

    invoke-virtual {v0}, Lcom/hozon/widget/Toggle;->getItemCount()I

    move-result v1

    if-ge p1, v1, :cond_1

    .line 990
    iget-object v1, v0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 991
    sget v2, Lcom/hozon/R$id;->tag_toggle_same_position:I

    invoke-virtual {v0}, Lcom/hozon/widget/Toggle;->getSelectedPosition()I

    move-result v3

    if-ne v3, p1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 992
    invoke-static {v0, p1}, Lcom/hozon/widget/Toggle;->access$500(Lcom/hozon/widget/Toggle;I)V

    .line 993
    invoke-static {v0}, Lcom/hozon/widget/Toggle;->access$600(Lcom/hozon/widget/Toggle;)Lcom/hozon/widget/Toggle$onItemSelectorListener;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 994
    invoke-static {v0}, Lcom/hozon/widget/Toggle;->access$600(Lcom/hozon/widget/Toggle;)Lcom/hozon/widget/Toggle$onItemSelectorListener;

    move-result-object v2

    invoke-interface {v2, v0, v1, p1}, Lcom/hozon/widget/Toggle$onItemSelectorListener;->onItemSelected(Landroid/view/View;Landroid/view/View;I)V

    :cond_1
    return-void
.end method

.method reset()V
    .locals 1

    const/4 v0, 0x0

    .line 1007
    iput v0, p0, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;->mScrollState:I

    iput v0, p0, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;->mPreviousScrollState:I

    return-void
.end method
