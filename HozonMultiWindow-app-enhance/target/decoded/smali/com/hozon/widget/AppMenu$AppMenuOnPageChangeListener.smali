.class public Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;
.super Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
.source "AppMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/AppMenu;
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
            "Lcom/hozon/widget/AppMenu;",
            ">;"
        }
    .end annotation
.end field

.field private mPreviousScrollState:I

.field private mScrollState:I


# direct methods
.method public constructor <init>(Lcom/hozon/widget/AppMenu;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "appMenu"
        }
    .end annotation

    .line 365
    invoke-direct {p0}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;-><init>()V

    .line 366
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;->mAppMenuRef:Ljava/lang/ref/WeakReference;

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

    .line 397
    invoke-super {p0, p1}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageScrollStateChanged(I)V

    .line 398
    iget v0, p0, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;->mScrollState:I

    iput v0, p0, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;->mPreviousScrollState:I

    .line 399
    iput p1, p0, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;->mScrollState:I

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

    .line 371
    invoke-super {p0, p1, p2, p3}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageScrolled(IFI)V

    .line 372
    iget-object p1, p0, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;->mAppMenuRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozon/widget/AppMenu;

    return-void
.end method

.method public onPageSelected(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 380
    invoke-super {p0, p1}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageSelected(I)V

    .line 381
    iget-object v0, p0, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;->mAppMenuRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/widget/AppMenu;

    if-eqz v0, :cond_0

    .line 382
    invoke-virtual {v0}, Lcom/hozon/widget/AppMenu;->getSelectPosition()I

    move-result v1

    if-eq v1, p1, :cond_0

    invoke-virtual {v0}, Lcom/hozon/widget/AppMenu;->getItemSize()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 389
    invoke-virtual {v0, p1}, Lcom/hozon/widget/AppMenu;->updateSelectPosition(I)V

    :cond_0
    return-void
.end method

.method reset()V
    .locals 1

    const/4 v0, 0x0

    .line 403
    iput v0, p0, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;->mScrollState:I

    iput v0, p0, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;->mPreviousScrollState:I

    return-void
.end method
