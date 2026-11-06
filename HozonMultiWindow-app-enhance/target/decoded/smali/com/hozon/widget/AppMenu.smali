.class public Lcom/hozon/widget/AppMenu;
.super Landroid/widget/FrameLayout;
.source "AppMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;,
        Lcom/hozon/widget/AppMenu$PagerAdapterObserver;,
        Lcom/hozon/widget/AppMenu$OnTabSelectListener;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final TAG:Ljava/lang/String; = "AppMenu--"

.field private static viewPagerSmoothScroll:Z


# instance fields
.field private itemDuration:I

.field private mAppScrollView:Landroid/widget/ScrollView;

.field private mBack:Landroid/widget/ImageView;

.field private mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozon/appwidget/AppMenuItem;",
            ">;"
        }
    .end annotation
.end field

.field private mLastSelectPosition:I

.field private mMenu:Landroid/view/View;

.field private mOnTabSelectListener:Lcom/hozon/widget/AppMenu$OnTabSelectListener;

.field private mPageChangeListener:Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;

.field private mPagerAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field private mPagerAdapterObserver:Landroid/database/DataSetObserver;

.field private mSelectPosition:I

.field private mViewPager:Landroidx/viewpager2/widget/ViewPager2;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lcom/hozon/widget/AppMenu;

    const/4 v0, 0x1

    .line 34
    sput-boolean v0, Lcom/hozon/widget/AppMenu;->viewPagerSmoothScroll:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/AppMenu;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs"
        }
    .end annotation

    const/4 v0, 0x0

    .line 53
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/AppMenu;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr"
        }
    .end annotation

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/AppMenu;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr",
            "defStyleRes"
        }
    .end annotation

    .line 61
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p2, 0x0

    .line 35
    iput p2, p0, Lcom/hozon/widget/AppMenu;->mSelectPosition:I

    .line 36
    iput p2, p0, Lcom/hozon/widget/AppMenu;->mLastSelectPosition:I

    .line 40
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    const/4 p2, -0x1

    .line 46
    iput p2, p0, Lcom/hozon/widget/AppMenu;->itemDuration:I

    .line 62
    invoke-direct {p0, p1}, Lcom/hozon/widget/AppMenu;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private getItemId(I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 203
    :pswitch_0
    sget p1, Lcom/hozon/R$id;->appmenu_item12:I

    return p1

    .line 201
    :pswitch_1
    sget p1, Lcom/hozon/R$id;->appmenu_item11:I

    return p1

    .line 199
    :pswitch_2
    sget p1, Lcom/hozon/R$id;->appmenu_item10:I

    return p1

    .line 197
    :pswitch_3
    sget p1, Lcom/hozon/R$id;->appmenu_item9:I

    return p1

    .line 195
    :pswitch_4
    sget p1, Lcom/hozon/R$id;->appmenu_item8:I

    return p1

    .line 193
    :pswitch_5
    sget p1, Lcom/hozon/R$id;->appmenu_item7:I

    return p1

    .line 191
    :pswitch_6
    sget p1, Lcom/hozon/R$id;->appmenu_item6:I

    return p1

    .line 189
    :pswitch_7
    sget p1, Lcom/hozon/R$id;->appmenu_item5:I

    return p1

    .line 187
    :pswitch_8
    sget p1, Lcom/hozon/R$id;->appmenu_item4:I

    return p1

    .line 185
    :pswitch_9
    sget p1, Lcom/hozon/R$id;->appmenu_item3:I

    return p1

    .line 183
    :pswitch_a
    sget p1, Lcom/hozon/R$id;->appmenu_item2:I

    return p1

    .line 181
    :pswitch_b
    sget p1, Lcom/hozon/R$id;->appmenu_item1:I

    return p1

    .line 179
    :pswitch_c
    sget p1, Lcom/hozon/R$id;->appmenu_item0:I

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private initView(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 66
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/hozon/R$layout;->view_app_menu:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 67
    sget p1, Lcom/hozon/R$id;->ll_menu:I

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/AppMenu;->mMenu:Landroid/view/View;

    .line 68
    sget p1, Lcom/hozon/R$id;->tv_back:I

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozon/widget/AppMenu;->mBack:Landroid/widget/ImageView;

    .line 69
    sget p1, Lcom/hozon/R$id;->app_scroll_view:I

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/hozon/widget/AppMenu;->mAppScrollView:Landroid/widget/ScrollView;

    return-void
.end method

.method private setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;ZZ)V
    .locals 1
    .param p1    # Landroidx/viewpager2/widget/ViewPager2;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0,
            0x0
        }
        names = {
            "viewPager",
            "autoRefresh",
            "implicitSetup"
        }
    .end annotation

    .line 283
    iget-object p3, p0, Lcom/hozon/widget/AppMenu;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz p3, :cond_0

    .line 285
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mPageChangeListener:Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;

    if-eqz v0, :cond_0

    .line 286
    invoke-virtual {p3, v0}, Landroidx/viewpager2/widget/ViewPager2;->unregisterOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V

    :cond_0
    if-eqz p1, :cond_3

    .line 291
    iput-object p1, p0, Lcom/hozon/widget/AppMenu;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    .line 294
    iget-object p3, p0, Lcom/hozon/widget/AppMenu;->mPageChangeListener:Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;

    if-nez p3, :cond_1

    .line 295
    new-instance p3, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;

    invoke-direct {p3, p0}, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;-><init>(Lcom/hozon/widget/AppMenu;)V

    iput-object p3, p0, Lcom/hozon/widget/AppMenu;->mPageChangeListener:Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;

    .line 297
    :cond_1
    iget-object p3, p0, Lcom/hozon/widget/AppMenu;->mPageChangeListener:Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;

    invoke-virtual {p3}, Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;->reset()V

    .line 298
    iget-object p3, p0, Lcom/hozon/widget/AppMenu;->mPageChangeListener:Lcom/hozon/widget/AppMenu$AppMenuOnPageChangeListener;

    invoke-virtual {p1, p3}, Landroidx/viewpager2/widget/ViewPager2;->registerOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V

    .line 300
    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p3

    if-eqz p3, :cond_2

    .line 304
    invoke-virtual {p0, p3, p2}, Lcom/hozon/widget/AppMenu;->setPagerAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V

    .line 310
    :cond_2
    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/AppMenu;->updateSelectPosition(I)V

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 314
    iput-object p1, p0, Lcom/hozon/widget/AppMenu;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    const/4 p2, 0x0

    .line 315
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/AppMenu;->setPagerAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V

    :goto_0
    return-void
.end method

.method private updateItemView()V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 223
    :goto_0
    iget-object v2, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 224
    iget-object v2, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozon/appwidget/AppMenuItem;

    .line 225
    invoke-direct {p0, v1}, Lcom/hozon/widget/AppMenu;->getItemId(I)I

    move-result v3

    .line 226
    invoke-virtual {p0, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 227
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/hozon/R$color;->color_secondary_menu_item:I

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 228
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 229
    sget v4, Lcom/hozon/R$drawable;->bg_view_app_menu_item:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 230
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 231
    invoke-virtual {v2}, Lcom/hozon/appwidget/AppMenuItem;->isEnable()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 232
    invoke-virtual {v2}, Lcom/hozon/appwidget/AppMenuItem;->getIcon()I

    move-result v4

    if-eqz v4, :cond_0

    .line 233
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2}, Lcom/hozon/appwidget/AppMenuItem;->getIcon()I

    move-result v2

    invoke-static {v4, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 235
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/hozon/R$color;->color_secondary_menu_item:I

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 236
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 237
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->dp_10:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    .line 238
    invoke-virtual {v2, v0, v0, v4, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v4, 0x0

    .line 239
    invoke-virtual {v3, v2, v4, v4, v4}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 241
    :cond_0
    iget v2, p0, Lcom/hozon/widget/AppMenu;->mSelectPosition:I

    if-ne v2, v1, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSelected(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public getItemSize()I
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getSelectPosition()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/hozon/widget/AppMenu;->mSelectPosition:I

    return v0
.end method

.method public isViewPagerSmoothScroll()Z
    .locals 1

    .line 411
    sget-boolean v0, Lcom/hozon/widget/AppMenu;->viewPagerSmoothScroll:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 162
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 163
    invoke-virtual {p0, v0}, Lcom/hozon/widget/AppMenu;->updateSelectPosition(I)V

    .line 164
    iget-object v1, p0, Lcom/hozon/widget/AppMenu;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v1, :cond_1

    .line 165
    sget-boolean v2, Lcom/hozon/widget/AppMenu;->viewPagerSmoothScroll:Z

    if-eqz v2, :cond_0

    .line 166
    invoke-virtual {v1, v0}, Landroidx/viewpager2/widget/ViewPager2;->setCurrentItem(I)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 168
    invoke-virtual {v1, v0, v2}, Landroidx/viewpager2/widget/ViewPager2;->setCurrentItem(IZ)V

    .line 171
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mOnTabSelectListener:Lcom/hozon/widget/AppMenu$OnTabSelectListener;

    if-eqz v0, :cond_2

    .line 172
    iget v1, p0, Lcom/hozon/widget/AppMenu;->mSelectPosition:I

    invoke-interface {v0, p1, v1}, Lcom/hozon/widget/AppMenu$OnTabSelectListener;->onItemClick(Landroid/view/View;I)V

    :cond_2
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 210
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 211
    iget-object p1, p0, Lcom/hozon/widget/AppMenu;->mMenu:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 212
    iget-object p1, p0, Lcom/hozon/widget/AppMenu;->mMenu:Landroid/view/View;

    sget v0, Lcom/hozon/R$drawable;->bg_app_menu:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 213
    iget-object p1, p0, Lcom/hozon/widget/AppMenu;->mBack:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 214
    iget-object p1, p0, Lcom/hozon/widget/AppMenu;->mBack:Landroid/widget/ImageView;

    sget v0, Lcom/hozon/R$drawable;->ic_common_close:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 216
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/AppMenu;->updateItemView()V

    return-void
.end method

.method populateFromPagerAdapter()V
    .locals 2

    .line 343
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mPagerAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    if-eqz v0, :cond_0

    .line 344
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    .line 345
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 349
    invoke-virtual {p0, v1}, Lcom/hozon/widget/AppMenu;->setData(Ljava/util/List;)V

    .line 351
    iget-object v1, p0, Lcom/hozon/widget/AppMenu;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v1, :cond_0

    if-lez v0, :cond_0

    .line 352
    invoke-virtual {v1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v0

    .line 353
    invoke-virtual {p0}, Lcom/hozon/widget/AppMenu;->getSelectPosition()I

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/hozon/widget/AppMenu;->getItemSize()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 354
    invoke-direct {p0, v0}, Lcom/hozon/widget/AppMenu;->getItemId(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    :cond_0
    return-void
.end method

.method public scrollToTop()V
    .locals 2

    .line 267
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mAppScrollView:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method public setBackViewVisible(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    .line 260
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mBack:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public setData(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozon/appwidget/AppMenuItem;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 100
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 103
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppMenu--"

    invoke-static {v1, v0}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v2

    .line 105
    :goto_0
    iget-object v3, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_1

    .line 106
    invoke-direct {p0, v0}, Lcom/hozon/widget/AppMenu;->getItemId(I)I

    move-result v3

    .line 107
    invoke-virtual {p0, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const/16 v4, 0x8

    .line 108
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v4, ""

    .line 109
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 111
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 114
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 115
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move p1, v2

    .line 119
    :goto_1
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_5

    .line 120
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/appwidget/AppMenuItem;

    .line 121
    invoke-direct {p0, p1}, Lcom/hozon/widget/AppMenu;->getItemId(I)I

    move-result v3

    .line 122
    invoke-virtual {p0, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 123
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 124
    invoke-virtual {v0}, Lcom/hozon/appwidget/AppMenuItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    invoke-virtual {v0}, Lcom/hozon/appwidget/AppMenuItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 126
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 127
    iget v4, p0, Lcom/hozon/widget/AppMenu;->itemDuration:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    .line 128
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 129
    iget v5, p0, Lcom/hozon/widget/AppMenu;->itemDuration:I

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 130
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    :cond_2
    invoke-virtual {v0}, Lcom/hozon/appwidget/AppMenuItem;->isEnable()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 133
    invoke-virtual {v0}, Lcom/hozon/appwidget/AppMenuItem;->getIcon()I

    move-result v4

    if-eqz v4, :cond_3

    .line 134
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v0}, Lcom/hozon/appwidget/AppMenuItem;->getIcon()I

    move-result v0

    invoke-static {v4, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 136
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/hozon/R$color;->color_secondary_menu_item:I

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 137
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 138
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->dp_10:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    .line 139
    invoke-virtual {v0, v2, v2, v4, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 140
    invoke-virtual {v3, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 142
    :cond_3
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iget v0, p0, Lcom/hozon/widget/AppMenu;->mSelectPosition:I

    if-ne v0, p1, :cond_4

    const/4 v0, 0x1

    goto :goto_2

    :cond_4
    move v0, v2

    :goto_2
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setSelected(Z)V

    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_1

    :cond_5
    :goto_3
    return-void
.end method

.method public setInitSelectPosition(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 73
    iput p1, p0, Lcom/hozon/widget/AppMenu;->mSelectPosition:I

    return-void
.end method

.method public setItemDistance(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "distance"
        }
    .end annotation

    .line 151
    iput p1, p0, Lcom/hozon/widget/AppMenu;->itemDuration:I

    .line 152
    iget-object p1, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 153
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 154
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mData:Ljava/util/List;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 155
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AppMenu;->setData(Ljava/util/List;)V

    .line 157
    :cond_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->invalidate()V

    return-void
.end method

.method public setOnBackClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickListener"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Lcom/hozon/widget/AppMenu;->mBack:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnTabSelectListener(Lcom/hozon/widget/AppMenu$OnTabSelectListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 271
    iput-object p1, p0, Lcom/hozon/widget/AppMenu;->mOnTabSelectListener:Lcom/hozon/widget/AppMenu$OnTabSelectListener;

    return-void
.end method

.method setPagerAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
    .locals 0
    .param p1    # Landroidx/recyclerview/widget/RecyclerView$Adapter;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "adapter",
            "addObserver"
        }
    .end annotation

    .line 323
    iput-object p1, p0, Lcom/hozon/widget/AppMenu;->mPagerAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    .line 324
    invoke-virtual {p0}, Lcom/hozon/widget/AppMenu;->populateFromPagerAdapter()V

    return-void
.end method

.method public setViewPagerSmoothScroll(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "viewPagerSmoothScroll"
        }
    .end annotation

    .line 418
    sput-boolean p1, Lcom/hozon/widget/AppMenu;->viewPagerSmoothScroll:Z

    return-void
.end method

.method public setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;)V
    .locals 1
    .param p1    # Landroidx/viewpager2/widget/ViewPager2;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "viewPager"
        }
    .end annotation

    const/4 v0, 0x1

    .line 275
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/AppMenu;->setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;Z)V

    return-void
.end method

.method public setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;Z)V
    .locals 1
    .param p1    # Landroidx/viewpager2/widget/ViewPager2;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "viewPager",
            "autoRefresh"
        }
    .end annotation

    const/4 v0, 0x0

    .line 279
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/AppMenu;->setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;ZZ)V

    return-void
.end method

.method public updateSelectPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 85
    iget v0, p0, Lcom/hozon/widget/AppMenu;->mSelectPosition:I

    iput v0, p0, Lcom/hozon/widget/AppMenu;->mLastSelectPosition:I

    .line 86
    iput p1, p0, Lcom/hozon/widget/AppMenu;->mSelectPosition:I

    if-eq p1, v0, :cond_1

    .line 88
    invoke-direct {p0, v0}, Lcom/hozon/widget/AppMenu;->getItemId(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 92
    :cond_0
    iget p1, p0, Lcom/hozon/widget/AppMenu;->mSelectPosition:I

    invoke-direct {p0, p1}, Lcom/hozon/widget/AppMenu;->getItemId(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    .line 94
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSelected(Z)V

    :cond_1
    return-void
.end method
