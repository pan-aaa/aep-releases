.class public Lcom/hozon/widget/Toggle;
.super Landroid/widget/FrameLayout;
.source "Toggle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;,
        Lcom/hozon/widget/Toggle$onItemSelectorListener;,
        Lcom/hozon/widget/Toggle$OnItemClickListener;
    }
.end annotation


# static fields
.field private static viewPagerSmoothScroll:Z = true


# instance fields
.field private final HORIZONTAL:I

.field private final NONE:I

.field private final TAG:Ljava/lang/String;

.field private final VERTICAL:I

.field private animationTime:I

.field private isBoundaryType:Z

.field private isUseDefaultWidth:Z

.field private mAdapterOrientation:I

.field private mAnimate:Landroid/view/ViewPropertyAnimator;

.field private mClickable:Z

.field private mContext:Landroid/content/Context;

.field private mEnabled:Z

.field private mFlRoot:Landroid/widget/FrameLayout;

.field private mForceNotify:Z

.field private mFrameLayout:Landroid/widget/FrameLayout;

.field private mHandler:Landroid/os/Handler;

.field private mIndicatorMoveX:I

.field public mIndicatorView:Landroid/widget/TextView;

.field private mIndicatorWidth:I

.field private mIsBold:Z

.field private mIsUserSetIndicatorWidth:Z

.field private mItemDrawableLeftSize:I

.field private mItemPaddingLeft:I

.field private mItemPaddingRight:I

.field private mItemRes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozon/bean/ToggleItem;",
            ">;"
        }
    .end annotation
.end field

.field private mItemSelectorListener:Lcom/hozon/widget/Toggle$onItemSelectorListener;

.field private mItemWidth:I

.field private mLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

.field public mLinearLayout:Landroid/widget/LinearLayout;

.field private mNoticeDelay:Z

.field private mOnClickListener:Landroid/view/View$OnClickListener;

.field public mOnItemClickListener:Lcom/hozon/widget/Toggle$OnItemClickListener;

.field private mPageChangeListener:Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;

.field private mPagerAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field private mSelectedPosition:I

.field private mSetupViewPagerImplicitly:Z

.field private mTabTextColors:Landroid/content/res/ColorStateList;

.field private mTextSize:F

.field private mToggleMaxWidth:I

.field private mToggleWidth:I

.field private mTranslationAnimator:Landroid/animation/ObjectAnimator;

.field private mViewPager:Landroidx/viewpager2/widget/ViewPager2;

.field private mWidthSelfAdaption:Z

.field private maxItemWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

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

    .line 110
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/Toggle;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5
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

    .line 114
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v0, "Toggle--"

    .line 46
    iput-object v0, p0, Lcom/hozon/widget/Toggle;->TAG:Ljava/lang/String;

    const/4 v1, 0x0

    .line 49
    iput v1, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    const/4 v2, 0x1

    .line 57
    iput-boolean v2, p0, Lcom/hozon/widget/Toggle;->mEnabled:Z

    .line 58
    iput-boolean v2, p0, Lcom/hozon/widget/Toggle;->mClickable:Z

    .line 59
    iput-boolean v1, p0, Lcom/hozon/widget/Toggle;->mIsBold:Z

    .line 69
    iput-boolean v2, p0, Lcom/hozon/widget/Toggle;->isUseDefaultWidth:Z

    .line 70
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    .line 77
    iput-boolean v1, p0, Lcom/hozon/widget/Toggle;->isBoundaryType:Z

    .line 81
    iput-boolean v1, p0, Lcom/hozon/widget/Toggle;->mIsUserSetIndicatorWidth:Z

    .line 87
    iput-boolean v1, p0, Lcom/hozon/widget/Toggle;->mNoticeDelay:Z

    .line 88
    iput-boolean v1, p0, Lcom/hozon/widget/Toggle;->mForceNotify:Z

    .line 89
    iput-boolean v1, p0, Lcom/hozon/widget/Toggle;->mWidthSelfAdaption:Z

    .line 97
    iput v1, p0, Lcom/hozon/widget/Toggle;->NONE:I

    .line 101
    iput v2, p0, Lcom/hozon/widget/Toggle;->VERTICAL:I

    const/4 v3, 0x2

    .line 105
    iput v3, p0, Lcom/hozon/widget/Toggle;->HORIZONTAL:I

    .line 893
    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    iput-object v3, p0, Lcom/hozon/widget/Toggle;->mHandler:Landroid/os/Handler;

    .line 115
    iput-object p1, p0, Lcom/hozon/widget/Toggle;->mContext:Landroid/content/Context;

    .line 116
    sget v3, Lcom/hozon/R$layout;->view_toggle:I

    invoke-static {p1, v3, p0}, Landroid/widget/FrameLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 117
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v3, Lcom/hozon/R$styleable;->Toggle:[I

    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 121
    :cond_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v3, Lcom/hozon/R$dimen;->dp_72:I

    invoke-virtual {p2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    .line 122
    sget p2, Lcom/hozon/R$styleable;->Toggle_animationTime:I

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$integer;->view_animation_mid:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/Toggle;->animationTime:I

    .line 123
    sget p2, Lcom/hozon/R$styleable;->Toggle_selectedPosition:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    .line 124
    sget p2, Lcom/hozon/R$styleable;->Toggle_toggleItemRightLeftPadding:I

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->dp_8:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/Toggle;->mItemPaddingRight:I

    iput p2, p0, Lcom/hozon/widget/Toggle;->mItemPaddingLeft:I

    .line 125
    sget p2, Lcom/hozon/R$styleable;->Toggle_toggleMaxWidth:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/Toggle;->mToggleMaxWidth:I

    .line 126
    sget p2, Lcom/hozon/R$styleable;->Toggle_enabled:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozon/widget/Toggle;->mEnabled:Z

    .line 127
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v3, Lcom/hozon/R$dimen;->dp_12:I

    invoke-virtual {p2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/Toggle;->mItemDrawableLeftSize:I

    .line 128
    sget p2, Lcom/hozon/R$styleable;->Toggle_isBold:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozon/widget/Toggle;->mIsBold:Z

    .line 129
    sget p2, Lcom/hozon/R$styleable;->Toggle_adapterOrientation:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/Toggle;->mAdapterOrientation:I

    .line 130
    sget p2, Lcom/hozon/R$styleable;->Toggle_widthSelfAdaption:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozon/widget/Toggle;->mWidthSelfAdaption:Z

    .line 131
    sget p2, Lcom/hozon/R$styleable;->Toggle_indicatorVisible:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    .line 132
    sget v2, Lcom/hozon/R$styleable;->Toggle_toggleTextSize:I

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->body_medium:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    iput v2, p0, Lcom/hozon/widget/Toggle;->mTextSize:F

    .line 133
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->color_toggle_text:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v2

    iput-object v2, p0, Lcom/hozon/widget/Toggle;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 134
    sget v2, Lcom/hozon/R$styleable;->Toggle_itemColor:I

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 135
    sget v2, Lcom/hozon/R$styleable;->Toggle_itemColor:I

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    iput-object v2, p0, Lcom/hozon/widget/Toggle;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 137
    :cond_1
    sget v2, Lcom/hozon/R$id;->ll_toggle:I

    invoke-virtual {p0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    .line 138
    sget v2, Lcom/hozon/R$id;->tv_indicator:I

    invoke-virtual {p0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    const/16 v1, 0x8

    .line 139
    :goto_0
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 140
    sget p2, Lcom/hozon/R$id;->fl_toggle_root:I

    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/hozon/widget/Toggle;->mFlRoot:Landroid/widget/FrameLayout;

    .line 141
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getMinimumHeight()I

    move-result p2

    if-lez p2, :cond_3

    .line 142
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " set root miniHeight to: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getMinimumHeight()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object p2, p0, Lcom/hozon/widget/Toggle;->mFlRoot:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getMinimumHeight()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setMinimumHeight(I)V

    .line 145
    :cond_3
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object p2, p0, Lcom/hozon/widget/Toggle;->mLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 146
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/Toggle;IIZ)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/Toggle;->refreshPosition(IIZ)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozon/widget/Toggle;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    return p0
.end method

.method static synthetic access$102(Lcom/hozon/widget/Toggle;I)I
    .locals 0

    .line 44
    iput p1, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    return p1
.end method

.method static synthetic access$202(Lcom/hozon/widget/Toggle;Landroid/view/ViewPropertyAnimator;)Landroid/view/ViewPropertyAnimator;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/hozon/widget/Toggle;->mAnimate:Landroid/view/ViewPropertyAnimator;

    return-object p1
.end method

.method static synthetic access$300(Lcom/hozon/widget/Toggle;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/hozon/widget/Toggle;->mNoticeDelay:Z

    return p0
.end method

.method static synthetic access$400(Lcom/hozon/widget/Toggle;Landroid/view/View;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/Toggle;->noticeItemSelected(Landroid/view/View;I)V

    return-void
.end method

.method static synthetic access$500(Lcom/hozon/widget/Toggle;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/hozon/widget/Toggle;->setSelectedPositionSelf(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/hozon/widget/Toggle;)Lcom/hozon/widget/Toggle$onItemSelectorListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/hozon/widget/Toggle;->mItemSelectorListener:Lcom/hozon/widget/Toggle$onItemSelectorListener;

    return-object p0
.end method

.method private addIndicatorView(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectedPosition"
        }
    .end annotation

    .line 649
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 650
    iget v1, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 651
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-ltz p1, :cond_1

    .line 652
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 655
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 656
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    mul-int/2addr v1, p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/Toggle;->getMoveX(I)I

    move-result p1

    add-int/2addr v1, p1

    int-to-float p1, v1

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private buildItem(I)Landroid/view/View;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 660
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->view_toggle_text:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 661
    iget-boolean v1, p0, Lcom/hozon/widget/Toggle;->mEnabled:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 662
    iget-boolean v1, p0, Lcom/hozon/widget/Toggle;->mClickable:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 663
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 664
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private delayInitItem()V
    .locals 1

    .line 383
    new-instance v0, Lcom/hozon/widget/Toggle$1;

    invoke-direct {v0, p0}, Lcom/hozon/widget/Toggle$1;-><init>(Lcom/hozon/widget/Toggle;)V

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private getMoveX(I)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectedPosition"
        }
    .end annotation

    const/4 v0, 0x0

    if-ltz p1, :cond_3

    .line 684
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-le p1, v1, :cond_0

    goto :goto_0

    .line 687
    :cond_0
    iget v1, p0, Lcom/hozon/widget/Toggle;->mIndicatorMoveX:I

    .line 688
    iget-boolean v2, p0, Lcom/hozon/widget/Toggle;->isBoundaryType:Z

    if-eqz v2, :cond_2

    if-nez p1, :cond_1

    goto :goto_0

    .line 691
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_2

    .line 692
    iget p1, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    iget v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    sub-int/2addr p1, v0

    div-int/lit8 p1, p1, 0x2

    add-int v0, v1, p1

    goto :goto_0

    :cond_2
    move v0, v1

    :cond_3
    :goto_0
    return v0
.end method

.method private initItem()V
    .locals 12

    .line 393
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    if-eqz v0, :cond_18

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_b

    .line 397
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/Toggle;->isUseDefaultWidth:Z

    if-eqz v0, :cond_1

    .line 398
    iget v0, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    .line 400
    :cond_1
    iget v0, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    div-int/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    .line 401
    iget v1, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    if-nez v1, :cond_2

    .line 402
    iput v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    .line 404
    :cond_2
    iget v0, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    iget v1, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    sub-int/2addr v0, v1

    const/4 v1, 0x2

    div-int/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorMoveX:I

    .line 405
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    .line 406
    iget-object v2, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eq v2, v0, :cond_5

    .line 407
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v5, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    const/4 v6, -0x1

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x10

    .line 408
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v5, 0x3f800000    # 1.0f

    .line 409
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    if-lez v0, :cond_4

    move v5, v4

    :goto_0
    if-ge v5, v0, :cond_4

    .line 413
    iget-object v6, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 415
    invoke-virtual {v6, v3}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    move v0, v4

    .line 419
    :goto_1
    iget-object v5, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_5

    .line 420
    iget-object v5, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/hozon/widget/Toggle;->buildItem(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    move v0, v4

    .line 423
    :goto_2
    iget-object v2, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_14

    .line 425
    :try_start_0
    iget-object v2, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozon/bean/ToggleItem;

    .line 426
    iget-object v5, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 428
    invoke-virtual {v2}, Lcom/hozon/bean/ToggleItem;->getContentDescription()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 429
    invoke-virtual {v2}, Lcom/hozon/bean/ToggleItem;->getContentDescription()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 431
    :cond_6
    iget-boolean v6, p0, Lcom/hozon/widget/Toggle;->mClickable:Z

    invoke-virtual {v5, v6}, Landroid/view/View;->setClickable(Z)V

    .line 432
    sget v6, Lcom/hozon/R$id;->tv_toggle:I

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 433
    sget v7, Lcom/hozon/R$id;->iv_toggle:I

    invoke-virtual {v5, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ImageView;

    .line 434
    invoke-virtual {v2}, Lcom/hozon/bean/ToggleItem;->getTitle()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    const/16 v9, 0x8

    const/4 v10, 0x1

    if-nez v8, :cond_10

    .line 435
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 436
    invoke-virtual {v7, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 437
    invoke-virtual {v2}, Lcom/hozon/bean/ToggleItem;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 438
    iget-boolean v7, p0, Lcom/hozon/widget/Toggle;->mEnabled:Z

    if-eqz v7, :cond_7

    invoke-virtual {v5}, Landroid/view/View;->isEnabled()Z

    move-result v7

    if-eqz v7, :cond_7

    move v7, v10

    goto :goto_3

    :cond_7
    move v7, v4

    :goto_3
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 439
    iget-object v7, p0, Lcom/hozon/widget/Toggle;->mTabTextColors:Landroid/content/res/ColorStateList;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 440
    iget-boolean v7, p0, Lcom/hozon/widget/Toggle;->mIsBold:Z

    if-eqz v7, :cond_8

    .line 441
    invoke-static {v10}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 443
    :cond_8
    iget v7, p0, Lcom/hozon/widget/Toggle;->mAdapterOrientation:I

    if-eq v7, v10, :cond_9

    move v7, v10

    goto :goto_4

    :cond_9
    move v7, v4

    :goto_4
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 444
    iget v7, p0, Lcom/hozon/widget/Toggle;->mItemPaddingLeft:I

    invoke-virtual {v6}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v8

    iget v9, p0, Lcom/hozon/widget/Toggle;->mItemPaddingRight:I

    invoke-virtual {v6}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v11

    invoke-virtual {v6, v7, v8, v9, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 445
    iget v7, p0, Lcom/hozon/widget/Toggle;->mTextSize:F

    invoke-virtual {v6, v4, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 446
    iget-boolean v7, p0, Lcom/hozon/widget/Toggle;->isBoundaryType:Z

    if-eqz v7, :cond_b

    .line 447
    iget-object v7, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v10

    if-ne v0, v7, :cond_a

    .line 448
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v7

    iget v8, p0, Lcom/hozon/widget/Toggle;->mIndicatorMoveX:I

    add-int/2addr v7, v8

    iget v8, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    iget v9, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    sub-int/2addr v8, v9

    div-int/2addr v8, v1

    add-int/2addr v7, v8

    invoke-virtual {v6}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v8

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v9

    invoke-virtual {v6}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v10

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_5

    :cond_a
    if-nez v0, :cond_b

    .line 450
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v7

    invoke-virtual {v6}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v8

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v9

    iget v10, p0, Lcom/hozon/widget/Toggle;->mIndicatorMoveX:I

    add-int/2addr v9, v10

    iget v10, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    iget v11, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    sub-int/2addr v10, v11

    div-int/2addr v10, v1

    add-int/2addr v9, v10

    invoke-virtual {v6}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v10

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 453
    :cond_b
    :goto_5
    invoke-virtual {v2}, Lcom/hozon/bean/ToggleItem;->getIcon()I

    move-result v7

    if-eqz v7, :cond_c

    .line 454
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v2}, Lcom/hozon/bean/ToggleItem;->getIcon()I

    move-result v8

    invoke-static {v7, v8}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    if-eqz v7, :cond_c

    .line 456
    iget-object v8, p0, Lcom/hozon/widget/Toggle;->mTabTextColors:Landroid/content/res/ColorStateList;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setCompoundDrawableTintList(Landroid/content/res/ColorStateList;)V

    .line 457
    iget v8, p0, Lcom/hozon/widget/Toggle;->mItemDrawableLeftSize:I

    iget v9, p0, Lcom/hozon/widget/Toggle;->mItemDrawableLeftSize:I

    invoke-virtual {v7, v4, v4, v8, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 458
    invoke-virtual {v6, v7, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 462
    :cond_c
    invoke-virtual {v6}, Landroid/widget/TextView;->invalidate()V

    .line 463
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    .line 465
    iget v8, p0, Lcom/hozon/widget/Toggle;->mItemPaddingLeft:I

    if-nez v8, :cond_d

    .line 466
    invoke-virtual {v6}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v8

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v8, v9

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v9

    :goto_6
    int-to-float v9, v9

    add-float/2addr v8, v9

    float-to-int v8, v8

    goto :goto_7

    .line 468
    :cond_d
    invoke-virtual {v6}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v8

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    iget v9, p0, Lcom/hozon/widget/Toggle;->mItemPaddingLeft:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    iget v9, p0, Lcom/hozon/widget/Toggle;->mItemPaddingRight:I

    goto :goto_6

    .line 470
    :goto_7
    invoke-virtual {v2}, Lcom/hozon/bean/ToggleItem;->getIcon()I

    move-result v2

    if-eqz v2, :cond_e

    .line 471
    iget v2, p0, Lcom/hozon/widget/Toggle;->mItemDrawableLeftSize:I

    invoke-virtual {v6}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result v9

    add-int/2addr v2, v9

    add-int/2addr v8, v2

    .line 473
    :cond_e
    iget v2, p0, Lcom/hozon/widget/Toggle;->maxItemWidth:I

    if-ge v2, v8, :cond_f

    .line 474
    iput v8, p0, Lcom/hozon/widget/Toggle;->maxItemWidth:I

    .line 476
    :cond_f
    invoke-virtual {v6}, Landroid/widget/TextView;->getWidth()I

    move-result v2

    if-le v8, v2, :cond_13

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v2

    if-gt v8, v2, :cond_13

    .line 477
    iput v8, v7, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 478
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_9

    .line 480
    :cond_10
    invoke-virtual {v2}, Lcom/hozon/bean/ToggleItem;->getIcon()I

    move-result v8

    if-eqz v8, :cond_13

    .line 481
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 482
    invoke-virtual {v7, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 483
    iget-object v6, p0, Lcom/hozon/widget/Toggle;->mTabTextColors:Landroid/content/res/ColorStateList;

    invoke-virtual {v7, v6}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 484
    invoke-virtual {v2}, Lcom/hozon/bean/ToggleItem;->getIcon()I

    move-result v2

    invoke-virtual {v7, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 485
    iget-boolean v2, p0, Lcom/hozon/widget/Toggle;->mEnabled:Z

    if-eqz v2, :cond_11

    invoke-virtual {v5}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_11

    move v2, v10

    goto :goto_8

    :cond_11
    move v2, v4

    :goto_8
    invoke-virtual {v7, v2}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 486
    iget-boolean v2, p0, Lcom/hozon/widget/Toggle;->isBoundaryType:Z

    if-eqz v2, :cond_13

    .line 487
    iget-object v2, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v10

    if-ne v0, v2, :cond_12

    .line 488
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v2

    iget v5, p0, Lcom/hozon/widget/Toggle;->mIndicatorMoveX:I

    add-int/2addr v2, v5

    iget v5, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    iget v6, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    sub-int/2addr v5, v6

    div-int/2addr v5, v1

    add-int/2addr v2, v5

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingTop()I

    move-result v5

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v6

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingBottom()I

    move-result v8

    invoke-virtual {v7, v2, v5, v6, v8}, Landroid/widget/ImageView;->setPadding(IIII)V

    goto :goto_9

    :cond_12
    if-nez v0, :cond_13

    .line 490
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingTop()I

    move-result v5

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v6

    iget v8, p0, Lcom/hozon/widget/Toggle;->mIndicatorMoveX:I

    add-int/2addr v6, v8

    iget v8, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    iget v9, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    sub-int/2addr v8, v9

    div-int/2addr v8, v1

    add-int/2addr v6, v8

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getPaddingBottom()I

    move-result v8

    invoke-virtual {v7, v2, v5, v6, v8}, Landroid/widget/ImageView;->setPadding(IIII)V
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_13
    :goto_9
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    .line 498
    :cond_14
    iget v0, p0, Lcom/hozon/widget/Toggle;->mAdapterOrientation:I

    if-ne v1, v0, :cond_17

    iget-boolean v0, p0, Lcom/hozon/widget/Toggle;->isUseDefaultWidth:Z

    if-eqz v0, :cond_17

    .line 499
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 500
    iget v1, p0, Lcom/hozon/widget/Toggle;->maxItemWidth:I

    iget-object v2, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    mul-int/2addr v1, v2

    iput v1, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    .line 501
    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ge v1, v2, :cond_15

    .line 502
    iput v2, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    .line 504
    :cond_15
    iget v1, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    iget v2, p0, Lcom/hozon/widget/Toggle;->mToggleMaxWidth:I

    if-le v1, v2, :cond_16

    if-eqz v2, :cond_16

    .line 505
    iput v2, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    .line 508
    :cond_16
    iget v1, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 509
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 510
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 511
    iget v1, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 512
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    invoke-virtual {p0}, Lcom/hozon/widget/Toggle;->releaseOldItems()V

    .line 514
    iget v0, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    invoke-virtual {p0, v0}, Lcom/hozon/widget/Toggle;->setToggleWidth(I)V

    goto :goto_a

    .line 516
    :cond_17
    iget v0, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    invoke-direct {p0, v0}, Lcom/hozon/widget/Toggle;->addIndicatorView(I)V

    :goto_a
    return-void

    .line 394
    :cond_18
    :goto_b
    invoke-virtual {p0}, Lcom/hozon/widget/Toggle;->releaseOldItems()V

    return-void
.end method

.method private noticeItemSelected(Landroid/view/View;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "selectedPosition"
        }
    .end annotation

    .line 767
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "noticeItemSelected position: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Toggle--"

    invoke-static {v1, v0}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 768
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mOnItemClickListener:Lcom/hozon/widget/Toggle$OnItemClickListener;

    if-eqz v0, :cond_0

    .line 769
    invoke-interface {v0, p0, p1, p2}, Lcom/hozon/widget/Toggle$OnItemClickListener;->onItemClick(Landroid/view/View;Landroid/view/View;I)V

    .line 771
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mItemSelectorListener:Lcom/hozon/widget/Toggle$onItemSelectorListener;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mPageChangeListener:Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;

    if-nez v1, :cond_1

    .line 772
    invoke-interface {v0, p0, p1, p2}, Lcom/hozon/widget/Toggle$onItemSelectorListener;->onItemSelected(Landroid/view/View;Landroid/view/View;I)V

    :cond_1
    return-void
.end method

.method private onClickItem(ILandroid/view/View;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "selectedPosition",
            "v"
        }
    .end annotation

    .line 720
    monitor-enter p0

    :try_start_0
    const-string v0, "Toggle--"

    .line 721
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClickItem start position: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 722
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_a

    if-gez p1, :cond_0

    goto/16 :goto_3

    .line 725
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 726
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v0, p1, v2}, Landroidx/viewpager2/widget/ViewPager2;->setCurrentItem(IZ)V

    .line 727
    invoke-direct {p0, p2, p1}, Lcom/hozon/widget/Toggle;->noticeItemSelected(Landroid/view/View;I)V

    goto/16 :goto_2

    .line 729
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    iget v3, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 730
    sget v3, Lcom/hozon/R$id;->tag_toggle_same_position:I

    iget v4, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    if-ne v4, p1, :cond_2

    move v4, v1

    goto :goto_0

    :cond_2
    move v4, v2

    :goto_0
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {p2, v3, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    if-eqz v0, :cond_7

    .line 732
    iget v3, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    if-ne v3, p1, :cond_6

    iget-object v3, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-eq v3, v1, :cond_3

    iget-boolean v3, p0, Lcom/hozon/widget/Toggle;->mForceNotify:Z

    if-eqz v3, :cond_6

    .line 733
    :cond_3
    iget-object v3, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v1, :cond_5

    .line 734
    invoke-virtual {v0}, Landroid/view/View;->isSelected()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Lcom/hozon/widget/Toggle;->setSingleItemSelected(Z)V

    .line 736
    :cond_5
    invoke-direct {p0, p2, p1}, Lcom/hozon/widget/Toggle;->noticeItemSelected(Landroid/view/View;I)V

    goto :goto_2

    .line 737
    :cond_6
    iget p2, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    if-eq p2, p1, :cond_9

    .line 738
    invoke-virtual {v0, v2}, Landroid/view/View;->setSelected(Z)V

    .line 739
    iget-object p2, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    if-eqz p2, :cond_9

    .line 740
    iget p2, p0, Lcom/hozon/widget/Toggle;->animationTime:I

    invoke-direct {p0, p1, p2, v1}, Lcom/hozon/widget/Toggle;->refreshPosition(IIZ)V

    .line 741
    iget-boolean p2, p0, Lcom/hozon/widget/Toggle;->mNoticeDelay:Z

    if-nez p2, :cond_9

    .line 742
    iput p1, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    .line 743
    iget-object p2, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lcom/hozon/widget/Toggle;->noticeItemSelected(Landroid/view/View;I)V

    goto :goto_2

    .line 748
    :cond_7
    iget v0, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    if-eq v0, p1, :cond_9

    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    .line 749
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/View;->getX()F

    move-result v2

    invoke-direct {p0, p1}, Lcom/hozon/widget/Toggle;->getMoveX(I)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 750
    iput p1, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    .line 751
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 752
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 754
    :cond_8
    invoke-direct {p0, p2, p1}, Lcom/hozon/widget/Toggle;->noticeItemSelected(Landroid/view/View;I)V

    :cond_9
    :goto_2
    const-string p2, "Toggle--"

    .line 758
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onClickItem end position: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 759
    monitor-exit p0

    return-void

    .line 723
    :cond_a
    :goto_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 759
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private refreshPosition(IIZ)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "selectedPosition",
            "duration",
            "callback"
        }
    .end annotation

    .line 860
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " refreshPosition == "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Toggle--"

    invoke-static {v1, v0}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 861
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    if-ltz p1, :cond_3

    .line 864
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-le p1, v0, :cond_1

    goto :goto_0

    .line 869
    :cond_1
    iget v0, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    if-ne p1, v0, :cond_2

    return-void

    .line 872
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/Toggle;->mAnimate:Landroid/view/ViewPropertyAnimator;

    int-to-long v1, p2

    .line 873
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    sget-object v0, Lcom/hozon/utils/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v0, Lcom/hozon/widget/Toggle$3;

    invoke-direct {v0, p0, p1, p3}, Lcom/hozon/widget/Toggle$3;-><init>(Lcom/hozon/widget/Toggle;IZ)V

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget p3, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    mul-int/2addr p3, p1

    .line 890
    invoke-direct {p0, p1}, Lcom/hozon/widget/Toggle;->getMoveX(I)I

    move-result p1

    add-int/2addr p3, p1

    int-to-float p1, p3

    invoke-virtual {p2, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 865
    :cond_3
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mLinearLayout.getChildCount(): "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", save selectedPosition: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 866
    iput p1, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    :cond_4
    :goto_1
    return-void
.end method

.method private setChildEnabled(Landroid/view/View;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "enabled"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 820
    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 821
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    .line 822
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 824
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 825
    invoke-direct {p0, v3, p2}, Lcom/hozon/widget/Toggle;->setChildEnabled(Landroid/view/View;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 828
    :cond_1
    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method private setSelectedPositionSelf(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "selectedPosition"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 856
    invoke-direct {p0, p1, v0, v1}, Lcom/hozon/widget/Toggle;->refreshPosition(IIZ)V

    return-void
.end method

.method private setTextSize(Landroid/view/ViewGroup;I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "viewGroup",
            "size"
        }
    .end annotation

    .line 612
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 614
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 615
    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_0

    .line 616
    move-object v4, v3

    check-cast v4, Landroid/widget/TextView;

    int-to-float v5, p2

    invoke-virtual {v4, v1, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 617
    invoke-virtual {v3}, Landroid/view/View;->invalidate()V

    goto :goto_1

    .line 618
    :cond_0
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_1

    .line 619
    check-cast v3, Landroid/view/ViewGroup;

    invoke-direct {p0, v3, p2}, Lcom/hozon/widget/Toggle;->setTextSize(Landroid/view/ViewGroup;I)V

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;ZZ)V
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

    .line 918
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v0, :cond_0

    .line 920
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mPageChangeListener:Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;

    if-eqz v1, :cond_0

    .line 921
    invoke-virtual {v0, v1}, Landroidx/viewpager2/widget/ViewPager2;->unregisterOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V

    :cond_0
    if-eqz p1, :cond_3

    .line 926
    iput-object p1, p0, Lcom/hozon/widget/Toggle;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    .line 929
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mPageChangeListener:Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;

    if-nez v0, :cond_1

    .line 930
    new-instance v0, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;

    invoke-direct {v0, p0}, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;-><init>(Lcom/hozon/widget/Toggle;)V

    iput-object v0, p0, Lcom/hozon/widget/Toggle;->mPageChangeListener:Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;

    .line 932
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mPageChangeListener:Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;

    invoke-virtual {v0}, Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;->reset()V

    .line 933
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mPageChangeListener:Lcom/hozon/widget/Toggle$AppMenuOnPageChangeListener;

    invoke-virtual {p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->registerOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V

    .line 935
    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 939
    invoke-virtual {p0, v0, p2}, Lcom/hozon/widget/Toggle;->setPagerAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V

    .line 945
    :cond_2
    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/hozon/widget/Toggle;->setSelectedPositionSelf(I)V

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 949
    iput-object p1, p0, Lcom/hozon/widget/Toggle;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;

    const/4 p2, 0x0

    .line 950
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/Toggle;->setPagerAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V

    .line 953
    :goto_0
    iput-boolean p3, p0, Lcom/hozon/widget/Toggle;->mSetupViewPagerImplicitly:Z

    return-void
.end method


# virtual methods
.method public clearSelected()V
    .locals 3

    .line 899
    iget v0, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 900
    iget-object v2, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 901
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    iget v2, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setSelected(Z)V

    .line 903
    :cond_0
    iput v1, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    .line 904
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dp_900:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    return-void
.end method

.method public getItemCount()I
    .locals 1

    .line 521
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItemWidth()I
    .locals 1

    .line 525
    iget v0, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    return v0
.end method

.method public getSelectedPosition()I
    .locals 1

    .line 832
    iget v0, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    return v0
.end method

.method public isSingleItemSelected()Z
    .locals 2

    .line 634
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isSelected()Z

    move-result v0

    return v0
.end method

.method public isViewPagerSmoothScroll()Z
    .locals 1

    .line 1015
    sget-boolean v0, Lcom/hozon/widget/Toggle;->viewPagerSmoothScroll:Z

    return v0
.end method

.method public synthetic lambda$onSizeChanged$0$Toggle()V
    .locals 3

    .line 169
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getMeasuredWidth()I

    move-result v0

    .line 170
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 171
    iget v2, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    if-eq v0, v2, :cond_0

    .line 172
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_0

    .line 174
    :cond_0
    iget v2, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 176
    :goto_0
    iget-object v2, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v0, :cond_1

    .line 177
    iget v1, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    if-eq v0, v1, :cond_1

    .line 178
    invoke-virtual {p0, v0}, Lcom/hozon/widget/Toggle;->setToggleWidth(I)V

    :cond_1
    return-void
.end method

.method public noticeSelectedDelay(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "delay"
        }
    .end annotation

    .line 702
    iput-boolean p1, p0, Lcom/hozon/widget/Toggle;->mNoticeDelay:Z

    return-void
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

    .line 714
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 715
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick selectedPosition "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Toggle--"

    invoke-static {v2, v1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 716
    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/Toggle;->onClickItem(ILandroid/view/View;)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 184
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 185
    invoke-virtual {p0}, Lcom/hozon/widget/Toggle;->refreshResourceOnConfigurationChanged()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 958
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 960
    iget-boolean v0, p0, Lcom/hozon/widget/Toggle;->mSetupViewPagerImplicitly:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 962
    invoke-virtual {p0, v0}, Lcom/hozon/widget/Toggle;->setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;)V

    const/4 v0, 0x0

    .line 963
    iput-boolean v0, p0, Lcom/hozon/widget/Toggle;->mSetupViewPagerImplicitly:Z

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1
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

    .line 151
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 152
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getMeasuredWidth()I

    move-result p1

    .line 153
    iget-object p2, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-eqz p1, :cond_0

    .line 154
    iget v0, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    if-eq p1, v0, :cond_0

    .line 155
    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_0

    .line 157
    :cond_0
    iget v0, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 159
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p1, :cond_1

    .line 160
    iget p2, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    if-eq p1, p2, :cond_1

    .line 161
    invoke-virtual {p0, p1}, Lcom/hozon/widget/Toggle;->setToggleWidth(I)V

    :cond_1
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "w",
            "h",
            "oldw",
            "oldh"
        }
    .end annotation

    .line 167
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 168
    new-instance p1, Lcom/hozon/widget/-$$Lambda$Toggle$qB8nDXrR9qC5Iag4w3yDW2j300w;

    invoke-direct {p1, p0}, Lcom/hozon/widget/-$$Lambda$Toggle$qB8nDXrR9qC5Iag4w3yDW2j300w;-><init>(Lcom/hozon/widget/Toggle;)V

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public refreshResourceOnConfigurationChanged()V
    .locals 3

    .line 256
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->color_toggle_text:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/Toggle;->mTabTextColors:Landroid/content/res/ColorStateList;

    .line 257
    invoke-virtual {p0}, Lcom/hozon/widget/Toggle;->releaseOldItems()V

    .line 258
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->initItem()V

    .line 259
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->bg_toggle:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozon/widget/Toggle;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->invalidate()V

    .line 261
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->requestLayout()V

    return-void
.end method

.method public releaseOldItems()V
    .locals 1

    const-string v0, "release all old items"

    .line 223
    invoke-static {v0}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;)V

    .line 224
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 225
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    :cond_0
    return-void
.end method

.method public setBackground(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "background"
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mFlRoot:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 232
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 238
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mFlRoot:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 239
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resid"
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mFlRoot:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method public setBoundaryType(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "boundaryType"
        }
    .end annotation

    .line 219
    iput-boolean p1, p0, Lcom/hozon/widget/Toggle;->isBoundaryType:Z

    return-void
.end method

.method public setClickable(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickable"
        }
    .end annotation

    .line 778
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 779
    iput-boolean p1, p0, Lcom/hozon/widget/Toggle;->mClickable:Z

    const/4 v0, 0x0

    .line 780
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 781
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->setClickable(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setEnabled(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 787
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    .line 788
    iput-boolean p1, p0, Lcom/hozon/widget/Toggle;->mEnabled:Z

    .line 789
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/Toggle;->setChildEnabled(Landroid/view/View;Z)V

    .line 790
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/hozon/widget/Toggle;->mEnabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 791
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mFrameLayout:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    if-eqz v0, :cond_0

    .line 793
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    .line 794
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mFrameLayout:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 796
    iget-object p1, p0, Lcom/hozon/widget/Toggle;->mFrameLayout:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/hozon/widget/Toggle;->mFrameLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 797
    iget-object p1, p0, Lcom/hozon/widget/Toggle;->mFrameLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 800
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setForceNotify(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isForce"
        }
    .end annotation

    .line 709
    iput-boolean p1, p0, Lcom/hozon/widget/Toggle;->mForceNotify:Z

    return-void
.end method

.method public setIndicatorWidth(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "indicatorWidth"
        }
    .end annotation

    const/4 v0, 0x1

    .line 641
    iput-boolean v0, p0, Lcom/hozon/widget/Toggle;->mIsUserSetIndicatorWidth:Z

    .line 642
    iput p1, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    .line 643
    iget-object p1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 644
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->initItem()V

    :cond_0
    return-void
.end method

.method public setItemContentDescription(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "description"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 337
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 341
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toggle content description size do not match toggle item size description=="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " mItemRes.size=="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/hozon/utils/FLog;->e(Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 345
    :goto_0
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 346
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozon/bean/ToggleItem;

    .line 347
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/hozon/bean/ToggleItem;->setContentDescription(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 349
    :cond_2
    iget-boolean p1, p0, Lcom/hozon/widget/Toggle;->mWidthSelfAdaption:Z

    if-eqz p1, :cond_3

    .line 350
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->delayInitItem()V

    goto :goto_1

    .line 352
    :cond_3
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->initItem()V

    :goto_1
    return-void

    :cond_4
    :goto_2
    const-string p1, "toggle content description is empty"

    .line 338
    invoke-static {p1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;)V

    return-void
.end method

.method public setItemContentDescription([I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "descriptionRes"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 371
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_1

    .line 375
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 376
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 377
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    aget v3, p1, v1

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 379
    :cond_1
    invoke-virtual {p0, v0}, Lcom/hozon/widget/Toggle;->setItemContentDescription(Ljava/util/List;)V

    return-void

    :cond_2
    :goto_1
    const-string p1, "toggle content description is empty"

    .line 372
    invoke-static {p1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;)V

    return-void
.end method

.method public setItemContentDescription([Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "description"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 360
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    .line 364
    :cond_0
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/Toggle;->setItemContentDescription(Ljava/util/List;)V

    return-void

    :cond_1
    :goto_0
    const-string p1, "toggle content description is empty"

    .line 361
    invoke-static {p1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;)V

    return-void
.end method

.method public setItemEnable(IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "position",
            "enabled"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 810
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 813
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/Toggle;->setChildEnabled(Landroid/view/View;Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setItemIdWithPosition(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resId",
            "position"
        }
    .end annotation

    .line 534
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-gt p2, v0, :cond_2

    if-gez p2, :cond_0

    goto :goto_0

    .line 537
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 539
    sget v0, Lcom/hozon/R$id;->tv_toggle:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 540
    sget v1, Lcom/hozon/R$id;->iv_toggle:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 541
    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    .line 542
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_1
    if-eqz p2, :cond_2

    .line 544
    invoke-virtual {p2}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 545
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setItemIds([I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ids"
        }
    .end annotation

    .line 279
    array-length v0, p1

    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 280
    invoke-virtual {p0}, Lcom/hozon/widget/Toggle;->releaseOldItems()V

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 283
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget v2, p1, v1

    .line 284
    iget-object v3, p0, Lcom/hozon/widget/Toggle;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "string"

    .line 285
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 286
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    .line 287
    iget-object v3, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    new-instance v4, Lcom/hozon/bean/ToggleItem;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Lcom/hozon/bean/ToggleItem;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 289
    :cond_1
    iget-object v3, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    new-instance v4, Lcom/hozon/bean/ToggleItem;

    invoke-direct {v4, v2}, Lcom/hozon/bean/ToggleItem;-><init>(I)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 292
    :cond_2
    iget-boolean p1, p0, Lcom/hozon/widget/Toggle;->mWidthSelfAdaption:Z

    if-eqz p1, :cond_3

    .line 293
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->delayInitItem()V

    goto :goto_2

    .line 295
    :cond_3
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->initItem()V

    :goto_2
    return-void
.end method

.method public setItemIds([Lcom/hozon/bean/ToggleItem;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "items"
        }
    .end annotation

    .line 303
    array-length v0, p1

    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 304
    invoke-virtual {p0}, Lcom/hozon/widget/Toggle;->releaseOldItems()V

    .line 306
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 307
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 308
    iget-boolean p1, p0, Lcom/hozon/widget/Toggle;->mWidthSelfAdaption:Z

    if-eqz p1, :cond_1

    .line 309
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->delayInitItem()V

    goto :goto_0

    .line 311
    :cond_1
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->initItem()V

    :goto_0
    return-void
.end method

.method public setItemPaddingLeftAndRight(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "padding"
        }
    .end annotation

    .line 251
    iput p1, p0, Lcom/hozon/widget/Toggle;->mItemPaddingRight:I

    iput p1, p0, Lcom/hozon/widget/Toggle;->mItemPaddingLeft:I

    .line 252
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->initItem()V

    return-void
.end method

.method public setItemSelectorListener(Lcom/hozon/widget/Toggle$onItemSelectorListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemSelectorListener"
        }
    .end annotation

    .line 680
    iput-object p1, p0, Lcom/hozon/widget/Toggle;->mItemSelectorListener:Lcom/hozon/widget/Toggle$onItemSelectorListener;

    return-void
.end method

.method public setItemTitles(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "strings"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 319
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 320
    invoke-virtual {p0}, Lcom/hozon/widget/Toggle;->releaseOldItems()V

    .line 322
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 323
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 324
    iget-object v1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    new-instance v2, Lcom/hozon/bean/ToggleItem;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v2, v3}, Lcom/hozon/bean/ToggleItem;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 326
    :cond_1
    iget-boolean p1, p0, Lcom/hozon/widget/Toggle;->mWidthSelfAdaption:Z

    if-eqz p1, :cond_2

    .line 327
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->delayInitItem()V

    goto :goto_1

    .line 329
    :cond_2
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->initItem()V

    :goto_1
    return-void
.end method

.method public setItemWidth(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemWidth"
        }
    .end annotation

    .line 268
    iget v0, p0, Lcom/hozon/widget/Toggle;->mAdapterOrientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string p1, "adapter horizontal will not set item width"

    .line 269
    invoke-static {p1}, Lcom/hozon/utils/FLog;->e(Ljava/lang/String;)V

    return-void

    .line 272
    :cond_0
    iput p1, p0, Lcom/hozon/widget/Toggle;->mItemWidth:I

    return-void
.end method

.method public setItemWithPosition(Lcom/hozon/bean/ToggleItem;I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "toggleItem",
            "position"
        }
    .end annotation

    .line 555
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-gt p2, v0, :cond_7

    if-gez p2, :cond_0

    goto/16 :goto_0

    .line 558
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_7

    .line 560
    sget v0, Lcom/hozon/R$id;->tv_toggle:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 561
    sget v1, Lcom/hozon/R$id;->iv_toggle:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 562
    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {p1}, Lcom/hozon/bean/ToggleItem;->getTitle()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 563
    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p2, :cond_2

    .line 565
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 567
    :cond_2
    invoke-virtual {p1}, Lcom/hozon/bean/ToggleItem;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 568
    invoke-virtual {p1}, Lcom/hozon/bean/ToggleItem;->getIcon()I

    move-result p2

    const/4 v1, 0x0

    if-eqz p2, :cond_3

    .line 569
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1}, Lcom/hozon/bean/ToggleItem;->getIcon()I

    move-result p1

    invoke-static {p2, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 571
    iget-object p2, p0, Lcom/hozon/widget/Toggle;->mTabTextColors:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setCompoundDrawableTintList(Landroid/content/res/ColorStateList;)V

    .line 572
    iget p2, p0, Lcom/hozon/widget/Toggle;->mItemDrawableLeftSize:I

    invoke-virtual {p1, v2, v2, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 573
    invoke-virtual {v0, p1, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 574
    instance-of p2, p1, Landroid/graphics/drawable/AnimatedRotateDrawable;

    if-eqz p2, :cond_7

    .line 575
    check-cast p1, Landroid/graphics/drawable/AnimatedRotateDrawable;

    .line 576
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimatedRotateDrawable;->start()V

    goto :goto_0

    .line 580
    :cond_3
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_4
    if-eqz p2, :cond_7

    .line 582
    invoke-virtual {p2}, Landroid/widget/ImageView;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {p1}, Lcom/hozon/bean/ToggleItem;->getIcon()I

    move-result v3

    if-eqz v3, :cond_7

    :cond_5
    if-eqz v0, :cond_6

    .line 584
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 586
    :cond_6
    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 587
    invoke-virtual {p1}, Lcom/hozon/bean/ToggleItem;->getIcon()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_7
    :goto_0
    return-void
.end method

.method public setOnItemClickListener(Lcom/hozon/widget/Toggle$OnItemClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onItemClickListener"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 673
    iput-object p1, p0, Lcom/hozon/widget/Toggle;->mOnItemClickListener:Lcom/hozon/widget/Toggle$OnItemClickListener;

    return-void
.end method

.method public setOnToggleClickListener(Landroid/view/View$OnClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onClickListener"
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mFrameLayout:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    .line 209
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozon/widget/Toggle;->mFrameLayout:Landroid/widget/FrameLayout;

    .line 211
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/Toggle;->mOnClickListener:Landroid/view/View$OnClickListener;

    .line 212
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mFrameLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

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

    .line 968
    iput-object p1, p0, Lcom/hozon/widget/Toggle;->mPagerAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    return-void
.end method

.method public setSelectedPosition(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "selectedPosition"
        }
    .end annotation

    .line 839
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " setSelectedPosition == "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Toggle--"

    invoke-static {v1, v0}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 840
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mAnimate:Landroid/view/ViewPropertyAnimator;

    if-eqz v0, :cond_0

    .line 841
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/hozon/widget/Toggle$2;

    invoke-direct {v1, p0, p1}, Lcom/hozon/widget/Toggle$2;-><init>(Lcom/hozon/widget/Toggle;I)V

    iget p1, p0, Lcom/hozon/widget/Toggle;->animationTime:I

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 848
    invoke-direct {p0, p1, v0, v0}, Lcom/hozon/widget/Toggle;->refreshPosition(IIZ)V

    :goto_0
    return-void
.end method

.method public setSingleItemSelected(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selected"
        }
    .end annotation

    .line 628
    iget-object v0, p0, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/hozon/widget/Toggle;->mSelectedPosition:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 629
    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    .line 630
    iget-object p1, p0, Lcom/hozon/widget/Toggle;->mIndicatorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setTextSize(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 608
    invoke-direct {p0, p0, p1}, Lcom/hozon/widget/Toggle;->setTextSize(Landroid/view/ViewGroup;I)V

    return-void
.end method

.method public setToggleWidth(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "toggleWidth"
        }
    .end annotation

    const/4 v0, 0x0

    .line 596
    iput-boolean v0, p0, Lcom/hozon/widget/Toggle;->isUseDefaultWidth:Z

    .line 597
    iput p1, p0, Lcom/hozon/widget/Toggle;->mToggleWidth:I

    .line 598
    iput v0, p0, Lcom/hozon/widget/Toggle;->mIndicatorWidth:I

    .line 599
    iget-object p1, p0, Lcom/hozon/widget/Toggle;->mItemRes:Ljava/util/List;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 600
    invoke-direct {p0}, Lcom/hozon/widget/Toggle;->initItem()V

    :cond_0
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

    .line 1022
    sput-boolean p1, Lcom/hozon/widget/Toggle;->viewPagerSmoothScroll:Z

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

    .line 910
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/Toggle;->setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;Z)V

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

    .line 914
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/Toggle;->setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;ZZ)V

    return-void
.end method
