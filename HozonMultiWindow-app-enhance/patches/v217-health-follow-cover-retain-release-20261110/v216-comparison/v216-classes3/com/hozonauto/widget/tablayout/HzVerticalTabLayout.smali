.class public Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;
.super Landroid/widget/ScrollView;
.source "HzVerticalTabLayout.java"

# interfaces
.implements Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabTitleInfoImpl;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabImageAndTextItem;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabTextItem;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabTitleImageAndTextItem;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabTitleTextItem;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ScrollView;",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener<",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
        ">;",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
        ">;"
    }
.end annotation


# instance fields
.field animator:Landroid/animation/ValueAnimator;

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field deleteY:I

.field private downY:I

.field private hasClose:Z

.field private isDragOver:Z

.field private mAnimStyle:I

.field private mCloseHeight:I

.field private mContentDescription:Ljava/lang/String;

.field private mCurPosition:I

.field private mFirstLayout:Z

.field private mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

.field private final mIndicator:Landroid/view/View;

.field private mIndicatorHeight:I

.field private final mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field private mPageCloseListener:Lcom/hozonauto/widget/tablayout/HzPageCloseListener;

.field private final mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

.field private final mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

.field private final mTabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final mTabsContainer:Landroid/widget/LinearLayout;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field uri:Landroid/net/Uri;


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

    .line 83
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 87
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 13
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

    .line 91
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 62
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    .line 64
    new-instance p3, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-direct {p3}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;-><init>()V

    const v0, 0x7fffffff

    .line 65
    invoke-virtual {p3, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setMaxTabCount(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    const v0, 0x106000d

    .line 66
    invoke-virtual {p3, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setBackground(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    .line 67
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->build(Landroid/content/Context;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    .line 68
    new-instance p3, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-direct {p3, v0, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;-><init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;Ljava/util/List;)V

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    const/4 p3, 0x1

    .line 74
    iput-boolean p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mFirstLayout:Z

    const-string v0, ""

    .line 77
    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mContentDescription:Ljava/lang/String;

    const/high16 v0, 0x42a80000    # 84.0f

    .line 78
    invoke-static {v0}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCloseHeight:I

    const/4 v0, 0x0

    .line 367
    iput-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->isDragOver:Z

    const/4 v1, -0x1

    .line 419
    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->deleteY:I

    const-string v2, "content://com.hozonauto.splitMode/item"

    .line 445
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->uri:Landroid/net/Uri;

    .line 459
    new-instance v2, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;

    invoke-direct {v2, p0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$2;-><init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)V

    iput-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    .line 92
    new-instance v2, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 v2, 0x0

    .line 93
    invoke-virtual {p0, p3, v2}, Landroid/widget/ScrollView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 94
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->obtainAttributes(Landroid/util/AttributeSet;)V

    .line 95
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->initTabParams()V

    .line 96
    invoke-virtual {p0, p3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 97
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 98
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->setClipChildren(Z)V

    const/4 p2, 0x2

    .line 99
    invoke-virtual {p0, p2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 100
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 101
    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 102
    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 103
    new-instance v3, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v1, v4}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    .line 104
    iget-object v5, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v5}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v5

    iget-object v6, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v6}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$100(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v6

    iget-object v7, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v7}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v7

    iget-object v8, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v8}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$100(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v8

    invoke-virtual {p0, v5, v6, v7, v8}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 105
    iget-object v5, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v5}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v5

    iget-object v6, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v6}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v6

    iget-object v7, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v7}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v7

    iget-object v8, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v8}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v8

    invoke-virtual {p2, v5, v6, v7, v8}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 106
    invoke-super {p0, p2, v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 108
    iget-boolean v3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->hasClose:Z

    const/16 v5, 0x30

    if-eqz v3, :cond_f7

    .line 109
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v6, Lcom/hozon/R$dimen;->px_88:I

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 110
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget v6, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCloseHeight:I

    invoke-direct {v3, v1, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 111
    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 112
    sget v6, Lcom/hozon/R$layout;->hz_tab_vertical_top:I

    invoke-static {p1, v6, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 113
    sget v6, Lcom/hozon/R$id;->tabCloseIcon:I

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 114
    new-instance v7, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzVerticalTabLayout$x2mYzBN2sydiLqpvITGJ3hl0h18;

    invoke-direct {v7, p0}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzVerticalTabLayout$x2mYzBN2sydiLqpvITGJ3hl0h18;-><init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    invoke-virtual {p2, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_f9

    .line 121
    :cond_f7
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCloseHeight:I

    .line 124
    :goto_f9
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    .line 125
    iget-object v3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-virtual {v3}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->getVerticalIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 126
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 127
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCloseHeight:I

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 128
    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 129
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p2, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    .line 132
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 133
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p3, 0x31

    .line 134
    iput p3, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 135
    iget p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCloseHeight:I

    iput p3, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 136
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$400(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result p2

    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 140
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {p1, p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setOnItemClickListener(Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)I
    .registers 1

    .line 56
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCloseHeight:I

    return p0
.end method

.method static synthetic access$1200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Landroid/view/View;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)Landroid/view/View;
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getNextView(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)Landroid/view/View;
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getLastView(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)I
    .registers 1

    .line 56
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicatorHeight:I

    return p0
.end method

.method static synthetic access$1700(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Landroidx/viewpager/widget/ViewPager;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)I
    .registers 1

    .line 56
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    return p0
.end method

.method static synthetic access$702(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;I)I
    .registers 2

    .line 56
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    return p1
.end method

.method static synthetic access$800(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)Lcom/hozonauto/widget/tablayout/HzPageChangeListener;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    return-object p0
.end method

.method private addViewInternal(Landroid/view/View;)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "child"
        }
    .end annotation

    .line 1005
    instance-of v0, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabTitleTextItem;

    if-eqz v0, :cond_33

    .line 1006
    move-object v0, p1

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabTitleTextItem;

    .line 1007
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    new-instance v2, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabTitleInfoImpl;

    iget-object v3, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->text:Ljava/lang/String;

    iget v4, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    iget-object v5, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v5}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabTitleInfoImpl;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1008
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    .line 1009
    iget v0, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1010
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_d6

    .line 1011
    :cond_33
    instance-of v0, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabTitleImageAndTextItem;

    if-eqz v0, :cond_6a

    .line 1012
    move-object v0, p1

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabTitleImageAndTextItem;

    .line 1013
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    new-instance v8, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabTitleInfoImpl;

    iget-object v3, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->text:Ljava/lang/String;

    iget v4, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->selectedImage:I

    iget v5, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->unselectedImage:I

    iget v6, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    iget-object v7, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabTitleInfoImpl;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1014
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    .line 1015
    iget v0, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1016
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_d6

    .line 1017
    :cond_6a
    instance-of v0, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabTextItem;

    if-eqz v0, :cond_9e

    .line 1018
    move-object v0, p1

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabTextItem;

    .line 1019
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    new-instance v2, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget-object v3, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->text:Ljava/lang/String;

    iget-boolean v4, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->isEnabled:Z

    iget v5, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    iget-object v6, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;-><init>(Ljava/lang/String;ZILjava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1020
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    .line 1021
    iget v0, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1022
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_d6

    .line 1023
    :cond_9e
    instance-of v0, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabImageAndTextItem;

    if-eqz v0, :cond_f5

    .line 1024
    move-object v0, p1

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabImageAndTextItem;

    .line 1025
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    new-instance v9, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget-object v3, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->text:Ljava/lang/String;

    iget v4, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->selectedImage:I

    iget v5, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->unselectedImage:I

    iget-boolean v6, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->isEnabled:Z

    iget v7, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    iget-object v8, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;-><init>(Ljava/lang/String;IIZILjava/lang/String;)V

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1026
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    .line 1027
    iget v0, v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->visibility:I

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1028
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1032
    :goto_d6
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v0

    .line 1033
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;

    .line 1034
    iget-object v1, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->id:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setId(I)V

    .line 1035
    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$TabItem;->contentDescription:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    .line 1030
    :cond_f5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Only TabItem instances can be added to TabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private callOnItemView(FF)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation

    const/4 v0, 0x0

    .line 410
    :goto_1
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_24

    .line 411
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 412
    invoke-virtual {p0, v1, p1, p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->isTouchPointInView(Landroid/view/View;FF)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 413
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_24

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_24
    :goto_24
    return-void
.end method

.method private getLastView(I)Landroid/view/View;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 571
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 572
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_f

    return-object v0

    :cond_f
    if-nez p1, :cond_12

    return-object v0

    :cond_12
    add-int/lit8 p1, p1, -0x1

    .line 578
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getNextView(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private getNextView(I)Landroid/view/View;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 560
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 561
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_f

    return-object v0

    .line 564
    :cond_f
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_1a

    return-object v0

    :cond_1a
    add-int/lit8 p1, p1, 0x1

    .line 567
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getNextView(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private initTabParams()V
    .registers 5

    .line 147
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 148
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v2, Lcom/hozon/R$dimen;->px_102:I

    .line 149
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setLayoutWidth(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v2, Lcom/hozon/R$dimen;->px_4:I

    .line 150
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setLayoutMarginHorizontal(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    const/4 v2, 0x0

    .line 151
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setLayoutMarginVertical(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    .line 152
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setLayoutPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    .line 153
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setLayoutPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    .line 154
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setItemPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_12:I

    .line 156
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setItemPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_4:I

    .line 157
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setLayoutCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_2:I

    .line 158
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setItemCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v3, Lcom/hozon/R$dimen;->px_30:I

    .line 160
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setItemHeight(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    .line 161
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setIndicatorSpace(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->neutral_color_text_primary:I

    .line 162
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setTextSelected(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    .line 163
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setTextUnSelected(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->brand_color_on_brand_tertiary:I

    .line 164
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setTextUnEnabled(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->com_nav_text_headline_color:I

    .line 165
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->setTitleText(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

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

    .line 237
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Lcom/hozon/R$styleable;->HzTabLayout:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 238
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_position:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    .line 239
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_animStyle:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mAnimStyle:I

    .line 240
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_close:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->hasClose:Z

    .line 241
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_37

    .line 242
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mContentDescription:Ljava/lang/String;

    .line 244
    :cond_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mContentDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "$HozonWidget_HzVerticalTabLayout"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 245
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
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

    .line 986
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->addViewInternal(Landroid/view/View;)V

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

    .line 991
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->addViewInternal(Landroid/view/View;)V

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

    .line 1001
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->addViewInternal(Landroid/view/View;)V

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

    .line 996
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public getCurrentPosition()I
    .registers 2

    .line 315
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    return v0
.end method

.method public getTabs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation

    .line 282
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    return-object v0
.end method

.method public isTouchPointInView(Landroid/view/View;FF)Z
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "x",
            "y"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 426
    :cond_4
    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->deleteY:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_19

    .line 427
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->queryIsSrUp(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_15

    move v1, v0

    goto :goto_17

    :cond_15
    const/16 v1, 0x340

    :goto_17
    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->deleteY:I

    :cond_19
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 430
    invoke-virtual {p1, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 431
    aget v3, v1, v0

    const/4 v4, 0x1

    .line 432
    aget v1, v1, v4

    iget v5, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->deleteY:I

    sub-int/2addr v1, v5

    .line 433
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    add-int/2addr v5, v3

    .line 434
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    add-int/2addr p1, v1

    int-to-float v1, v1

    cmpl-float v1, p3, v1

    if-ltz v1, :cond_46

    int-to-float p1, p1

    cmpg-float p1, p3, p1

    if-gtz p1, :cond_46

    int-to-float p1, v3

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_46

    int-to-float p1, v5

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_46

    move v0, v4

    :cond_46
    if-eqz v0, :cond_4a

    .line 439
    iput v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->deleteY:I

    :cond_4a
    return v0
.end method

.method public synthetic lambda$new$0$HzVerticalTabLayout(Landroid/view/View;)V
    .registers 2

    .line 115
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mPageCloseListener:Lcom/hozonauto/widget/tablayout/HzPageCloseListener;

    if-eqz p1, :cond_7

    .line 116
    invoke-interface {p1}, Lcom/hozonauto/widget/tablayout/HzPageCloseListener;->onPageClose()V

    :cond_7
    return-void
.end method

.method public synthetic lambda$setTabs$1$HzVerticalTabLayout()V
    .registers 5

    .line 272
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getShowCount()I

    move-result v0

    if-lez v0, :cond_34

    .line 273
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$600(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicatorHeight:I

    .line 274
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicatorHeight:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 275
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCloseHeight:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    iget v3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicatorHeight:I

    mul-int/2addr v2, v3

    add-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setY(F)V

    .line 276
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_34
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 713
    invoke-super {p0}, Landroid/widget/ScrollView;->onAttachedToWindow()V

    .line 714
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAttachedToWindow:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HzVerticalTabLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 715
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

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

    .line 720
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " data:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_29

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    goto :goto_2b

    :cond_29
    const-string v1, ""

    :goto_2b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HzVerticalTabLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 723
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$400(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 724
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->getVerticalIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    move v0, v2

    .line 725
    :goto_5c
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_72

    .line 726
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    if-eqz v1, :cond_6f

    .line 728
    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->themeChanged()V

    :cond_6f
    add-int/lit8 v0, v0, 0x1

    goto :goto_5c

    .line 732
    :cond_72
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_90

    .line 733
    :goto_7a
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_90

    .line 734
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {p1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    if-eqz p1, :cond_8d

    .line 736
    invoke-virtual {p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->onFontScaleChanged()V

    :cond_8d
    add-int/lit8 v2, v2, 0x1

    goto :goto_7a

    :cond_90
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ev"
        }
    .end annotation

    .line 371
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    const/4 v2, 0x2

    if-eq v0, v2, :cond_d

    goto :goto_2f

    .line 378
    :cond_d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    .line 379
    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->downY:I

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v2, 0x14

    if-ge v0, v2, :cond_22

    .line 380
    iget-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->isDragOver:Z

    if-nez v0, :cond_2f

    return v1

    :cond_22
    const/4 v0, 0x1

    .line 384
    iput-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->isDragOver:Z

    goto :goto_2f

    .line 374
    :cond_26
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->downY:I

    .line 375
    iput-boolean v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->isDragOver:Z

    .line 388
    :cond_2f
    :goto_2f
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onItemClick(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
    .registers 11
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
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
            ">;I)V"
        }
    .end annotation

    .line 583
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    .line 584
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v2

    const/4 v3, 0x1

    if-le v1, v2, :cond_66

    .line 586
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 587
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_5b

    .line 589
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v1, v3

    invoke-direct {p0, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getNextView(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/2addr v0, v1

    .line 590
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v3

    if-ne v1, v2, :cond_d2

    .line 592
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_d0

    .line 596
    :cond_5b
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_d0

    .line 600
    :cond_66
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_c6

    .line 602
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v1, v3

    invoke-direct {p0, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getNextView(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_d2

    .line 604
    iget v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v0, v3

    invoke-direct {p0, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getNextView(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 605
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v3

    if-ne v1, v2, :cond_d2

    .line 607
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_d0

    .line 612
    :cond_c6
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    :goto_d0
    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 617
    :cond_d2
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    if-gez v1, :cond_120

    .line 619
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 620
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-lez v1, :cond_115

    sub-int/2addr v1, v3

    .line 622
    invoke-direct {p0, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getLastView(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 623
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    sub-int/2addr v1, v3

    if-nez v1, :cond_173

    .line 625
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_171

    .line 629
    :cond_115
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_171

    .line 633
    :cond_120
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-lez v1, :cond_167

    sub-int/2addr v1, v3

    .line 635
    invoke-direct {p0, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getLastView(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    if-gez v1, :cond_173

    .line 637
    iget v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    sub-int/2addr v0, v3

    invoke-direct {p0, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->getLastView(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 638
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    sub-int/2addr v1, v3

    if-nez v1, :cond_173

    .line 640
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_171

    .line 646
    :cond_167
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    :goto_171
    add-int/2addr v1, v2

    sub-int/2addr v0, v1

    .line 649
    :cond_173
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    .line 650
    invoke-virtual {p0, v1, v0}, Landroid/widget/ScrollView;->smoothScrollBy(II)V

    move v0, v1

    move v2, v0

    .line 653
    :goto_17e
    iget v4, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    const/16 v5, 0x8

    if-ge v0, v4, :cond_195

    .line 654
    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget v4, v4, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    if-ne v4, v5, :cond_192

    add-int/lit8 v2, v2, 0x1

    :cond_192
    add-int/lit8 v0, v0, 0x1

    goto :goto_17e

    :cond_195
    move v0, v1

    move v4, v0

    .line 658
    :goto_197
    iget v6, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-ge v0, v6, :cond_1ac

    .line 659
    iget-object v6, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget v6, v6, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    if-ne v6, v5, :cond_1a9

    add-int/lit8 v4, v4, 0x1

    :cond_1a9
    add-int/lit8 v0, v0, 0x1

    goto :goto_197

    :cond_1ac
    const/4 v0, 0x2

    new-array v5, v0, [F

    .line 663
    iget v7, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    sub-int/2addr v7, v2

    int-to-float v2, v7

    aput v2, v5, v1

    sub-int/2addr v6, v4

    int-to-float v2, v6

    aput v2, v5, v3

    invoke-static {v5}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->animator:Landroid/animation/ValueAnimator;

    const/4 v2, -0x1

    if-ne p2, v2, :cond_1c4

    .line 664
    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mAnimStyle:I

    :cond_1c4
    if-eqz p2, :cond_1d1

    if-ne p2, v0, :cond_1c9

    goto :goto_1d1

    .line 668
    :cond_1c9
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    goto :goto_1d8

    .line 666
    :cond_1d1
    :goto_1d1
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x15e

    invoke-virtual {v2, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 670
    :goto_1d8
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v4, Landroid/view/animation/OvershootInterpolator;

    const v5, 0x3f4ccccd    # 0.8f

    invoke-direct {v4, v5}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 671
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$3;

    invoke-direct {v4, p0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$3;-><init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 678
    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    iget v4, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-eq v2, v4, :cond_1fa

    .line 679
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    :cond_1fa
    if-eq p2, v3, :cond_1fe

    if-ne p2, v0, :cond_208

    .line 682
    :cond_1fe
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$4;

    invoke-direct {v2, p0, p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$4;-><init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_208
    if-nez p2, :cond_22c

    .line 699
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p2, :cond_221

    .line 700
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 701
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    invoke-virtual {p2, v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    .line 702
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 704
    :cond_221
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    if-eqz p2, :cond_22c

    .line 705
    iget v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-boolean v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isUserClick:Z

    invoke-interface {p2, v0, v1}, Lcom/hozonauto/widget/tablayout/HzPageChangeListener;->onPageSelected(IZ)V

    .line 708
    :cond_22c
    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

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

    .line 204
    invoke-super/range {p0 .. p5}, Landroid/widget/ScrollView;->onLayout(ZIIII)V

    .line 206
    iget-boolean p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mFirstLayout:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_47

    .line 207
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    iget p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    invoke-virtual {p1, p3}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->selectedChange(I)V

    .line 208
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    iget p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCloseHeight:I

    iget-object p4, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {p4}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result p4

    add-int/2addr p3, p4

    iget p4, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    iget p5, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicatorHeight:I

    mul-int/2addr p4, p5

    add-int/2addr p3, p4

    int-to-float p3, p3

    invoke-virtual {p1, p3}, Landroid/view/View;->setY(F)V

    .line 209
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p1, :cond_3b

    .line 210
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 211
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    invoke-virtual {p1, p3, p2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    .line 212
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 214
    :cond_3b
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    if-eqz p1, :cond_47

    .line 215
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$1;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$1;-><init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)V

    invoke-virtual {p0, p1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 224
    :cond_47
    iput-boolean p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mFirstLayout:Z

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4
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

    .line 170
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    .line 172
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    .line 173
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    if-ne p1, v0, :cond_18

    .line 175
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getMeasuredWidth()I

    move-result v0

    invoke-static {p1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$502(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;I)I

    .line 177
    :cond_18
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$500(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/widget/ScrollView;->setMeasuredDimension(II)V

    .line 179
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p1

    const-string p2, "HzVerticalTabLayout"

    if-nez p1, :cond_30

    const-string p1, "onMeasure-mTabsContainer.getMeasuredWidth() = 0"

    .line 180
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    :cond_30
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_42

    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-nez p1, :cond_47

    :cond_42
    const-string p1, "onMeasure-mTabsContainer.getLayoutParams().width = 0"

    .line 183
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    :cond_47
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_59

    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-nez p1, :cond_5e

    :cond_59
    const-string p1, "onMeasure-mTabsContainer.getLayoutParams().height = 0"

    .line 186
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    :cond_5e
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_7c

    .line 189
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onMeasure-mIndicator.getVisibility() != View.VISIBLE,mFirstLayout:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mFirstLayout:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    :cond_7c
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getShowCount()I

    move-result p1

    if-lez p1, :cond_a7

    .line 193
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {p1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$600(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicatorHeight:I

    .line 194
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicatorHeight:I

    if-eq p1, p2, :cond_a7

    .line 195
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicatorHeight:I

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 196
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_a7
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ev"
        }
    .end annotation

    .line 393
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3b

    .line 394
    :cond_e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    .line 395
    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->downY:I

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v2, 0x14

    if-ge v0, v2, :cond_39

    .line 396
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_33

    iget-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->isDragOver:Z

    if-nez v0, :cond_33

    .line 397
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->callOnItemView(FF)V

    .line 399
    :cond_33
    iget-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->isDragOver:Z

    if-nez v0, :cond_3b

    const/4 p1, 0x0

    return p1

    .line 403
    :cond_39
    iput-boolean v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->isDragOver:Z

    .line 406
    :cond_3b
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public queryIsSrUp(Landroid/content/Context;)Z
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const-string v0, "mode"

    .line 449
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    .line 450
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->uri:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 451
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_23

    const/4 v0, 0x0

    .line 452
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-nez v2, :cond_22

    goto :goto_23

    :cond_22
    move v1, v0

    .line 455
    :cond_23
    :goto_23
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return v1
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

    .line 319
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->setCurrentPosition(II)V

    return-void
.end method

.method public setCurrentPosition(II)V
    .registers 4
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

    .line 323
    iget-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mFirstLayout:Z

    if-eqz v0, :cond_7

    .line 324
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    goto :goto_c

    .line 326
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setCurrentPosition(II)V

    :goto_c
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

    .line 332
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->setEnabled(Z)V

    .line 334
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mIndicator:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    const/4 v0, 0x0

    .line 335
    :goto_9
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1f

    .line 336
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 338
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

    .line 286
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    return-void
.end method

.method public setHzPageCloseListener(Lcom/hozonauto/widget/tablayout/HzPageCloseListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hzPageCloseListener"
        }
    .end annotation

    .line 290
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mPageCloseListener:Lcom/hozonauto/widget/tablayout/HzPageCloseListener;

    return-void
.end method

.method public setTabs(Ljava/util/List;)V
    .registers 3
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
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 250
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->setTabs(Ljava/util/List;I)V

    return-void
.end method

.method public setTabs(Ljava/util/List;I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "tabs",
            "selectPos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
            ">;I)V"
        }
    .end annotation

    .line 254
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$900(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    if-gt v0, v1, :cond_83

    .line 257
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-gt p2, v0, :cond_60

    .line 260
    iput p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    .line 261
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    const/4 v0, 0x0

    iput-object v0, p2, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->mLastHolder:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    .line 262
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 263
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 264
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 p1, 0x0

    .line 265
    :goto_2b
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemCount()I

    move-result p2

    if-ge p1, p2, :cond_50

    .line 266
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    invoke-virtual {p2, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p2

    iget-object p2, p2, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    .line 267
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 268
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_2b

    .line 270
    :cond_50
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;

    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mCurPosition:I

    invoke-virtual {p1, p2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->selectedChange(I)V

    .line 271
    new-instance p1, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzVerticalTabLayout$Oq7gQdS-gVTW10ODupwpmJGsm60;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzVerticalTabLayout$Oq7gQdS-gVTW10ODupwpmJGsm60;-><init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;)V

    invoke-virtual {p0, p1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 258
    :cond_60
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "selectPos is invalid-->selectPos:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " tabSize:"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 255
    :cond_83
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "tabs can not  more than "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$900(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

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

    .line 305
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 308
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 309
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 310
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void

    .line 306
    :cond_17
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ViewPager or ViewPager adapter can not be NULL !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
