.class public Lcom/hozon/widget/TabLayout;
.super Landroid/widget/HorizontalScrollView;
.source "TabLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/TabLayout$AdapterChangeListener;,
        Lcom/hozon/widget/TabLayout$Pager2AdapterObserver;,
        Lcom/hozon/widget/TabLayout$PagerAdapterObserver;,
        Lcom/hozon/widget/TabLayout$ViewPager2OnTabSelectedListener;,
        Lcom/hozon/widget/TabLayout$ViewPagerOnTabSelectedListener;,
        Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;,
        Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;,
        Lcom/hozon/widget/TabLayout$SlidingTabStrip;,
        Lcom/hozon/widget/TabLayout$TabView;,
        Lcom/hozon/widget/TabLayout$Tab;,
        Lcom/hozon/widget/TabLayout$OnTabSelectedListener;,
        Lcom/hozon/widget/TabLayout$TabGravity;,
        Lcom/hozon/widget/TabLayout$Mode;
    }
.end annotation


# static fields
.field private static final ANIMATION_DURATION:I = 0x258

.field static DEFAULT_GAP_TEXT_ICON:I = 0x0

.field private static DEFAULT_HEIGHT:I = 0x0

.field private static DEFAULT_HEIGHT_WITH_TEXT_ICON:I = 0x0

.field static FIXED_WRAP_GUTTER_MIN:I = 0x0

.field public static final GRAVITY_CENTER:I = 0x1

.field public static final GRAVITY_FILL:I = 0x0

.field private static final INVALID_WIDTH:I = -0x1

.field public static final MODE_FIXED:I = 0x1

.field public static final MODE_SCROLLABLE:I = 0x0

.field static MOTION_NON_ADJACENT_OFFSET:I = 0x0

.field private static TAB_MIN_WIDTH_MARGIN:I = 0x0

.field private static final sTabPool:Landroid/util/Pools$Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pools$Pool<",
            "Lcom/hozon/widget/TabLayout$Tab;",
            ">;"
        }
    .end annotation
.end field

.field private static viewPagerSmoothScroll:Z = true


# instance fields
.field private isSelfRefresh:Z

.field private isTabViewMultiplex:Z

.field private mAdapterChangeListener:Lcom/hozon/widget/TabLayout$AdapterChangeListener;

.field private mContentInsetStart:I

.field private mCurrentVp2SelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

.field private mCurrentVpSelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

.field mMode:I

.field private mOnPageChangeCallback:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;

.field private mPageChangeListener:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;

.field private mPager2Adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field private mPager2AdapterObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

.field private mPagerAdapter:Landroidx/viewpager/widget/PagerAdapter;

.field private mPagerAdapterObserver:Landroid/database/DataSetObserver;

.field private final mRequestedTabMaxWidth:I

.field private final mRequestedTabMinWidth:I

.field private mScrollAnimator:Landroid/animation/ValueAnimator;

.field private final mScrollableTabMinWidth:I

.field private mSelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

.field private final mSelectedListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozon/widget/TabLayout$OnTabSelectedListener;",
            ">;"
        }
    .end annotation
.end field

.field private mSelectedTab:Lcom/hozon/widget/TabLayout$Tab;

.field private mSetupViewPagerImplicitly:Z

.field final mTabBackgroundResId:I

.field mTabGravity:I

.field mTabMaxWidth:I

.field mTabPaddingBottom:I

.field mTabPaddingEnd:I

.field private mTabPaddingLeft:I

.field private mTabPaddingRight:I

.field mTabPaddingStart:I

.field mTabPaddingTop:I

.field private final mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

.field mTabTextAppearance:I

.field mTabTextColors:Landroid/content/res/ColorStateList;

.field mTabTextMultiLineSize:F

.field mTabTextSize:F

.field private final mTabViewPool:Landroid/util/Pools$Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pools$Pool<",
            "Lcom/hozon/widget/TabLayout$TabView;",
            ">;"
        }
    .end annotation
.end field

.field private final mTabs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozon/widget/TabLayout$Tab;",
            ">;"
        }
    .end annotation
.end field

.field mViewPager:Landroidx/viewpager/widget/ViewPager;

.field mViewPager2:Landroidx/viewpager2/widget/ViewPager2;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 83
    new-instance v0, Landroid/util/Pools$SynchronizedPool;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/util/Pools$SynchronizedPool;-><init>(I)V

    sput-object v0, Lcom/hozon/widget/TabLayout;->sTabPool:Landroid/util/Pools$Pool;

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

    .line 218
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/TabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 222
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/TabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "PrivateResource",
            "RestrictedApi"
        }
    .end annotation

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

    .line 227
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x1

    .line 84
    iput-boolean p3, p0, Lcom/hozon/widget/TabLayout;->isTabViewMultiplex:Z

    .line 169
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    const v0, 0x7fffffff

    .line 186
    iput v0, p0, Lcom/hozon/widget/TabLayout;->mTabMaxWidth:I

    .line 197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 202
    iput-boolean v0, p0, Lcom/hozon/widget/TabLayout;->isSelfRefresh:Z

    .line 215
    new-instance v1, Landroid/util/Pools$SimplePool;

    const/16 v2, 0xc

    invoke-direct {v1, v2}, Landroid/util/Pools$SimplePool;-><init>(I)V

    iput-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabViewPool:Landroid/util/Pools$Pool;

    .line 229
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dp_4:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sput v1, Lcom/hozon/widget/TabLayout;->FIXED_WRAP_GUTTER_MIN:I

    .line 230
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dp_12:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sput v1, Lcom/hozon/widget/TabLayout;->TAB_MIN_WIDTH_MARGIN:I

    .line 231
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dp_2:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sput v1, Lcom/hozon/widget/TabLayout;->DEFAULT_GAP_TEXT_ICON:I

    .line 232
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dp_18:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sput v1, Lcom/hozon/widget/TabLayout;->DEFAULT_HEIGHT_WITH_TEXT_ICON:I

    .line 233
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dp_14:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sput v1, Lcom/hozon/widget/TabLayout;->DEFAULT_HEIGHT:I

    .line 234
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dp_6:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sput v1, Lcom/hozon/widget/TabLayout;->MOTION_NON_ADJACENT_OFFSET:I

    .line 236
    invoke-virtual {p0, v0}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 239
    new-instance v1, Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-direct {v1, p0, p1}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;-><init>(Lcom/hozon/widget/TabLayout;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    .line 240
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-super {p0, v1, v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 241
    sget-object v1, Lcom/hozon/R$styleable;->TabLayout:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 243
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/hozon/R$dimen;->tab_indicator_height:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->setSelectedIndicatorHeight(F)V

    .line 244
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    sget v2, Lcom/hozon/R$styleable;->TabLayout_tabIndicatorColor:I

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$color;->brand_color_brand6:I

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v4

    invoke-virtual {p2, v2, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->setSelectedIndicatorColor(I)V

    .line 246
    sget v1, Lcom/hozon/R$styleable;->TabLayout_tabPadding:I

    invoke-virtual {p2, v1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingBottom:I

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingEnd:I

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingTop:I

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingStart:I

    .line 247
    sget v2, Lcom/hozon/R$styleable;->TabLayout_tabPaddingStart:I

    invoke-virtual {p2, v2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingStart:I

    .line 248
    sget v1, Lcom/hozon/R$styleable;->TabLayout_tabPaddingTop:I

    iget v2, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingTop:I

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingTop:I

    .line 249
    sget v1, Lcom/hozon/R$styleable;->TabLayout_tabPaddingEnd:I

    iget v2, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingEnd:I

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingEnd:I

    .line 250
    sget v1, Lcom/hozon/R$styleable;->TabLayout_tabPaddingBottom:I

    iget v2, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingBottom:I

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingBottom:I

    .line 252
    sget v1, Lcom/hozon/R$styleable;->TabLayout_tabTextAppearance:I

    sget v2, Lcom/hozon/R$style;->HozonTheme_Widget_Tab:I

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabTextAppearance:I

    .line 253
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->tab_text_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabTextSize:F

    .line 254
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->color_tab_item_text:I

    invoke-virtual {v1, v2, v6}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v1

    iput-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 256
    sget v1, Lcom/hozon/R$styleable;->TabLayout_tabIndicatorColor:I

    invoke-virtual {p2, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/hozon/widget/TabLayout;->setSelectedTabIndicatorColor(I)V

    .line 259
    iget v1, p0, Lcom/hozon/widget/TabLayout;->mTabTextAppearance:I

    sget-object v2, Landroidx/appcompat/R$styleable;->TextAppearance:[I

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 261
    :try_start_0
    sget v2, Landroidx/appcompat/R$styleable;->TextAppearance_android_textSize:I

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    int-to-float v2, v2

    iput v2, p0, Lcom/hozon/widget/TabLayout;->mTabTextSize:F

    .line 262
    sget v2, Landroidx/appcompat/R$styleable;->TextAppearance_android_textColor:I

    invoke-static {p1, v1, v2}, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    move-result-object v2

    iput-object v2, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 264
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 267
    sget v1, Lcom/hozon/R$styleable;->TabLayout_tabTextColor:I

    invoke-virtual {p2, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 269
    sget v1, Lcom/hozon/R$styleable;->TabLayout_tabTextColor:I

    invoke-static {p1, p2, v1}, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 272
    :cond_0
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabSelectedTextColor:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 276
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabSelectedTextColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 277
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v1

    invoke-static {v1, p1}, Lcom/hozon/widget/TabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 279
    :cond_1
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabTextColor:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 281
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabTextColor:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    goto :goto_0

    .line 283
    :cond_2
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/hozon/R$color;->color_tab_item_text:I

    invoke-virtual {p1, v1, v6}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 285
    :goto_0
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabSelectedTextColor:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 289
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabSelectedTextColor:I

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {v1, v2, v6}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    invoke-virtual {p2, p1, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 290
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v1

    invoke-static {v1, p1}, Lcom/hozon/widget/TabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    goto :goto_1

    .line 292
    :cond_3
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/hozon/R$color;->neutral_color_text_text4:I

    invoke-virtual {p1, v1, v6}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-static {p1, v1}, Lcom/hozon/widget/TabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 295
    :goto_1
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabMinWidth:I

    invoke-virtual {p2, p1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TabLayout;->mRequestedTabMinWidth:I

    .line 296
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabMaxWidth:I

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->design_tab_max_width:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    invoke-virtual {p2, p1, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TabLayout;->mRequestedTabMaxWidth:I

    .line 297
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabBackground:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TabLayout;->mTabBackgroundResId:I

    .line 298
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabContentStart:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TabLayout;->mContentInsetStart:I

    .line 299
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabMode:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    .line 300
    sget p1, Lcom/hozon/R$styleable;->TabLayout_tabGravity:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TabLayout;->mTabGravity:I

    .line 301
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 302
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$dimen;->dp_8:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingLeft:I

    iput p1, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingRight:I

    .line 304
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 305
    sget p2, Lcom/hozon/R$dimen;->font_size_6:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozon/widget/TabLayout;->mTabTextMultiLineSize:F

    .line 306
    sget p2, Lcom/hozon/R$dimen;->dp_4:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/TabLayout;->mScrollableTabMinWidth:I

    .line 308
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->applyModeAndGravity()V

    return-void

    :catchall_0
    move-exception p1

    .line 264
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 265
    throw p1
.end method

.method static synthetic access$200(Lcom/hozon/widget/TabLayout;)I
    .locals 0

    .line 72
    iget p0, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingLeft:I

    return p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/TabLayout;)I
    .locals 0

    .line 72
    iget p0, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingRight:I

    return p0
.end method

.method static synthetic access$400()Z
    .locals 1

    .line 72
    sget-boolean v0, Lcom/hozon/widget/TabLayout;->viewPagerSmoothScroll:Z

    return v0
.end method

.method private addTabFromItemView(Lcom/hozon/widget/TabItem;)V
    .locals 2
    .param p1    # Lcom/hozon/widget/TabItem;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    .line 451
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout;->newTab()Lcom/hozon/widget/TabLayout$Tab;

    move-result-object v0

    .line 452
    iget-object v1, p1, Lcom/hozon/widget/TabItem;->mText:Ljava/lang/CharSequence;

    if-eqz v1, :cond_0

    .line 453
    invoke-virtual {v0, v1}, Lcom/hozon/widget/TabLayout$Tab;->setText(Ljava/lang/CharSequence;)Lcom/hozon/widget/TabLayout$Tab;

    .line 455
    :cond_0
    iget-object v1, p1, Lcom/hozon/widget/TabItem;->mIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    .line 456
    invoke-virtual {v0, v1}, Lcom/hozon/widget/TabLayout$Tab;->setIcon(Landroid/graphics/drawable/Drawable;)Lcom/hozon/widget/TabLayout$Tab;

    .line 458
    :cond_1
    iget v1, p1, Lcom/hozon/widget/TabItem;->mCustomLayout:I

    if-eqz v1, :cond_2

    .line 459
    invoke-virtual {v0, v1}, Lcom/hozon/widget/TabLayout$Tab;->setCustomView(I)Lcom/hozon/widget/TabLayout$Tab;

    .line 461
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 462
    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/hozon/widget/TabLayout$Tab;->setContentDescription(Ljava/lang/CharSequence;)Lcom/hozon/widget/TabLayout$Tab;

    .line 464
    :cond_3
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->addTab(Lcom/hozon/widget/TabLayout$Tab;)V

    return-void
.end method

.method private addTabView(Lcom/hozon/widget/TabLayout$Tab;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tab"
        }
    .end annotation

    .line 1001
    iget-object v0, p1, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    .line 1002
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {p1}, Lcom/hozon/widget/TabLayout$Tab;->getPosition()I

    move-result p1

    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->createLayoutParamsForTabs()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addViewInternal(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "child"
        }
    .end annotation

    .line 1026
    instance-of v0, p1, Lcom/hozon/widget/TabItem;

    if-eqz v0, :cond_0

    .line 1027
    check-cast p1, Lcom/hozon/widget/TabItem;

    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->addTabFromItemView(Lcom/hozon/widget/TabItem;)V

    return-void

    .line 1029
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Only TabItem instances can be added to TabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private animateToTab(I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newPosition"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 1148
    :cond_0
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    invoke-static {p0}, Landroidx/core/view/ViewCompat;->isLaidOut(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->childrenNeedLayout()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1155
    :cond_1
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v0

    .line 1156
    invoke-direct {p0, p1, v2}, Lcom/hozon/widget/TabLayout;->calculateScrollXForTab(IF)I

    move-result v2

    if-eq v0, v2, :cond_2

    .line 1159
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->ensureScrollAnimator()V

    .line 1161
    iget-object v3, p0, Lcom/hozon/widget/TabLayout;->mScrollAnimator:Landroid/animation/ValueAnimator;

    const/4 v4, 0x2

    new-array v4, v4, [I

    const/4 v5, 0x0

    aput v0, v4, v5

    aput v2, v4, v1

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    .line 1162
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mScrollAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1166
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    const/16 v1, 0x258

    invoke-virtual {v0, p1, v1}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->animateIndicatorToPosition(II)V

    return-void

    .line 1151
    :cond_3
    :goto_0
    invoke-virtual {p0, p1, v2, v1}, Lcom/hozon/widget/TabLayout;->setScrollPosition(IFZ)V

    return-void
.end method

.method private applyModeAndGravity()V
    .locals 3

    .line 1271
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1273
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mContentInsetStart:I

    iget v2, p0, Lcom/hozon/widget/TabLayout;->mTabPaddingStart:I

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1275
    :goto_0
    iget-object v2, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-static {v2, v0, v1, v1, v1}, Landroidx/core/view/ViewCompat;->setPaddingRelative(Landroid/view/View;IIII)V

    .line 1277
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 1279
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto :goto_1

    .line 1282
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    const v2, 0x800003

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1286
    :goto_1
    invoke-virtual {p0, v1}, Lcom/hozon/widget/TabLayout;->updateTabViews(Z)V

    return-void
.end method

.method private calculateScrollXForTab(IF)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "position",
            "positionOffset"
        }
    .end annotation

    .line 1253
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_4

    .line 1254
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    add-int/lit8 p1, p1, 0x1

    .line 1255
    iget-object v2, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge p1, v2, :cond_0

    iget-object v2, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 1256
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    if-eqz p1, :cond_2

    .line 1257
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 1260
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p1

    div-int/lit8 v0, v2, 0x2

    add-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    add-int/2addr v2, v1

    int-to-float v0, v2

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    mul-float/2addr v0, p2

    float-to-int p2, v0

    .line 1264
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    if-nez v0, :cond_3

    add-int/2addr p1, p2

    goto :goto_2

    :cond_3
    sub-int/2addr p1, p2

    :goto_2
    return p1

    :cond_4
    return v1
.end method

.method private configureTab(Lcom/hozon/widget/TabLayout$Tab;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "tab",
            "position"
        }
    .end annotation

    .line 991
    invoke-virtual {p1, p2}, Lcom/hozon/widget/TabLayout$Tab;->setPosition(I)V

    .line 992
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 994
    iget-object p1, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_0
    add-int/lit8 p2, p2, 0x1

    if-ge p2, p1, :cond_0

    .line 996
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/widget/TabLayout$Tab;

    invoke-virtual {v0, p2}, Lcom/hozon/widget/TabLayout$Tab;->setPosition(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static createColorStateList(II)Landroid/content/res/ColorStateList;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "defaultColor",
            "selectedColor"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v1, v0, [[I

    new-array v0, v0, [I

    .line 2146
    sget-object v2, Landroid/widget/HorizontalScrollView;->SELECTED_STATE_SET:[I

    const/4 v3, 0x0

    aput-object v2, v1, v3

    aput p1, v0, v3

    .line 2151
    sget-object p1, Landroid/widget/HorizontalScrollView;->EMPTY_STATE_SET:[I

    const/4 v2, 0x1

    aput-object p1, v1, v2

    aput p0, v0, v2

    .line 2155
    new-instance p0, Landroid/content/res/ColorStateList;

    invoke-direct {p0, v1, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object p0
.end method

.method private createLayoutParamsForTabs()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1034
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1035
    invoke-direct {p0, v0}, Lcom/hozon/widget/TabLayout;->updateTabViewLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V

    return-object v0
.end method

.method private createTabView(Lcom/hozon/widget/TabLayout$Tab;)Lcom/hozon/widget/TabLayout$TabView;
    .locals 2
    .param p1    # Lcom/hozon/widget/TabLayout$Tab;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "tab"
        }
    .end annotation

    .line 980
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabViewPool:Landroid/util/Pools$Pool;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/util/Pools$Pool;->acquire()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/widget/TabLayout$TabView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 982
    new-instance v0, Lcom/hozon/widget/TabLayout$TabView;

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/hozon/widget/TabLayout$TabView;-><init>(Lcom/hozon/widget/TabLayout;Landroid/content/Context;)V

    .line 984
    :cond_1
    invoke-virtual {v0, p1}, Lcom/hozon/widget/TabLayout$TabView;->setTab(Lcom/hozon/widget/TabLayout$Tab;)V

    const/4 p1, 0x1

    .line 985
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 986
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setMinimumWidth(I)V

    return-object v0
.end method

.method private dispatchTabReselected(Lcom/hozon/widget/TabLayout$Tab;)V
    .locals 2
    .param p1    # Lcom/hozon/widget/TabLayout$Tab;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "tab"
        }
    .end annotation

    .line 1247
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 1248
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    invoke-interface {v1, p1}, Lcom/hozon/widget/TabLayout$OnTabSelectedListener;->onTabReselected(Lcom/hozon/widget/TabLayout$Tab;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private dispatchTabSelected(Lcom/hozon/widget/TabLayout$Tab;)V
    .locals 2
    .param p1    # Lcom/hozon/widget/TabLayout$Tab;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "tab"
        }
    .end annotation

    .line 1235
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 1236
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    invoke-interface {v1, p1}, Lcom/hozon/widget/TabLayout$OnTabSelectedListener;->onTabSelected(Lcom/hozon/widget/TabLayout$Tab;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private dispatchTabUnselected(Lcom/hozon/widget/TabLayout$Tab;)V
    .locals 2
    .param p1    # Lcom/hozon/widget/TabLayout$Tab;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "tab"
        }
    .end annotation

    .line 1241
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 1242
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    invoke-interface {v1, p1}, Lcom/hozon/widget/TabLayout$OnTabSelectedListener;->onTabUnselected(Lcom/hozon/widget/TabLayout$Tab;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private ensureScrollAnimator()V
    .locals 3

    .line 1170
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mScrollAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    .line 1171
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout;->mScrollAnimator:Landroid/animation/ValueAnimator;

    .line 1172
    sget-object v1, Lcom/hozon/utils/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1173
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mScrollAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x258

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1174
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mScrollAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/hozon/widget/TabLayout$1;

    invoke-direct {v1, p0}, Lcom/hozon/widget/TabLayout$1;-><init>(Lcom/hozon/widget/TabLayout;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_0
    return-void
.end method

.method private getDefaultHeight()I
    .locals 5

    .line 2160
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 2161
    iget-object v3, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozon/widget/TabLayout$Tab;

    if-eqz v3, :cond_0

    .line 2162
    invoke-virtual {v3}, Lcom/hozon/widget/TabLayout$Tab;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lcom/hozon/widget/TabLayout$Tab;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    .line 2167
    sget v0, Lcom/hozon/widget/TabLayout;->DEFAULT_HEIGHT_WITH_TEXT_ICON:I

    goto :goto_2

    :cond_2
    sget v0, Lcom/hozon/widget/TabLayout;->DEFAULT_HEIGHT:I

    :goto_2
    return v0
.end method

.method private getScrollPosition()F
    .locals 1

    .line 371
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->getIndicatorPosition()F

    move-result v0

    return v0
.end method

.method private getTabMinWidth()I
    .locals 2

    .line 2171
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mRequestedTabMinWidth:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 2176
    :cond_0
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    if-nez v0, :cond_1

    iget v0, p0, Lcom/hozon/widget/TabLayout;->mScrollableTabMinWidth:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getTabScrollRange()I
    .locals 2

    .line 904
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private refreshResource()V
    .locals 6

    .line 438
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 439
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 440
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 441
    instance-of v2, v1, Lcom/hozon/widget/TabLayout$TabView;

    if-eqz v2, :cond_0

    .line 442
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_text4:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-static {v2, v3}, Lcom/hozon/widget/TabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;

    move-result-object v2

    iput-object v2, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 443
    iget-object v2, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/hozon/R$color;->brand_color_brand6:I

    invoke-virtual {v3, v5, v4}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->setSelectedIndicatorColor(I)V

    .line 444
    check-cast v1, Lcom/hozon/widget/TabLayout$TabView;

    invoke-virtual {v1}, Lcom/hozon/widget/TabLayout$TabView;->update()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private removeTabViewAt(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 1105
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozon/widget/TabLayout$TabView;

    .line 1106
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    if-eqz v0, :cond_0

    .line 1108
    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout$TabView;->reset()V

    .line 1109
    iget-boolean p1, p0, Lcom/hozon/widget/TabLayout;->isTabViewMultiplex:Z

    if-eqz p1, :cond_0

    .line 1110
    iget-object p1, p0, Lcom/hozon/widget/TabLayout;->mTabViewPool:Landroid/util/Pools$Pool;

    invoke-interface {p1, v0}, Landroid/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    .line 1113
    :cond_0
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->requestLayout()V

    return-void
.end method

.method private setSelectedTabView(I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 1190
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 1193
    iget-object v3, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-ne v2, p1, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    move v4, v1

    .line 1194
    :goto_1
    invoke-virtual {v3, v4}, Landroid/view/View;->setSelected(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private setupWithViewPager(Landroidx/viewpager/widget/ViewPager;ZZ)V
    .locals 2
    .param p1    # Landroidx/viewpager/widget/ViewPager;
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

    .line 750
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_1

    .line 752
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mPageChangeListener:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;

    if-eqz v1, :cond_0

    .line 753
    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 755
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mAdapterChangeListener:Lcom/hozon/widget/TabLayout$AdapterChangeListener;

    if-eqz v0, :cond_1

    .line 756
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->removeOnAdapterChangeListener(Landroidx/viewpager/widget/ViewPager$OnAdapterChangeListener;)V

    .line 760
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mCurrentVpSelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 762
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->removeOnTabSelectedListener(Lcom/hozon/widget/TabLayout$OnTabSelectedListener;)V

    .line 763
    iput-object v1, p0, Lcom/hozon/widget/TabLayout;->mCurrentVpSelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    :cond_2
    if-eqz p1, :cond_6

    .line 767
    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 770
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mPageChangeListener:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;

    if-nez v0, :cond_3

    .line 771
    new-instance v0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;

    invoke-direct {v0, p0}, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;-><init>(Lcom/hozon/widget/TabLayout;)V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout;->mPageChangeListener:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;

    .line 773
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mPageChangeListener:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;->reset()V

    .line 774
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mPageChangeListener:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeListener;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 777
    new-instance v0, Lcom/hozon/widget/TabLayout$ViewPagerOnTabSelectedListener;

    invoke-direct {v0, p1}, Lcom/hozon/widget/TabLayout$ViewPagerOnTabSelectedListener;-><init>(Landroidx/viewpager/widget/ViewPager;)V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout;->mCurrentVpSelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    .line 778
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->addOnTabSelectedListener(Lcom/hozon/widget/TabLayout$OnTabSelectedListener;)V

    .line 780
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 784
    invoke-virtual {p0, v0, p2}, Lcom/hozon/widget/TabLayout;->setPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;Z)V

    .line 788
    :cond_4
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mAdapterChangeListener:Lcom/hozon/widget/TabLayout$AdapterChangeListener;

    if-nez v0, :cond_5

    .line 789
    new-instance v0, Lcom/hozon/widget/TabLayout$AdapterChangeListener;

    invoke-direct {v0, p0}, Lcom/hozon/widget/TabLayout$AdapterChangeListener;-><init>(Lcom/hozon/widget/TabLayout;)V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout;->mAdapterChangeListener:Lcom/hozon/widget/TabLayout$AdapterChangeListener;

    .line 791
    :cond_5
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mAdapterChangeListener:Lcom/hozon/widget/TabLayout$AdapterChangeListener;

    invoke-virtual {v0, p2}, Lcom/hozon/widget/TabLayout$AdapterChangeListener;->setAutoRefresh(Z)V

    .line 792
    iget-object p2, p0, Lcom/hozon/widget/TabLayout;->mAdapterChangeListener:Lcom/hozon/widget/TabLayout$AdapterChangeListener;

    invoke-virtual {p1, p2}, Landroidx/viewpager/widget/ViewPager;->addOnAdapterChangeListener(Landroidx/viewpager/widget/ViewPager$OnAdapterChangeListener;)V

    .line 795
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/hozon/widget/TabLayout;->setScrollPosition(IFZ)V

    goto :goto_0

    .line 799
    :cond_6
    iput-object v1, p0, Lcom/hozon/widget/TabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    const/4 p1, 0x0

    .line 800
    invoke-virtual {p0, v1, p1}, Lcom/hozon/widget/TabLayout;->setPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;Z)V

    .line 803
    :goto_0
    iput-boolean p3, p0, Lcom/hozon/widget/TabLayout;->mSetupViewPagerImplicitly:Z

    return-void
.end method

.method private setupWithViewPager2(Landroidx/viewpager2/widget/ViewPager2;ZZ)V
    .locals 2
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

    .line 807
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v0, :cond_0

    .line 809
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mOnPageChangeCallback:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;

    if-eqz v1, :cond_0

    .line 810
    invoke-virtual {v0, v1}, Landroidx/viewpager2/widget/ViewPager2;->unregisterOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V

    .line 814
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mCurrentVpSelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 816
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->removeOnTabSelectedListener(Lcom/hozon/widget/TabLayout$OnTabSelectedListener;)V

    .line 817
    iput-object v1, p0, Lcom/hozon/widget/TabLayout;->mCurrentVpSelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    :cond_1
    if-eqz p1, :cond_4

    .line 821
    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    .line 824
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mOnPageChangeCallback:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;

    if-nez v0, :cond_2

    .line 825
    new-instance v0, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;

    invoke-direct {v0, p0}, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;-><init>(Lcom/hozon/widget/TabLayout;)V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout;->mOnPageChangeCallback:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;

    .line 827
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mOnPageChangeCallback:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;->reset()V

    .line 828
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mOnPageChangeCallback:Lcom/hozon/widget/TabLayout$TabLayoutOnPageChangeCallback;

    invoke-virtual {p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->registerOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V

    .line 831
    new-instance v0, Lcom/hozon/widget/TabLayout$ViewPager2OnTabSelectedListener;

    invoke-direct {v0, p1}, Lcom/hozon/widget/TabLayout$ViewPager2OnTabSelectedListener;-><init>(Landroidx/viewpager2/widget/ViewPager2;)V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout;->mCurrentVp2SelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    .line 832
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->addOnTabSelectedListener(Lcom/hozon/widget/TabLayout$OnTabSelectedListener;)V

    .line 834
    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 838
    invoke-virtual {p0, v0, p2}, Lcom/hozon/widget/TabLayout;->setPager2Adapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V

    .line 849
    :cond_3
    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/hozon/widget/TabLayout;->setScrollPosition(IFZ)V

    goto :goto_0

    .line 853
    :cond_4
    iput-object v1, p0, Lcom/hozon/widget/TabLayout;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    const/4 p1, 0x0

    .line 854
    invoke-virtual {p0, v1, p1}, Lcom/hozon/widget/TabLayout;->setPager2Adapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V

    .line 857
    :goto_0
    iput-boolean p3, p0, Lcom/hozon/widget/TabLayout;->mSetupViewPagerImplicitly:Z

    return-void
.end method

.method private updateAllTabs()V
    .locals 3

    .line 967
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 968
    iget-object v2, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozon/widget/TabLayout$Tab;

    invoke-virtual {v2}, Lcom/hozon/widget/TabLayout$Tab;->updateView()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateTabViewLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "lp"
        }
    .end annotation

    .line 1040
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/hozon/widget/TabLayout;->mTabGravity:I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 1041
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1042
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    goto :goto_0

    :cond_0
    const/4 v0, -0x2

    .line 1044
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/4 v0, 0x0

    .line 1045
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    :goto_0
    return-void
.end method


# virtual methods
.method public addOnTabSelectedListener(Lcom/hozon/widget/TabLayout$OnTabSelectedListener;)V
    .locals 1
    .param p1    # Lcom/hozon/widget/TabLayout$OnTabSelectedListener;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 496
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 497
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addTab(Lcom/hozon/widget/TabLayout$Tab;)V
    .locals 1
    .param p1    # Lcom/hozon/widget/TabLayout$Tab;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tab"
        }
    .end annotation

    .line 381
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/TabLayout;->addTab(Lcom/hozon/widget/TabLayout$Tab;Z)V

    return-void
.end method

.method public addTab(Lcom/hozon/widget/TabLayout$Tab;I)V
    .locals 1
    .param p1    # Lcom/hozon/widget/TabLayout$Tab;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "tab",
            "position"
        }
    .end annotation

    .line 392
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/hozon/widget/TabLayout;->addTab(Lcom/hozon/widget/TabLayout$Tab;IZ)V

    return-void
.end method

.method public addTab(Lcom/hozon/widget/TabLayout$Tab;IZ)V
    .locals 1
    .param p1    # Lcom/hozon/widget/TabLayout$Tab;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "tab",
            "position",
            "setSelected"
        }
    .end annotation

    .line 413
    iget-object v0, p1, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    if-ne v0, p0, :cond_1

    .line 416
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/TabLayout;->configureTab(Lcom/hozon/widget/TabLayout$Tab;I)V

    .line 417
    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->addTabView(Lcom/hozon/widget/TabLayout$Tab;)V

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    .line 420
    invoke-virtual {p1, p2}, Lcom/hozon/widget/TabLayout$Tab;->select(Z)V

    :cond_0
    return-void

    .line 414
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Tab belongs to a different TabLayout."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addTab(Lcom/hozon/widget/TabLayout$Tab;Z)V
    .locals 1
    .param p1    # Lcom/hozon/widget/TabLayout$Tab;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "tab",
            "setSelected"
        }
    .end annotation

    .line 402
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/hozon/widget/TabLayout;->addTab(Lcom/hozon/widget/TabLayout$Tab;IZ)V

    return-void
.end method

.method public addView(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "child"
        }
    .end annotation

    .line 1007
    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "child",
            "index"
        }
    .end annotation

    .line 1012
    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "child",
            "index",
            "params"
        }
    .end annotation

    .line 1022
    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "child",
            "params"
        }
    .end annotation

    .line 1017
    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public alignLeft()V
    .locals 6

    .line 1121
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1122
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout;->getTabCount()I

    move-result v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    .line 1123
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->getTabAt(I)Lcom/hozon/widget/TabLayout$Tab;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1125
    iget-object v0, v0, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v3, -0x2

    .line 1129
    invoke-virtual {v0, v3, v3}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1130
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v0

    .line 1131
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->dp_30:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    sub-int v3, v0, v3

    div-int/lit8 v3, v3, 0x2

    .line 1132
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->dp_50:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    if-le v0, v4, :cond_1

    .line 1133
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/hozon/R$dimen;->dp_10:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    .line 1135
    :cond_1
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->translationXBy(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1139
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method public clearOnTabSelectedListeners()V
    .locals 1

    .line 515
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method dpToPx(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dps"
        }
    .end annotation

    .line 1050
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "attrs"
        }
    .end annotation

    .line 72
    invoke-virtual {p0, p1}, Lcom/hozon/widget/TabLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    .line 2185
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public getSelectedTabPosition()I
    .locals 1

    .line 559
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedTab:Lcom/hozon/widget/TabLayout$Tab;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout$Tab;->getPosition()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public getTabAt(I)Lcom/hozon/widget/TabLayout$Tab;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 550
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout;->getTabCount()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozon/widget/TabLayout$Tab;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method public getTabCount()I
    .locals 1

    .line 542
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getTabGravity()I
    .locals 1

    .line 673
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mTabGravity:I

    return v0
.end method

.method getTabMaxWidth()I
    .locals 1

    .line 2189
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mTabMaxWidth:I

    return v0
.end method

.method public getTabMode()I
    .locals 1

    .line 650
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    return v0
.end method

.method public getTabTextColors()Landroid/content/res/ColorStateList;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 693
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public isTabViewMultiplex(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    .line 976
    iput-boolean p1, p0, Lcom/hozon/widget/TabLayout;->isTabViewMultiplex:Z

    return-void
.end method

.method public isViewPagerSmoothScroll()Z
    .locals 1

    .line 2408
    sget-boolean v0, Lcom/hozon/widget/TabLayout;->viewPagerSmoothScroll:Z

    return v0
.end method

.method public newTab()Lcom/hozon/widget/TabLayout$Tab;
    .locals 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 527
    sget-object v0, Lcom/hozon/widget/TabLayout;->sTabPool:Landroid/util/Pools$Pool;

    invoke-interface {v0}, Landroid/util/Pools$Pool;->acquire()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/widget/TabLayout$Tab;

    if-nez v0, :cond_0

    .line 529
    new-instance v0, Lcom/hozon/widget/TabLayout$Tab;

    invoke-direct {v0}, Lcom/hozon/widget/TabLayout$Tab;-><init>()V

    .line 531
    :cond_0
    iput-object p0, v0, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    .line 532
    invoke-direct {p0, v0}, Lcom/hozon/widget/TabLayout;->createTabView(Lcom/hozon/widget/TabLayout$Tab;)Lcom/hozon/widget/TabLayout$TabView;

    move-result-object v1

    iput-object v1, v0, Lcom/hozon/widget/TabLayout$Tab;->mView:Lcom/hozon/widget/TabLayout$TabView;

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 878
    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->onAttachedToWindow()V

    .line 880
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-nez v0, :cond_0

    .line 883
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 884
    instance-of v1, v0, Landroidx/viewpager/widget/ViewPager;

    if-eqz v1, :cond_0

    .line 887
    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/hozon/widget/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;ZZ)V

    :cond_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 433
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 434
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->refreshResource()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 894
    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->onDetachedFromWindow()V

    .line 896
    iget-boolean v0, p0, Lcom/hozon/widget/TabLayout;->mSetupViewPagerImplicitly:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 898
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;)V

    const/4 v0, 0x0

    .line 899
    iput-boolean v0, p0, Lcom/hozon/widget/TabLayout;->mSetupViewPagerImplicitly:Z

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "widthMeasureSpec",
            "heightMeasureSpec"
        }
    .end annotation

    .line 1057
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->getDefaultHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->dpToPx(I)I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    .line 1058
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, -0x80000000

    const/high16 v3, 0x40000000    # 2.0f

    if-eq v1, v2, :cond_1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1063
    :cond_0
    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    goto :goto_0

    .line 1060
    :cond_1
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 1067
    :goto_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 1068
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    if-eqz v1, :cond_3

    .line 1071
    iget v1, p0, Lcom/hozon/widget/TabLayout;->mRequestedTabMaxWidth:I

    if-lez v1, :cond_2

    goto :goto_1

    :cond_2
    sget v1, Lcom/hozon/widget/TabLayout;->TAB_MIN_WIDTH_MARGIN:I

    invoke-virtual {p0, v1}, Lcom/hozon/widget/TabLayout;->dpToPx(I)I

    move-result v1

    sub-int v1, v0, v1

    :goto_1
    iput v1, p0, Lcom/hozon/widget/TabLayout;->mTabMaxWidth:I

    .line 1075
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/widget/HorizontalScrollView;->onMeasure(II)V

    .line 1077
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getChildCount()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_7

    const/4 p1, 0x0

    .line 1080
    invoke-virtual {p0, p1}, Landroid/widget/HorizontalScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1083
    iget v2, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    if-eqz v2, :cond_5

    if-eq v2, v0, :cond_4

    goto :goto_3

    .line 1091
    :cond_4
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getMeasuredWidth()I

    move-result v4

    if-eq v2, v4, :cond_6

    goto :goto_2

    .line 1087
    :cond_5
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getMeasuredWidth()I

    move-result v4

    if-ge v2, v4, :cond_6

    goto :goto_2

    :cond_6
    move v0, p1

    :goto_2
    move p1, v0

    :goto_3
    if-eqz p1, :cond_7

    .line 1097
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingTop()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingBottom()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {p2, p1, v0}, Landroid/widget/HorizontalScrollView;->getChildMeasureSpec(III)I

    move-result p1

    .line 1098
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getMeasuredWidth()I

    move-result p2

    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 1099
    invoke-virtual {v1, p2, p1}, Landroid/view/View;->measure(II)V

    :cond_7
    return-void
.end method

.method populateFromPagerAdapter()V
    .locals 5

    .line 948
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout;->removeAllTabs()V

    .line 950
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mPagerAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz v0, :cond_1

    .line 951
    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 953
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout;->newTab()Lcom/hozon/widget/TabLayout$Tab;

    move-result-object v3

    iget-object v4, p0, Lcom/hozon/widget/TabLayout;->mPagerAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v4, v2}, Landroidx/viewpager/widget/PagerAdapter;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/hozon/widget/TabLayout$Tab;->setText(Ljava/lang/CharSequence;)Lcom/hozon/widget/TabLayout$Tab;

    move-result-object v3

    invoke-virtual {p0, v3, v1}, Lcom/hozon/widget/TabLayout;->addTab(Lcom/hozon/widget/TabLayout$Tab;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 957
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v1, :cond_1

    if-lez v0, :cond_1

    .line 958
    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    .line 959
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout;->getSelectedTabPosition()I

    move-result v1

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout;->getTabCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 960
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->getTabAt(I)Lcom/hozon/widget/TabLayout$Tab;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/hozon/widget/TabLayout;->selectTab(Lcom/hozon/widget/TabLayout$Tab;Z)V

    :cond_1
    return-void
.end method

.method public removeAllTabs()V
    .locals 3

    .line 607
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 608
    invoke-direct {p0, v0}, Lcom/hozon/widget/TabLayout;->removeTabViewAt(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 611
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 612
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozon/widget/TabLayout$Tab;

    .line 613
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 614
    invoke-virtual {v1}, Lcom/hozon/widget/TabLayout$Tab;->reset()V

    .line 615
    sget-object v2, Lcom/hozon/widget/TabLayout;->sTabPool:Landroid/util/Pools$Pool;

    invoke-interface {v2, v1}, Landroid/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 618
    iput-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedTab:Lcom/hozon/widget/TabLayout$Tab;

    return-void
.end method

.method public removeOnTabSelectedListener(Lcom/hozon/widget/TabLayout$OnTabSelectedListener;)V
    .locals 1
    .param p1    # Lcom/hozon/widget/TabLayout$OnTabSelectedListener;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 508
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeTab(Lcom/hozon/widget/TabLayout$Tab;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tab"
        }
    .end annotation

    .line 569
    iget-object v0, p1, Lcom/hozon/widget/TabLayout$Tab;->mParent:Lcom/hozon/widget/TabLayout;

    if-ne v0, p0, :cond_0

    .line 573
    invoke-virtual {p1}, Lcom/hozon/widget/TabLayout$Tab;->getPosition()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TabLayout;->removeTabAt(I)V

    return-void

    .line 570
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab does not belong to this TabLayout."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public removeTabAt(I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 583
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedTab:Lcom/hozon/widget/TabLayout$Tab;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout$Tab;->getPosition()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 584
    :goto_0
    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->removeTabViewAt(I)V

    .line 586
    iget-object v2, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozon/widget/TabLayout$Tab;

    if-eqz v2, :cond_1

    .line 588
    invoke-virtual {v2}, Lcom/hozon/widget/TabLayout$Tab;->reset()V

    .line 589
    sget-object v3, Lcom/hozon/widget/TabLayout;->sTabPool:Landroid/util/Pools$Pool;

    invoke-interface {v3, v2}, Landroid/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    .line 592
    :cond_1
    iget-object v2, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, p1

    :goto_1
    if-ge v3, v2, :cond_2

    .line 594
    iget-object v4, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hozon/widget/TabLayout$Tab;

    invoke-virtual {v4, v3}, Lcom/hozon/widget/TabLayout$Tab;->setPosition(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    if-ne v0, p1, :cond_4

    .line 598
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    const/4 p1, 0x0

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabs:Ljava/util/ArrayList;

    sub-int/2addr p1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozon/widget/TabLayout$Tab;

    :goto_2
    invoke-virtual {p0, p1, v2}, Lcom/hozon/widget/TabLayout;->selectTab(Lcom/hozon/widget/TabLayout$Tab;Z)V

    :cond_4
    return-void
.end method

.method selectTab(Lcom/hozon/widget/TabLayout$Tab;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "tab",
            "dispatch"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1200
    invoke-virtual {p0, p1, v0, p2}, Lcom/hozon/widget/TabLayout;->selectTab(Lcom/hozon/widget/TabLayout$Tab;ZZ)V

    return-void
.end method

.method selectTab(Lcom/hozon/widget/TabLayout$Tab;ZZ)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0,
            0x0
        }
        names = {
            "tab",
            "updateIndicator",
            "dispatch"
        }
    .end annotation

    .line 1204
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedTab:Lcom/hozon/widget/TabLayout$Tab;

    if-ne v0, p1, :cond_0

    if-eqz v0, :cond_6

    .line 1208
    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->dispatchTabReselected(Lcom/hozon/widget/TabLayout$Tab;)V

    .line 1209
    invoke-virtual {p1}, Lcom/hozon/widget/TabLayout$Tab;->getPosition()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->animateToTab(I)V

    goto :goto_2

    :cond_0
    const/4 v1, -0x1

    if-eqz p1, :cond_1

    .line 1212
    invoke-virtual {p1}, Lcom/hozon/widget/TabLayout$Tab;->getPosition()I

    move-result v2

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    if-eqz p2, :cond_4

    if-eqz v0, :cond_2

    .line 1214
    invoke-virtual {v0}, Lcom/hozon/widget/TabLayout$Tab;->getPosition()I

    move-result p2

    if-ne p2, v1, :cond_3

    :cond_2
    if-eq v2, v1, :cond_3

    const/4 p2, 0x0

    const/4 v3, 0x1

    .line 1216
    invoke-virtual {p0, v2, p2, v3}, Lcom/hozon/widget/TabLayout;->setScrollPosition(IFZ)V

    goto :goto_1

    .line 1218
    :cond_3
    invoke-direct {p0, v2}, Lcom/hozon/widget/TabLayout;->animateToTab(I)V

    :goto_1
    if-eq v2, v1, :cond_4

    .line 1221
    invoke-direct {p0, v2}, Lcom/hozon/widget/TabLayout;->setSelectedTabView(I)V

    :cond_4
    if-eqz v0, :cond_5

    .line 1225
    invoke-direct {p0, v0}, Lcom/hozon/widget/TabLayout;->dispatchTabUnselected(Lcom/hozon/widget/TabLayout$Tab;)V

    .line 1227
    :cond_5
    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mSelectedTab:Lcom/hozon/widget/TabLayout$Tab;

    if-eqz p1, :cond_6

    if-eqz p3, :cond_6

    .line 1229
    invoke-direct {p0, p1}, Lcom/hozon/widget/TabLayout;->dispatchTabSelected(Lcom/hozon/widget/TabLayout$Tab;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public setOnTabSelectedListener(Lcom/hozon/widget/TabLayout$OnTabSelectedListener;)V
    .locals 1
    .param p1    # Lcom/hozon/widget/TabLayout$OnTabSelectedListener;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 475
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mSelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    if-eqz v0, :cond_0

    .line 476
    invoke-virtual {p0, v0}, Lcom/hozon/widget/TabLayout;->removeOnTabSelectedListener(Lcom/hozon/widget/TabLayout$OnTabSelectedListener;)V

    .line 480
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mSelectedListener:Lcom/hozon/widget/TabLayout$OnTabSelectedListener;

    if-eqz p1, :cond_1

    .line 482
    invoke-virtual {p0, p1}, Lcom/hozon/widget/TabLayout;->addOnTabSelectedListener(Lcom/hozon/widget/TabLayout$OnTabSelectedListener;)V

    :cond_1
    return-void
.end method

.method setPager2Adapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
    .locals 2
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

    .line 928
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mPager2Adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mPager2AdapterObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    if-eqz v1, :cond_0

    .line 930
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V

    .line 933
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mPager2Adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    .line 937
    iget-object p2, p0, Lcom/hozon/widget/TabLayout;->mPager2AdapterObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    if-nez p2, :cond_1

    .line 938
    new-instance p2, Lcom/hozon/widget/TabLayout$Pager2AdapterObserver;

    invoke-direct {p2, p0}, Lcom/hozon/widget/TabLayout$Pager2AdapterObserver;-><init>(Lcom/hozon/widget/TabLayout;)V

    iput-object p2, p0, Lcom/hozon/widget/TabLayout;->mPager2AdapterObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    .line 940
    :cond_1
    iget-object p2, p0, Lcom/hozon/widget/TabLayout;->mPager2AdapterObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V

    .line 944
    :cond_2
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout;->populateFromPagerAdapter()V

    return-void
.end method

.method setPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;Z)V
    .locals 2
    .param p1    # Landroidx/viewpager/widget/PagerAdapter;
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

    .line 908
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mPagerAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mPagerAdapterObserver:Landroid/database/DataSetObserver;

    if-eqz v1, :cond_0

    .line 910
    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/PagerAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 913
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mPagerAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    .line 917
    iget-object p2, p0, Lcom/hozon/widget/TabLayout;->mPagerAdapterObserver:Landroid/database/DataSetObserver;

    if-nez p2, :cond_1

    .line 918
    new-instance p2, Lcom/hozon/widget/TabLayout$PagerAdapterObserver;

    invoke-direct {p2, p0}, Lcom/hozon/widget/TabLayout$PagerAdapterObserver;-><init>(Lcom/hozon/widget/TabLayout;)V

    iput-object p2, p0, Lcom/hozon/widget/TabLayout;->mPagerAdapterObserver:Landroid/database/DataSetObserver;

    .line 920
    :cond_1
    iget-object p2, p0, Lcom/hozon/widget/TabLayout;->mPagerAdapterObserver:Landroid/database/DataSetObserver;

    invoke-virtual {p1, p2}, Landroidx/viewpager/widget/PagerAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 924
    :cond_2
    invoke-virtual {p0}, Lcom/hozon/widget/TabLayout;->populateFromPagerAdapter()V

    return-void
.end method

.method setScrollAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 1185
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->ensureScrollAnimator()V

    .line 1186
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mScrollAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public setScrollPosition(IFZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "positionOffset",
            "updateSelectedText"
        }
    .end annotation

    const/4 v0, 0x1

    .line 344
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/hozon/widget/TabLayout;->setScrollPosition(IFZZ)V

    return-void
.end method

.method setScrollPosition(IFZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "positionOffset",
            "updateSelectedText",
            "updateIndicatorPosition"
        }
    .end annotation

    int-to-float v0, p1

    add-float/2addr v0, p2

    .line 348
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-ltz v0, :cond_3

    .line 349
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p4, :cond_1

    .line 355
    iget-object p4, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {p4, p1, p2}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->setIndicatorPositionFromTabPosition(IF)V

    .line 359
    :cond_1
    iget-object p4, p0, Lcom/hozon/widget/TabLayout;->mScrollAnimator:Landroid/animation/ValueAnimator;

    if-eqz p4, :cond_2

    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p4

    if-eqz p4, :cond_2

    .line 360
    iget-object p4, p0, Lcom/hozon/widget/TabLayout;->mScrollAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->cancel()V

    .line 362
    :cond_2
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/TabLayout;->calculateScrollXForTab(IF)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    if-eqz p3, :cond_3

    .line 366
    invoke-direct {p0, v0}, Lcom/hozon/widget/TabLayout;->setSelectedTabView(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public setSelectedTabIndicatorColor(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroidx/annotation/ColorInt;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 318
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->setSelectedIndicatorColor(I)V

    return-void
.end method

.method public setSelectedTabIndicatorHeight(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 328
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->setSelectedIndicatorHeight(F)V

    return-void
.end method

.method public setSelfRefresh(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selfRefresh"
        }
    .end annotation

    .line 428
    iput-boolean p1, p0, Lcom/hozon/widget/TabLayout;->isSelfRefresh:Z

    return-void
.end method

.method public setTabGravity(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 660
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mTabGravity:I

    if-eq v0, p1, :cond_0

    .line 661
    iput p1, p0, Lcom/hozon/widget/TabLayout;->mTabGravity:I

    .line 662
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->applyModeAndGravity()V

    :cond_0
    return-void
.end method

.method public setTabMode(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 637
    iget v0, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    if-eq p1, v0, :cond_0

    .line 638
    iput p1, p0, Lcom/hozon/widget/TabLayout;->mMode:I

    .line 639
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->applyModeAndGravity()V

    :cond_0
    return-void
.end method

.method public setTabTextColors(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "normalColor",
            "selectedColor"
        }
    .end annotation

    .line 703
    invoke-static {p1, p2}, Lcom/hozon/widget/TabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/TabLayout;->setTabTextColors(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public setTabTextColors(Landroid/content/res/ColorStateList;)V
    .locals 1
    .param p1    # Landroid/content/res/ColorStateList;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textColor"
        }
    .end annotation

    .line 682
    iget-object v0, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_0

    .line 683
    iput-object p1, p0, Lcom/hozon/widget/TabLayout;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 684
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->updateAllTabs()V

    :cond_0
    return-void
.end method

.method public setTabsFromPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
    .locals 1
    .param p1    # Landroidx/viewpager/widget/PagerAdapter;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "adapter"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 867
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/TabLayout;->setPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;Z)V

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

    .line 2415
    sput-boolean p1, Lcom/hozon/widget/TabLayout;->viewPagerSmoothScroll:Z

    return-void
.end method

.method public setupWithViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 1
    .param p1    # Landroidx/viewpager/widget/ViewPager;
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

    .line 715
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;Z)V

    return-void
.end method

.method public setupWithViewPager(Landroidx/viewpager/widget/ViewPager;Z)V
    .locals 1
    .param p1    # Landroidx/viewpager/widget/ViewPager;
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

    .line 742
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;ZZ)V

    return-void
.end method

.method public setupWithViewPager2(Landroidx/viewpager2/widget/ViewPager2;)V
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

    .line 719
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/TabLayout;->setupWithViewPager2(Landroidx/viewpager2/widget/ViewPager2;Z)V

    return-void
.end method

.method public setupWithViewPager2(Landroidx/viewpager2/widget/ViewPager2;Z)V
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

    .line 746
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/TabLayout;->setupWithViewPager2(Landroidx/viewpager2/widget/ViewPager2;ZZ)V

    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .locals 1

    .line 873
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout;->getTabScrollRange()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method updateTabViews(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "requestLayout"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1290
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1291
    iget-object v1, p0, Lcom/hozon/widget/TabLayout;->mTabStrip:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1292
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setMinimumWidth(I)V

    .line 1293
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/hozon/widget/TabLayout;->updateTabViewLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V

    if-eqz p1, :cond_0

    .line 1295
    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
