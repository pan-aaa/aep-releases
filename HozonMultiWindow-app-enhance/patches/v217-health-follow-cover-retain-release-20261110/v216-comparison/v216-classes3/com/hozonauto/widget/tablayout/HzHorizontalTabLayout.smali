.class public Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;
.super Landroid/widget/HorizontalScrollView;
.source "HzHorizontalTabLayout.java"

# interfaces
.implements Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;,
        Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;,
        Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/HorizontalScrollView;",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener<",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
        ">;",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
        ">;"
    }
.end annotation


# instance fields
.field animator:Landroid/animation/ValueAnimator;

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private mAlign:I

.field private mAnimStyle:I

.field private mContentDescription:Ljava/lang/String;

.field private mCurPosition:I

.field private mDivider:Landroid/view/View;

.field private mDividerOut:Z

.field private mDividerVisibility:Z

.field private mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

.field private final mIndicator:Landroid/widget/FrameLayout;

.field private mIndicatorVisibility:Z

.field private mItemPaddingSize:I

.field private final mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field private mRootLayout:Landroid/widget/FrameLayout;

.field private final mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

.field private final mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

.field private final mTabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final mTabsContainer:Landroid/widget/LinearLayout;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field pLocation:[I

.field viewLocation:[I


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

    .line 94
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 98
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 14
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

    .line 102
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 58
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    .line 60
    new-instance p3, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-direct {p3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;-><init>()V

    const v0, 0x7fffffff

    .line 61
    invoke-virtual {p3, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setMaxTabCount(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    const v0, 0x106000d

    .line 62
    invoke-virtual {p3, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setBackground(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 63
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->build(Landroid/content/Context;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 64
    new-instance p3, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    invoke-direct {p3, v0, v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;-><init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;Ljava/util/List;)V

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    const/4 p3, 0x0

    .line 65
    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    const/4 p3, -0x1

    .line 67
    iput p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    const-string v0, ""

    .line 69
    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mContentDescription:Ljava/lang/String;

    .line 86
    iput p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mAlign:I

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 346
    iput-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->pLocation:[I

    new-array v1, v0, [I

    .line 347
    iput-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->viewLocation:[I

    .line 420
    new-instance v1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$1;-><init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)V

    iput-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    .line 103
    new-instance v1, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 104
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->obtainAttributes(Landroid/util/AttributeSet;)V

    .line 105
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->initTabParams()V

    const/4 p2, 0x1

    .line 106
    invoke-virtual {p0, p2}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    const/4 p2, 0x0

    .line 107
    invoke-virtual {p0, p2}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 108
    invoke-virtual {p0, p2}, Landroid/widget/HorizontalScrollView;->setClipChildren(Z)V

    .line 109
    invoke-virtual {p0, v0}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 110
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    .line 111
    invoke-virtual {v1, p2}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 112
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, p2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 113
    new-instance v1, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v1, p3, p3}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    .line 114
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$100(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v4}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v4

    iget-object v5, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v5}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$100(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v5

    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/widget/HorizontalScrollView;->setPadding(IIII)V

    .line 115
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v4}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v4

    iget-object v5, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v5}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$200(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v5

    iget-object v6, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v6}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 116
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v2, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    iget-boolean v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerVisibility:Z

    const/16 v2, 0x50

    const/high16 v3, 0x3fc00000    # 1.5f

    const/4 v4, -0x2

    const/16 v5, 0x11

    const/4 v6, 0x5

    const/4 v7, 0x3

    if-eqz v1, :cond_113

    .line 120
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    .line 121
    iget-object v8, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v8}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getDividerDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v3}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v8

    invoke-direct {v1, v4, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 124
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 125
    iget-boolean v8, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerOut:Z

    if-nez v8, :cond_fe

    .line 126
    iget-object v8, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v8}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getItemPaddingHorizontal()I

    move-result v8

    iget-object v9, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v9}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getItemPaddingHorizontal()I

    move-result v9

    invoke-virtual {v1, v8, p2, v9, p2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 128
    :cond_fe
    iget v8, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mAlign:I

    if-eqz v8, :cond_10a

    if-eq v8, v0, :cond_107

    .line 136
    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_10c

    .line 133
    :cond_107
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_10c

    .line 130
    :cond_10a
    iput v7, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 139
    :goto_10c
    iget-object v8, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v9, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    invoke-virtual {v8, v9, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    :cond_113
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    .line 144
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 146
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 147
    iget v4, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mAlign:I

    if-eqz v4, :cond_138

    if-eq v4, v0, :cond_130

    .line 159
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 160
    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_13f

    .line 154
    :cond_130
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 155
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_13f

    .line 149
    :cond_138
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 150
    iput v7, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 163
    :goto_13f
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    .line 167
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getBaseIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 168
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 169
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getVerticalIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 170
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v3}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v3

    invoke-direct {v1, p3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 171
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 172
    iget-object p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {p3, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_24:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-direct {p3, p2, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 176
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mRootLayout:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    iget-boolean p3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicatorVisibility:Z

    if-eqz p3, :cond_191

    goto :goto_193

    :cond_191
    const/16 p2, 0x8

    :goto_193
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 179
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {p2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result p2

    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 181
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {p1, p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setOnItemClickListener(Lcom/hozonauto/widget/tablayout/HzTabAdapter$OnItemClickListener;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/FrameLayout;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)I
    .registers 1

    .line 51
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    return p0
.end method

.method static synthetic access$1102(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;I)I
    .registers 2

    .line 51
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    return p1
.end method

.method static synthetic access$1200(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)I
    .registers 1

    .line 51
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getCurrentPaddingSize()I

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)I
    .registers 1

    .line 51
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getViewOffsetSize()I

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroid/widget/LinearLayout;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzPageChangeListener;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    return-object p0
.end method

.method static synthetic access$800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)Landroidx/viewpager/widget/ViewPager;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method private getCurrentPaddingSize()I
    .registers 2

    .line 343
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mItemPaddingSize:I

    if-ltz v0, :cond_5

    goto :goto_b

    :cond_5
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$700(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v0

    :goto_b
    return v0
.end method

.method private getViewOffsetSize()I
    .registers 4

    .line 351
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->pLocation:[I

    invoke-virtual {p0, v0}, Landroid/widget/HorizontalScrollView;->getLocationOnScreen([I)V

    .line 352
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->viewLocation:[I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 353
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->viewLocation:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->pLocation:[I

    aget v2, v2, v1

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private initTabParams()V
    .registers 5

    .line 210
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 229
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    sget v2, Lcom/hozon/R$dimen;->px_24:I

    .line 230
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setLayoutHeight(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    const/4 v2, 0x0

    .line 231
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setLayoutMarginHorizontal(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 232
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setLayoutMarginVertical(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 233
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setLayoutPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 234
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setLayoutPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 235
    iget v3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mItemPaddingSize:I

    if-ltz v3, :cond_21

    goto :goto_27

    :cond_21
    sget v3, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    :goto_27
    invoke-virtual {v1, v3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setItemPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 236
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setItemPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 237
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setLayoutCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 238
    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setItemCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    const/4 v0, -0x1

    .line 239
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setItemHeight(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    const/4 v0, -0x2

    .line 240
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setItemWidth(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->neutral_color_text_caption:I

    .line 241
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setTextUnEnabled(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->neutral_color_text_primary:I

    .line 242
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setTextSelected(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    sget v0, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    .line 243
    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->setTextUnSelected(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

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

    .line 274
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Lcom/hozon/R$styleable;->HzTabLayout:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 275
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_position:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    .line 276
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_animStyle:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mAnimStyle:I

    .line 277
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_divider_visibility:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerVisibility:Z

    .line 278
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_indicator_visibility:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicatorVisibility:Z

    .line 279
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_item_horizontal_padding:I

    const/4 v2, -0x1

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mItemPaddingSize:I

    .line 280
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_49

    .line 281
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mContentDescription:Ljava/lang/String;

    .line 283
    :cond_49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mContentDescription:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "$HozonWidget_HzHorizontalTabLayout"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/HorizontalScrollView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 285
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_divider_out:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerOut:Z

    .line 286
    sget v0, Lcom/hozon/R$styleable;->HzTabLayout_hz_tab_align:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mAlign:I

    .line 287
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public getCurrentPosition()I
    .registers 2

    .line 390
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    return v0
.end method

.method public getTabs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation

    .line 357
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    return-object v0
.end method

.method public synthetic lambda$onConfigurationChanged$4$HzHorizontalTabLayout(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V
    .registers 4

    .line 701
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getCurrentPaddingSize()I

    move-result v1

    add-int/2addr p1, v1

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getViewOffsetSize()I

    move-result v1

    add-int/2addr p1, v1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setX(F)V

    .line 702
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    return-void
.end method

.method public synthetic lambda$onConfigurationChanged$5$HzHorizontalTabLayout()V
    .registers 6

    .line 685
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    if-eqz v0, :cond_43

    .line 686
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 687
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v1

    .line 688
    iget-boolean v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerOut:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_17

    move v2, v3

    goto :goto_1d

    :cond_17
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getItemPaddingHorizontal()I

    move-result v2

    :goto_1d
    iget-boolean v4, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerOut:Z

    if-eqz v4, :cond_23

    move v4, v3

    goto :goto_29

    :cond_23
    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v4}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getItemPaddingHorizontal()I

    move-result v4

    :goto_29
    invoke-virtual {v0, v2, v3, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 689
    iget-boolean v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerOut:Z

    if-nez v2, :cond_3c

    .line 690
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getItemPaddingHorizontal()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    goto :goto_3e

    .line 692
    :cond_3c
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 694
    :goto_3e
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    :cond_43
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_70

    .line 697
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v0

    if-eqz v0, :cond_70

    .line 699
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget-object v2, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getCurrentPaddingSize()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 700
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    new-instance v2, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$YTo_OEdI6buFbY_p369jumV62Mo;

    invoke-direct {v2, p0, v0}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$YTo_OEdI6buFbY_p369jumV62Mo;-><init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    :cond_70
    return-void
.end method

.method public synthetic lambda$onItemClick$3$HzHorizontalTabLayout(FFIILandroid/animation/ValueAnimator;)V
    .registers 7

    .line 615
    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Float;

    invoke-virtual {p5}, Ljava/lang/Float;->floatValue()F

    move-result p5

    .line 616
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    mul-float/2addr p2, p5

    add-float/2addr p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setX(F)V

    .line 617
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    int-to-float p2, p3

    int-to-float p3, p4

    mul-float/2addr p3, p5

    add-float/2addr p2, p3

    float-to-int p2, p2

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 618
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    return-void
.end method

.method public synthetic lambda$setCurrentPosition$2$HzHorizontalTabLayout(II)V
    .registers 4

    .line 398
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setCurrentPosition(II)V

    return-void
.end method

.method public synthetic lambda$setDividerOut$0$HzHorizontalTabLayout()V
    .registers 5

    .line 194
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v0

    .line 195
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v2

    const/4 v3, -0x2

    invoke-direct {v1, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x51

    .line 196
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 197
    iget-boolean v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerOut:Z

    if-nez v2, :cond_26

    .line 198
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getItemPaddingHorizontal()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    goto :goto_28

    .line 200
    :cond_26
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 202
    :goto_28
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->postInvalidate()V

    .line 204
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->requestLayout()V

    return-void
.end method

.method public synthetic lambda$setTabs$1$HzHorizontalTabLayout()V
    .registers 5

    .line 304
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getMeasuredWidth()I

    move-result v0

    .line 305
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v1

    if-ge v1, v0, :cond_15

    .line 308
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 309
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 310
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->postInvalidate()V

    .line 312
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    if-eqz v0, :cond_40

    .line 313
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v3}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x51

    .line 314
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 316
    iget-boolean v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerOut:Z

    if-nez v2, :cond_39

    .line 317
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getItemPaddingHorizontal()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    goto :goto_3b

    .line 319
    :cond_39
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 321
    :goto_3b
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    :cond_40
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_98

    .line 325
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getBaseIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 326
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getVerticalIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 327
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getCurrentPaddingSize()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 328
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getCurrentPaddingSize()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setX(F)V

    .line 329
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 331
    :cond_98
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setCurrentPosition(I)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 653
    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->onAttachedToWindow()V

    .line 654
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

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

    .line 659
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 660
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " data:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_29

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    goto :goto_2b

    :cond_29
    const-string v1, ""

    :goto_2b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HzHorizontalTabLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_90

    .line 662
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    move v0, v2

    .line 663
    :goto_51
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_67

    .line 664
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    if-eqz v1, :cond_64

    .line 666
    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->themeChanged()V

    :cond_64
    add-int/lit8 v0, v0, 0x1

    goto :goto_51

    .line 669
    :cond_67
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_83

    .line 670
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getBaseIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 671
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getVerticalIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 673
    :cond_83
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    if-eqz v0, :cond_90

    .line 674
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getDividerDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 677
    :cond_90
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_b6

    .line 678
    :goto_98
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_ae

    .line 679
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {p1, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object p1

    if-eqz p1, :cond_ab

    .line 681
    invoke-virtual {p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->onFontScaleChanged()V

    :cond_ab
    add-int/lit8 v2, v2, 0x1

    goto :goto_98

    .line 684
    :cond_ae
    new-instance p1, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$Nw076X3PKx5uKbqO_lv9pzq-Z3Q;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$Nw076X3PKx5uKbqO_lv9pzq-Z3Q;-><init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)V

    invoke-virtual {p0, p1}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_b6
    return-void
.end method

.method public onItemClick(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
    .registers 14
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
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;",
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
            ">;I)V"
        }
    .end annotation

    .line 531
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v0

    .line 533
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v2

    const/4 v3, 0x1

    if-le v1, v2, :cond_69

    .line 535
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 536
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_5e

    .line 538
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    .line 539
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v3

    if-ne v1, v2, :cond_d9

    .line 541
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto/16 :goto_d7

    .line 545
    :cond_5e
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_d7

    .line 549
    :cond_69
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_cd

    .line 551
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v2

    if-le v1, v2, :cond_d9

    .line 553
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 554
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    add-int/2addr v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v3

    if-ne v1, v2, :cond_d9

    .line 556
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_d7

    .line 561
    :cond_cd
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingRight()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    :goto_d7
    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 566
    :cond_d9
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    if-gez v1, :cond_129

    .line 568
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 569
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-lez v1, :cond_11e

    .line 571
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    sub-int/2addr v1, v3

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    .line 572
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    sub-int/2addr v1, v3

    if-nez v1, :cond_180

    .line 574
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_17e

    .line 578
    :cond_11e
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_17e

    .line 582
    :cond_129
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-lez v1, :cond_174

    .line 584
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    sub-int/2addr v1, v3

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    add-int/2addr v1, v2

    if-gez v1, :cond_180

    .line 586
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    .line 587
    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    sub-int/2addr v1, v3

    if-nez v1, :cond_180

    .line 589
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    goto :goto_17e

    .line 595
    :cond_174
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    :goto_17e
    add-int/2addr v1, v2

    sub-int/2addr v0, v1

    .line 598
    :cond_180
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    .line 599
    invoke-virtual {p0, v0, v1}, Landroid/widget/HorizontalScrollView;->smoothScrollBy(II)V

    .line 601
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getX()F

    move-result v6

    .line 602
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    invoke-virtual {v0, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getCurrentPaddingSize()I

    move-result v2

    add-int/2addr v0, v2

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getViewOffsetSize()I

    move-result v2

    add-int/2addr v0, v2

    int-to-float v0, v0

    sub-float v7, v0, v6

    .line 603
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    invoke-virtual {v0, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getCurrentPaddingSize()I

    move-result v2

    const/4 v10, 0x2

    mul-int/2addr v2, v10

    sub-int v8, v0, v2

    .line 604
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    invoke-virtual {v0, v2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->getCurrentPaddingSize()I

    move-result v2

    mul-int/2addr v2, v10

    sub-int/2addr v0, v2

    sub-int v9, v0, v8

    new-array v0, v10, [F

    .line 606
    fill-array-data v0, :array_258

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->animator:Landroid/animation/ValueAnimator;

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1e6

    .line 607
    iget p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mAnimStyle:I

    :cond_1e6
    if-eqz p2, :cond_1f3

    if-ne p2, v10, :cond_1eb

    goto :goto_1f3

    .line 611
    :cond_1eb
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    goto :goto_1fa

    .line 609
    :cond_1f3
    :goto_1f3
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x15e

    invoke-virtual {v0, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 613
    :goto_1fa
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v2, Landroid/view/animation/OvershootInterpolator;

    const v4, 0x3f4ccccd    # 0.8f

    invoke-direct {v2, v4}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 614
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;

    move-object v4, v2

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;-><init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;FFII)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 620
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    iget v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    if-eq v0, v2, :cond_21e

    .line 621
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_21e
    if-eq p2, v3, :cond_248

    if-ne p2, v10, :cond_223

    goto :goto_248

    :cond_223
    if-nez p2, :cond_252

    .line 639
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p2, :cond_23c

    .line 640
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 641
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    invoke-virtual {p2, v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    .line 642
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 644
    :cond_23c
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    if-eqz p2, :cond_252

    .line 645
    iget v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-boolean v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isUserClick:Z

    invoke-interface {p2, v0, v1}, Lcom/hozonauto/widget/tablayout/HzPageChangeListener;->onPageSelected(IZ)V

    goto :goto_252

    .line 624
    :cond_248
    :goto_248
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->animator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$2;-><init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 648
    :cond_252
    :goto_252
    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mCurPosition:I

    return-void

    nop

    :array_258
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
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
            "l",
            "t",
            "r",
            "b"
        }
    .end annotation

    .line 270
    invoke-super/range {p0 .. p5}, Landroid/widget/HorizontalScrollView;->onLayout(ZIIII)V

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

    .line 265
    iget-object p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {p2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$500(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/HorizontalScrollView;->onMeasure(II)V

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

    .line 394
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->setCurrentPosition(II)V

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

    .line 398
    new-instance v0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$UumUnL-qoB6CbEjEujcQUKQIRTU;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$UumUnL-qoB6CbEjEujcQUKQIRTU;-><init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;II)V

    invoke-virtual {p0, v0}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setDividerOut(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "out"
        }
    .end annotation

    .line 191
    iput-boolean p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDividerOut:Z

    .line 192
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mDivider:Landroid/view/View;

    if-eqz p1, :cond_e

    .line 193
    new-instance p1, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$H_EhoyUpLxoeesQtPEO28qaanmM;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$H_EhoyUpLxoeesQtPEO28qaanmM;-><init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)V

    invoke-virtual {p0, p1}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_e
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

    .line 403
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->setEnabled(Z)V

    .line 404
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mIndicator:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    const/4 v0, 0x0

    .line 405
    :goto_9
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1f

    .line 406
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->getViewHolder(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 408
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

    .line 361
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mHzPageChangeListener:Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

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

    .line 365
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->setPreClickChangeListener(Lcom/hozonauto/widget/tablayout/HzPreClickChangeListener;)V

    return-void
.end method

.method public setTabs(Ljava/util/List;)V
    .registers 4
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
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
            ">;)V"
        }
    .end annotation

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTabs start:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HzHorizontalTabLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$600(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    if-gt v0, v1, :cond_53

    .line 296
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 297
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 298
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 p1, 0x0

    .line 299
    :goto_32
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemCount()I

    move-result v0

    if-ge p1, v0, :cond_4a

    .line 300
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabAdapter:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;

    invoke-virtual {v1, p1}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->instantiateItem(I)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_32

    .line 303
    :cond_4a
    new-instance p1, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$H7bm7HRObUJGLwm09Xx8F3SwkMw;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$H7bm7HRObUJGLwm09Xx8F3SwkMw;-><init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;)V

    invoke-virtual {p0, p1}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 294
    :cond_53
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tabs can not  more than "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mTabParams:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$600(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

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

    .line 380
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 383
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 384
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 385
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void

    .line 381
    :cond_17
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ViewPager or ViewPager adapter can not be NULL !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
