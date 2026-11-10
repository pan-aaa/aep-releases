.class public Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;
.super Landroid/widget/FrameLayout;
.source "HzFixedTabLayout.java"

# interfaces
.implements Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabMessageItem;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabImageAndTextItem;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabImageItem;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabTextItem;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/FrameLayout;",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener<",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
        ">;",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
        ">;"
    }
.end annotation


# instance fields
.field animator:Landroid/animation/ValueAnimator;

.field private final configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private mAnimStyle:I

.field private mBgStyle:I

.field private mContentDescription:Ljava/lang/String;

.field private mCurPosition:I

.field private mDelayed:Z

.field private mFirstLayout:Z

.field mHandler:Landroid/os/Handler;

.field private mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

.field private final mIndicator:Landroid/view/View;

.field private mIndicatorWidth:I

.field private mMode:I

.field private final mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field private final mRootLayout:Landroid/widget/FrameLayout;

.field private final mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

.field private final mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

.field private final mTabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final mTabsContainer:Landroid/widget/LinearLayout;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private maxWidth:I

.field private minWidth:I

.field private tabBackgroundRes:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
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

    .line 109
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 10
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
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
            "context",
            "attrs",
            "defStyleAttr"
        }
    .end annotation

    .line 113
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 80
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    .line 82
    new-instance p3, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-direct {p3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;-><init>()V

    const/4 v0, 0x5

    invoke-virtual {p3, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setMaxTabCount(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->build(Landroid/content/Context;)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    .line 83
    new-instance p3, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-direct {p3, v0, v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;-><init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;Ljava/util/List;)V

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    const/4 p3, 0x0

    .line 90
    iput p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mMode:I

    .line 91
    iput p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->tabBackgroundRes:I

    const/4 v0, 0x1

    .line 92
    iput-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mFirstLayout:Z

    .line 93
    iput-boolean p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mDelayed:Z

    const-string v1, ""

    .line 95
    iput-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mContentDescription:Ljava/lang/String;

    const/4 v1, -0x1

    .line 97
    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->maxWidth:I

    .line 98
    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->minWidth:I

    .line 485
    new-instance v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;

    invoke-direct {v2, p0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$2;-><init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)V

    iput-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    .line 509
    new-instance v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$3;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$3;-><init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mHandler:Landroid/os/Handler;

    .line 114
    new-instance v2, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 v2, 0x0

    .line 115
    invoke-virtual {p0, v0, v2}, Landroid/widget/FrameLayout;->setLayerType(ILandroid/graphics/Paint;)V

    .line 116
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/16 v2, 0x8

    .line 117
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->obtainAttributes(Landroid/util/AttributeSet;)V

    .line 118
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->initTabParams()V

    .line 119
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    .line 120
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 121
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 122
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-virtual {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getLayoutDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 124
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$100(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v4}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$100(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v4

    invoke-virtual {p2, v0, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 125
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v4}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v4

    iget-object v5, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v5}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 127
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    .line 128
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 129
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p3, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x10

    .line 130
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 131
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    .line 134
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x11

    .line 135
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 136
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {p1, p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setOnItemClickListener(Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;)V

    .line 140
    iget p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    if-ne p1, v1, :cond_10a

    .line 141
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_10f

    .line 143
    :cond_10a
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    .line 145
    :goto_10f
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    invoke-super {p0, p1, p3, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    const p1, 0x106000d

    .line 147
    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)I
    .registers 1

    .line 60
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    return p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Landroid/view/View;
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Landroidx/viewpager/widget/ViewPager;
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)I
    .registers 1

    .line 60
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    return p0
.end method

.method static synthetic access$602(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;I)I
    .registers 2

    .line 60
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    return p1
.end method

.method static synthetic access$700(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Lcom/hozonauto/widget/tablayout/HzPageChangeListener;
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    return-object p0
.end method

.method private addViewInternal(Landroid/view/View;)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "child"
        }
    .end annotation

    .line 917
    instance-of v0, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabTextItem;

    if-eqz v0, :cond_2e

    .line 918
    move-object v0, p1

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabTextItem;

    .line 919
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    new-instance v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget-object v3, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->text:Ljava/lang/String;

    iget-boolean v4, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->isEnabled:Z

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;-><init>(Ljava/lang/String;ZLjava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 920
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_bb

    .line 921
    :cond_2e
    instance-of v0, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabImageItem;

    if-eqz v0, :cond_5d

    .line 922
    move-object v0, p1

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabImageItem;

    .line 923
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    new-instance v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget v3, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->selectedImage:I

    iget v4, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->unselectedImage:I

    iget-boolean v5, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->isEnabled:Z

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;-><init>(IIZLjava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 924
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_bb

    .line 925
    :cond_5d
    instance-of v0, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabImageAndTextItem;

    if-eqz v0, :cond_8f

    .line 926
    move-object v0, p1

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabImageAndTextItem;

    .line 927
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    new-instance v8, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget-object v3, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->text:Ljava/lang/String;

    iget v4, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->selectedImage:I

    iget v5, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->unselectedImage:I

    iget-boolean v6, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->isEnabled:Z

    iget-object v7, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;-><init>(Ljava/lang/String;IIZLjava/lang/String;)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 928
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_bb

    .line 929
    :cond_8f
    instance-of v0, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabMessageItem;

    if-eqz v0, :cond_da

    .line 930
    move-object v0, p1

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabMessageItem;

    .line 931
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    new-instance v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget-object v3, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->text:Ljava/lang/String;

    iget-object v4, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->msg:Ljava/lang/String;

    iget-boolean v0, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->isEnabled:Z

    invoke-direct {v2, v3, v4, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 932
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 936
    :goto_bb
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v0

    .line 937
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;

    .line 938
    iget-object v1, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->id:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setId(I)V

    .line 939
    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    .line 934
    :cond_da
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Only TabItem instances can be added to TabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private initTabParams()V
    .registers 5

    .line 151
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 152
    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mMode:I

    const/4 v2, 0x0

    if-nez v1, :cond_3c

    .line 153
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_24:I

    .line 154
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutHeight(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_2:I

    .line 155
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_2:I

    .line 156
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_4:I

    .line 157
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_2:I

    .line 158
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setItemCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    .line 159
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setTabMode(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    goto :goto_6f

    .line 161
    :cond_3c
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_20:I

    .line 162
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutHeight(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_1:I

    .line 163
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_1:I

    .line 164
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_2:I

    .line 165
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_2:I

    .line 166
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setItemCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    const/4 v3, 0x1

    .line 167
    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setTabMode(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    .line 169
    :goto_6f
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    .line 170
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutMarginHorizontal(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    .line 171
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setLayoutMarginVertical(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_6:I

    .line 172
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setItemPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    .line 173
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setItemPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v2, Lcom/hozon/R$dimen;->px_2:I

    .line 174
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setItemMinSpace(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v2, Lcom/hozon/R$dimen;->px_12:I

    .line 175
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setItemMaxSpace(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->white_common:I

    .line 176
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setTextSelected(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->neutral_color_text_primary:I

    .line 177
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setTextUnSelected(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->neutral_color_text_tertiary:I

    .line 178
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setTextUnEnabled(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->tabBackgroundRes:I

    .line 179
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setBackgroundRes(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    return-void
.end method

.method public static synthetic lambda$0lkj-Hn1qGK3U3auCU02g70cckU(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)V
    .registers 1

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->updateIndicatorView()V

    return-void
.end method

.method private obtainAttributes(Landroid/util/AttributeSet;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    .line 315
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Lcom/hozon/R$styleable;->HzTabLayout:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 316
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_position:I

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    .line 317
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_animStyle:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mAnimStyle:I

    .line 318
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_bgStyle:I

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mBgStyle:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mBgStyle:I

    .line 319
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_mode:I

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mMode:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mMode:I

    .line 320
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_tab_background:I

    sget v1, Lcom/hozon/R$drawable;->neutral_color_background_surface_secondary:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->tabBackgroundRes:I

    .line 321
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_tabMaxWidth:I

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->maxWidth:I

    .line 322
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_tabMinWidth:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->minWidth:I

    .line 323
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_60

    .line 324
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mContentDescription:Ljava/lang/String;

    .line 326
    :cond_60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mContentDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "$HozonWidget_HzFixedTabLayout"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 327
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private updateIndicatorView()V
    .registers 5

    .line 259
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemCount()I

    move-result v0

    if-lez v0, :cond_bc

    .line 261
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->minWidth:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_20

    .line 262
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    :goto_1c
    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    goto :goto_5e

    .line 263
    :cond_20
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->maxWidth:I

    if-eq v0, v1, :cond_34

    .line 264
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    goto :goto_1c

    .line 266
    :cond_34
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_58

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v0, :cond_58

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    goto :goto_1c

    :cond_58
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v0

    .line 268
    :goto_5e
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemCount()I

    move-result v1

    div-int/2addr v0, v1

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mIndicatorWidth:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " cWidth:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HzFixedTabLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v0, v1, :cond_bc

    .line 271
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 272
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    iget v3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    mul-int/2addr v2, v3

    add-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    .line 273
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_bc
    return-void
.end method

.method private updateLayoutHeight(II)I
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "maxDefaultHeight",
            "tabTextMeasureHeight"
        }
    .end annotation

    .line 184
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_11

    sget v1, Lcom/hozon/R$dimen;->px_3:I

    goto :goto_13

    :cond_11
    sget v1, Lcom/hozon/R$dimen;->px_4:I

    :goto_13
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 185
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr p2, v1

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p2, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "child"
        }
    .end annotation

    .line 897
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;I)V
    .registers 3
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

    .line 902
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 4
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

    .line 912
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 3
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

    .line 907
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public getCurrentPosition()I
    .registers 2

    .line 413
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    return v0
.end method

.method public getTabs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation

    .line 359
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    return-object v0
.end method

.method public synthetic lambda$onFinishInflate$0$HzFixedTabLayout()V
    .registers 3

    .line 282
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 283
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 622
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 623
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 628
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 629
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " data:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_29

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    goto :goto_2b

    :cond_29
    const-string v1, ""

    :goto_2b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HzFixedTabLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 631
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getLayoutDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 632
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    move v0, v2

    .line 633
    :goto_56
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_6c

    .line 634
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    if-eqz v1, :cond_69

    .line 636
    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->themeChanged()V

    :cond_69
    add-int/lit8 v0, v0, 0x1

    goto :goto_56

    .line 640
    :cond_6c
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_8a

    .line 641
    :goto_74
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_8a

    .line 642
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {p1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    if-eqz p1, :cond_87

    .line 644
    invoke-virtual {p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->onFontScaleChanged()V

    :cond_87
    add-int/lit8 v2, v2, 0x1

    goto :goto_74

    :cond_8a
    return-void
.end method

.method protected onFinishInflate()V
    .registers 2

    .line 280
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 281
    new-instance v0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzFixedTabLayout$tl3yY0q_9f38le3j2gguBWfrmtE;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzFixedTabLayout$tl3yY0q_9f38le3j2gguBWfrmtE;-><init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)V

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onItemClick(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "holder",
            "animType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;",
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
            ">;I)V"
        }
    .end annotation

    .line 525
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v0

    const-string v1, "HzFixedTabLayout"

    if-nez v0, :cond_f

    const-string v0, "onItemClick-mTabsContainer.getMeasuredWidth() = 0"

    .line 526
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    :cond_f
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-nez v0, :cond_26

    :cond_21
    const-string v0, "onItemClick-mTabsContainer.getLayoutParams().width = 0"

    .line 529
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    :cond_26
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-nez v0, :cond_3d

    :cond_38
    const-string v0, "onItemClick-mTabsContainer.getLayoutParams().height = 0"

    .line 532
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    :cond_3d
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    if-gtz v0, :cond_46

    const-string v0, "onItemClick-mIndicatorWidth <= 0"

    .line 535
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 537
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-nez v0, :cond_53

    const-string v0, "onItemClick-mIndicator.getWidth() == 0"

    .line 538
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    :cond_53
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-nez v0, :cond_60

    const-string v0, "onItemClick-mIndicator.getHeight() == 0"

    .line 541
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    :cond_60
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_7e

    .line 544
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onItemClick-mIndicator.getVisibility() != View.VISIBLE,mFirstLayout:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mFirstLayout:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 547
    :cond_7e
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_c3

    .line 548
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget v3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    mul-int/2addr v1, v3

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setX(F)V

    .line 549
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 550
    iget p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    .line 551
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p2, :cond_b6

    .line 552
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 553
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    invoke-virtual {p2, v0, v2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    .line 554
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 556
    :cond_b6
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    if-eqz p2, :cond_176

    .line 557
    iget v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-boolean p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isUserClick:Z

    invoke-interface {p2, v0, p1}, Lcom/hozonauto/widget/tablayout/HzPageChangeListener;->onPageSelected(IZ)V

    goto/16 :goto_176

    .line 560
    :cond_c3
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_ca

    .line 561
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_ca
    const/4 v0, 0x2

    new-array v3, v0, [F

    .line 563
    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getX()F

    move-result v4

    aput v4, v3, v2

    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v4}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v4

    iget v5, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget v6, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    mul-int/2addr v5, v6

    add-int/2addr v4, v5

    int-to-float v4, v4

    const/4 v5, 0x1

    aput v4, v3, v5

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    if-ne p2, v1, :cond_ef

    .line 564
    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mAnimStyle:I

    :cond_ef
    if-eqz p2, :cond_fc

    if-ne p2, v0, :cond_f4

    goto :goto_fc

    .line 569
    :cond_f4
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    goto :goto_103

    .line 567
    :cond_fc
    :goto_fc
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0x15e

    invoke-virtual {v1, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 571
    :goto_103
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v3, Landroid/view/animation/OvershootInterpolator;

    const v4, 0x3f4ccccd    # 0.8f

    invoke-direct {v3, v4}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 572
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$4;

    invoke-direct {v3, p0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$4;-><init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 579
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;

    invoke-direct {v3, p0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$5;-><init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 587
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    if-eq p2, v5, :cond_168

    if-ne p2, v0, :cond_12e

    goto :goto_168

    :cond_12e
    if-nez p2, :cond_172

    .line 604
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p2, :cond_147

    .line 605
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 606
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    invoke-virtual {p2, v0, v2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    .line 607
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 609
    :cond_147
    iget-boolean p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mDelayed:Z

    const/16 v0, 0x100

    if-eqz p2, :cond_15e

    .line 610
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mHandler:Landroid/os/Handler;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 611
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mHandler:Landroid/os/Handler;

    invoke-virtual {p2, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_172

    .line 613
    :cond_15e
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mHandler:Landroid/os/Handler;

    invoke-static {p2, v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    goto :goto_172

    .line 589
    :cond_168
    :goto_168
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$6;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$6;-><init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 616
    :cond_172
    :goto_172
    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    :cond_176
    :goto_176
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "changed",
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation

    .line 290
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    const-string p1, "HzFixedTabLayout"

    const-string p2, "onLayout"

    .line 291
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iget-boolean p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mFirstLayout:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_4b

    .line 293
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    iget p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    invoke-virtual {p1, p3}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->selectedChange(I)V

    .line 294
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {p3}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result p3

    iget p4, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    iget p5, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    mul-int/2addr p4, p5

    add-int/2addr p3, p4

    int-to-float p3, p3

    invoke-virtual {p1, p3}, Landroid/view/View;->setX(F)V

    .line 295
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p1, :cond_3f

    .line 296
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 297
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    invoke-virtual {p1, p3, p2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    .line 298
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 300
    :cond_3f
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    if-eqz p1, :cond_4b

    .line 301
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$1;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$1;-><init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)V

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 309
    :cond_4b
    iput-boolean p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mFirstLayout:Z

    .line 311
    new-instance p1, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzFixedTabLayout$0lkj-Hn1qGK3U3auCU02g70cckU;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzFixedTabLayout$0lkj-Hn1qGK3U3auCU02g70cckU;-><init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)V

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onMeasure(II)V
    .registers 9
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

    .line 198
    invoke-virtual {p0, p1, p2}, Landroid/widget/FrameLayout;->measureChildren(II)V

    .line 199
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$400(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result p2

    const/4 v0, 0x0

    move v1, v0

    .line 200
    :goto_b
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemCount()I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    if-ge v1, v2, :cond_51

    .line 201
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v2, v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v2

    .line 202
    iget-object v5, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v5, v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemViewType(I)I

    move-result v5

    if-eqz v5, :cond_42

    if-eq v5, v4, :cond_35

    if-eq v5, v3, :cond_28

    goto :goto_4e

    .line 212
    :cond_28
    check-cast v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;

    .line 213
    iget-object v2, v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v2

    invoke-direct {p0, p2, v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->updateLayoutHeight(II)I

    move-result p2

    goto :goto_4e

    .line 208
    :cond_35
    check-cast v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageAndTextHolder;

    .line 209
    iget-object v2, v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v2

    invoke-direct {p0, p2, v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->updateLayoutHeight(II)I

    move-result p2

    goto :goto_4e

    .line 204
    :cond_42
    check-cast v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzTextHolder;

    .line 205
    iget-object v2, v2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v2

    invoke-direct {p0, p2, v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->updateLayoutHeight(II)I

    move-result p2

    :goto_4e
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 218
    :cond_51
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1, p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$502(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;I)I

    .line 220
    :goto_56
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemCount()I

    move-result p2

    if-ge v0, p2, :cond_be

    .line 221
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {p2, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p2

    .line 222
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemViewType(I)I

    move-result v1

    if-eqz v1, :cond_a3

    if-eq v1, v4, :cond_8a

    if-eq v1, v3, :cond_71

    goto :goto_bb

    .line 232
    :cond_71
    check-cast p2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;

    .line 233
    iget-object p2, p2, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$500(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v2

    mul-int/2addr v2, v4

    sub-int/2addr v1, v2

    iput v1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_bb

    .line 228
    :cond_8a
    check-cast p2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageAndTextHolder;

    .line 229
    iget-object p2, p2, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$500(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v2

    mul-int/2addr v2, v4

    sub-int/2addr v1, v2

    iput v1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_bb

    .line 224
    :cond_a3
    check-cast p2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzTextHolder;

    .line 225
    iget-object p2, p2, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$500(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v2

    mul-int/2addr v2, v4

    sub-int/2addr v1, v2

    iput v1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    :goto_bb
    add-int/lit8 v0, v0, 0x1

    goto :goto_56

    .line 238
    :cond_be
    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->minWidth:I

    const/4 v0, -0x1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne p2, v0, :cond_d8

    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->maxWidth:I

    if-eq p2, v0, :cond_ca

    goto :goto_d8

    .line 241
    :cond_ca
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$500(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result p2

    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    goto :goto_f1

    .line 239
    :cond_d8
    :goto_d8
    iget p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->minWidth:I

    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->maxWidth:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$500(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result p2

    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 244
    :goto_f1
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p1

    const-string p2, "HzFixedTabLayout"

    if-nez p1, :cond_100

    const-string p1, "onMeasure-mTabsContainer.getMeasuredWidth() = 0"

    .line 245
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    :cond_100
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_112

    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-nez p1, :cond_117

    :cond_112
    const-string p1, "onMeasure-mTabsContainer.getLayoutParams().width = 0"

    .line 248
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    :cond_117
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_129

    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-nez p1, :cond_12e

    :cond_129
    const-string p1, "onMeasure-mTabsContainer.getLayoutParams().height = 0"

    .line 251
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    :cond_12e
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_14c

    .line 254
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onMeasure-mIndicator.getVisibility() != View.VISIBLE,mFirstLayout:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mFirstLayout:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_14c
    return-void
.end method

.method public setCurrentPosition(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "curPosition"
        }
    .end annotation

    const/4 v0, -0x1

    .line 417
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->setCurrentPosition(II)V

    return-void
.end method

.method public setCurrentPosition(II)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "curPosition",
            "mAnimType"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p1, v0, :cond_11

    .line 422
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    .line 423
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {p2, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->selectedChange(I)V

    .line 424
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 427
    :cond_11
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 428
    iget-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mFirstLayout:Z

    if-eqz v0, :cond_1e

    .line 429
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    goto :goto_23

    .line 431
    :cond_1e
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setCurrentPosition(II)V

    :goto_23
    return-void
.end method

.method public setDelayed(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "delayed"
        }
    .end annotation

    .line 474
    iput-boolean p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mDelayed:Z

    return-void
.end method

.method public setEnabled(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 437
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    .line 439
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    const/4 v0, 0x0

    .line 440
    :goto_9
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1f

    .line 441
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 443
    invoke-virtual {v1, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->setEnabled(Z)V

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_1f
    return-void
.end method

.method public setHzPageChangeListener(Lcom/hozonauto/widget/tablayout/HzPageChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mHzPageChangeListener"
        }
    .end annotation

    .line 363
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    return-void
.end method

.method public setPreClickChangeListener(Lcom/hozonauto/widget/tablayout/HzPreClickChangeListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mPreClickChangeListener"
        }
    .end annotation

    .line 367
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setPreClickChangeListener(Lcom/hozonauto/widget/tablayout/HzPreClickChangeListener;)V

    return-void
.end method

.method public setTabBackgroundRes(I)V
    .registers 3
    .param p1    # I
        .annotation build Landroidx/annotation/AnyRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 465
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->tabBackgroundRes:I

    .line 466
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->setBackgroundRes(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    .line 467
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-virtual {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getLayoutDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setTabs(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tabs"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
            ">;)V"
        }
    .end annotation

    .line 331
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$800(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    if-gt v0, v1, :cond_c4

    .line 334
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 335
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 336
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 p1, 0x0

    .line 337
    :goto_1c
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemCount()I

    move-result v0

    if-ge p1, v0, :cond_34

    .line 338
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v1, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1c

    .line 340
    :cond_34
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemCount()I

    move-result p1

    if-lez p1, :cond_c3

    .line 343
    iget p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->minWidth:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_54

    .line 344
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    :goto_50
    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    goto :goto_92

    .line 345
    :cond_54
    iget p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->maxWidth:I

    if-eq p1, v0, :cond_68

    .line 346
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    goto :goto_50

    .line 348
    :cond_68
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_8c

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez p1, :cond_8c

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    goto :goto_50

    :cond_8c
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p1

    .line 350
    :goto_92
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    invoke-virtual {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemCount()I

    move-result v0

    div-int/2addr p1, v0

    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    .line 351
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 352
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;

    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->selectedChange(I)V

    .line 353
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mCurPosition:I

    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicatorWidth:I

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setX(F)V

    .line 354
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_c3
    return-void

    .line 332
    :cond_c4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tabs can not  more than "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$800(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "viewPager"
        }
    .end annotation

    if-eqz p1, :cond_17

    .line 404
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 407
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 408
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 409
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void

    .line 405
    :cond_17
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ViewPager or ViewPager adapter can not be NULL !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 190
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/16 v0, 0x8

    return-void
.end method
