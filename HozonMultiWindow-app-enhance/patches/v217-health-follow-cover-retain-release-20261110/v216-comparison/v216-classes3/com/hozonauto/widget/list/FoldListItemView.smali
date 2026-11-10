.class public Lcom/hozonauto/widget/list/FoldListItemView;
.super Lcom/hozonauto/widget/list/BaseListItemView;
.source "FoldListItemView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/list/FoldListItemView$StyleType;,
        Lcom/hozonauto/widget/list/FoldListItemView$IFolderStatusListener;
    }
.end annotation


# instance fields
.field private final configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private mCheckBoxFold:Landroid/widget/CheckBox;

.field private mContentBg:Landroid/widget/LinearLayout;

.field private mContentDescription:Ljava/lang/String;

.field private mContentLayout:Landroid/widget/LinearLayout;

.field private mDrawableResId:I

.field private mFolderStatusListener:Lcom/hozonauto/widget/list/FoldListItemView$IFolderStatusListener;

.field protected mIconCDes:Ljava/lang/String;

.field private mItemClickListener:Landroid/view/View$OnClickListener;

.field private mStyleType:Ljava/lang/String;

.field private mTitleLayout:Landroid/widget/RelativeLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 58
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/FoldListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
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

    .line 62
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/FoldListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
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

    .line 66
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/list/BaseListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, ""

    .line 50
    iput-object p3, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentDescription:Ljava/lang/String;

    const-string p3, "1"

    .line 53
    iput-object p3, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mStyleType:Ljava/lang/String;

    .line 67
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    .line 68
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-direct {v0, p3}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 v0, 0x1

    .line 69
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 70
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/list/FoldListItemView;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 71
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "init uiMode:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p3, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " fontScale"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p3, Landroid/content/res/Configuration;->fontScale:F

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p3, " title:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "FoldListItemView"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/hozon/R$layout;->fold_list_item_layout:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 73
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/list/FoldListItemView;->initView(Landroid/view/View;)V

    .line 74
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    invoke-super {p0, p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/list/FoldListItemView;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->setTitleBackgroud()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/list/FoldListItemView;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->outAnimEnd()V

    return-void
.end method

.method private initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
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

    .line 79
    sget-object v0, Lcom/hozon/R$styleable;->SingleLineItemViewStyle:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-eqz p1, :cond_51

    .line 81
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_title:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    .line 82
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_endText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndText:Ljava/lang/String;

    .line 83
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_arrowIconCDesc:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mIconCDes:Ljava/lang/String;

    .line 84
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_styleType:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mStyleType:Ljava/lang/String;

    .line 85
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p2

    if-eqz p2, :cond_38

    .line 86
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentDescription:Ljava/lang/String;

    .line 88
    :cond_38
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "$HozonWidget_FoldListItemView"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 89
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_51
    return-void
.end method

.method private initView(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 299
    sget v0, Lcom/hozon/R$id;->title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    .line 300
    sget v0, Lcom/hozon/R$id;->checkbox_fold:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    .line 301
    sget v0, Lcom/hozon/R$id;->end_text:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    .line 302
    sget v0, Lcom/hozon/R$id;->layout_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mTitleLayout:Landroid/widget/RelativeLayout;

    .line 303
    sget v0, Lcom/hozon/R$id;->content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    .line 304
    sget v0, Lcom/hozon/R$id;->content_bg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentBg:Landroid/widget/LinearLayout;

    .line 305
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mIconCDes:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4b

    .line 306
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mIconCDes:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 309
    :cond_4b
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mStyleType:Ljava/lang/String;

    const-string v0, "2"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_84

    .line 310
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_7e

    .line 311
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_9:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 313
    :try_start_6e
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    const-string v0, "/system/fonts/fzltzh_gb18030.ttf"

    invoke-static {v0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_79} :catch_7a

    goto :goto_7e

    :catch_7a
    move-exception p1

    .line 315
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 318
    :cond_7e
    :goto_7e
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->setTitleBackgroud()V

    .line 319
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->setContentBackgroud()V

    .line 322
    :cond_84
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->setTitle(Ljava/lang/String;)V

    .line 323
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->setEndText(Ljava/lang/String;)V

    .line 325
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mTitleLayout:Landroid/widget/RelativeLayout;

    new-instance v0, Lcom/hozonauto/widget/list/-$$Lambda$FoldListItemView$0hT9rxMMT_hGCqjZe0lWEQjW5MA;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/list/-$$Lambda$FoldListItemView$0hT9rxMMT_hGCqjZe0lWEQjW5MA;-><init>(Lcom/hozonauto/widget/list/FoldListItemView;)V

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private outAnimEnd()V
    .registers 3

    .line 518
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_14

    const/16 v1, 0x8

    .line 519
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 520
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentBg:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 522
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 523
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    .line 525
    :cond_14
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->setTitleBackgroud()V

    return-void
.end method

.method private setContentBackgroud()V
    .registers 4

    .line 341
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mStyleType:Ljava/lang/String;

    const-string v1, "2"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 342
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentBg:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1b

    .line 343
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->bg_fold_list_content_rectangle_shape:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1b
    return-void
.end method

.method private setTitleBackgroud()V
    .registers 4

    .line 220
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mStyleType:Ljava/lang/String;

    const-string v1, "2"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 221
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mTitleLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_35

    .line 222
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 223
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mTitleLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->bg_fold_list_title_open_shape:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_35

    .line 225
    :cond_26
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mTitleLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->bg_fold_list_title_close_shape:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_35
    :goto_35
    return-void
.end method

.method private startInAnimSetStyleOne(Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    if-eqz p1, :cond_30

    .line 190
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    if-nez v0, :cond_7

    goto :goto_30

    .line 193
    :cond_7
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 194
    sget v1, Lcom/hozon/R$anim;->fold_list_alpha_in:I

    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    check-cast v1, Landroid/view/animation/AlphaAnimation;

    .line 195
    sget v2, Lcom/hozon/R$anim;->fold_list_scale_in:I

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    check-cast p1, Landroid/view/animation/ScaleAnimation;

    .line 196
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 197
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 198
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 199
    new-instance p1, Lcom/hozonauto/widget/list/FoldListItemView$2;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/list/FoldListItemView$2;-><init>(Lcom/hozonauto/widget/list/FoldListItemView;)V

    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    :cond_30
    :goto_30
    return-void
.end method

.method private startInAnimSetStyleTwo()V
    .registers 12

    .line 398
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_c9

    iget-object v1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentBg:Landroid/widget/LinearLayout;

    if-nez v1, :cond_a

    goto/16 :goto_c9

    .line 402
    :cond_a
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v1

    const/4 v2, 0x2

    div-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setPivotX(F)V

    .line 403
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setPivotY(F)V

    .line 404
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v1, v2, [F

    fill-array-data v1, :array_ca

    const-string v3, "scaleY"

    invoke-static {v0, v3, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xa6

    .line 405
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 406
    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 407
    iget-object v1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v6, v2, [F

    fill-array-data v6, :array_d2

    invoke-static {v1, v3, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 408
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v6, 0x19f

    .line 409
    invoke-virtual {v1, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 411
    iget-object v3, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v8, v2, [F

    fill-array-data v8, :array_da

    const-string v9, "translationY"

    invoke-static {v3, v9, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 412
    invoke-virtual {v3, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 413
    new-instance v8, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v8}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v3, v8}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 415
    iget-object v8, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v10, v2, [F

    fill-array-data v10, :array_e2

    invoke-static {v8, v9, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    .line 416
    invoke-virtual {v8, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 417
    new-instance v6, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v6}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v8, v6}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 419
    iget-object v6, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v7, v2, [F

    fill-array-data v7, :array_ea

    const-string v9, "alpha"

    invoke-static {v6, v9, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    .line 420
    invoke-virtual {v6, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 422
    iget-object v4, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentBg:Landroid/widget/LinearLayout;

    new-array v5, v2, [F

    fill-array-data v5, :array_f2

    invoke-static {v4, v9, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    const-wide/16 v9, 0x78

    .line 423
    invoke-virtual {v4, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 425
    new-instance v5, Landroid/animation/AnimatorSet;

    invoke-direct {v5}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v7, 0x4

    new-array v7, v7, [Landroid/animation/Animator;

    const/4 v9, 0x0

    aput-object v0, v7, v9

    const/4 v9, 0x1

    aput-object v3, v7, v9

    aput-object v6, v7, v2

    const/4 v2, 0x3

    aput-object v4, v7, v2

    .line 426
    invoke-virtual {v5, v7}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 427
    invoke-virtual {v5, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet$Builder;->after(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 428
    invoke-virtual {v5, v8}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/animation/AnimatorSet$Builder;->after(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 429
    new-instance v0, Lcom/hozonauto/widget/list/FoldListItemView$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/list/FoldListItemView$4;-><init>(Lcom/hozonauto/widget/list/FoldListItemView;)V

    invoke-virtual {v5, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 453
    invoke-virtual {v5}, Landroid/animation/AnimatorSet;->start()V

    :cond_c9
    :goto_c9
    return-void

    :array_ca
    .array-data 4
        0x3f800000    # 1.0f
        0x3f8147ae    # 1.01f
    .end array-data

    :array_d2
    .array-data 4
        0x3f8147ae    # 1.01f
        0x3f800000    # 1.0f
    .end array-data

    :array_da
    .array-data 4
        -0x3da80000    # -54.0f
        0x41400000    # 12.0f
    .end array-data

    :array_e2
    .array-data 4
        0x41400000    # 12.0f
        0x0
    .end array-data

    :array_ea
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_f2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private startOutAnimSetStyleTwo()V
    .registers 11

    .line 458
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d7

    iget-object v1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentBg:Landroid/widget/LinearLayout;

    if-nez v1, :cond_a

    goto/16 :goto_d7

    .line 462
    :cond_a
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v1

    const/4 v2, 0x2

    div-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setPivotX(F)V

    .line 463
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setPivotY(F)V

    .line 464
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v1, v2, [F

    fill-array-data v1, :array_d8

    const-string v3, "scaleY"

    invoke-static {v0, v3, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0x64

    .line 465
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 466
    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 467
    iget-object v1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v6, v2, [F

    fill-array-data v6, :array_e0

    invoke-static {v1, v3, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 468
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v6, 0xa6

    .line 469
    invoke-virtual {v1, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 471
    iget-object v3, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v8, v2, [F

    fill-array-data v8, :array_e8

    const-string v9, "translationY"

    invoke-static {v3, v9, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 472
    invoke-virtual {v3, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 473
    new-instance v4, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v3, v4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 475
    iget-object v4, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v5, v2, [F

    fill-array-data v5, :array_f0

    invoke-static {v4, v9, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 476
    invoke-virtual {v4, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 477
    new-instance v5, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v5}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 479
    iget-object v5, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    new-array v6, v2, [F

    fill-array-data v6, :array_f8

    const-string v7, "alpha"

    invoke-static {v5, v7, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    const-wide/16 v8, 0x96

    .line 480
    invoke-virtual {v5, v8, v9}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 482
    iget-object v6, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentBg:Landroid/widget/LinearLayout;

    new-array v8, v2, [F

    fill-array-data v8, :array_100

    invoke-static {v6, v7, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    const-wide/16 v7, 0x78

    .line 483
    invoke-virtual {v6, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 485
    new-instance v7, Landroid/animation/AnimatorSet;

    invoke-direct {v7}, Landroid/animation/AnimatorSet;-><init>()V

    new-array v2, v2, [Landroid/animation/Animator;

    const/4 v8, 0x0

    aput-object v0, v2, v8

    const/4 v8, 0x1

    aput-object v3, v2, v8

    .line 486
    invoke-virtual {v7, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 487
    invoke-virtual {v7, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet$Builder;->after(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 488
    invoke-virtual {v7, v4}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/animation/AnimatorSet$Builder;->after(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 489
    invoke-virtual {v7, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet$Builder;->after(J)Landroid/animation/AnimatorSet$Builder;

    .line 490
    invoke-virtual {v7, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v0

    const-wide/16 v1, 0x74

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet$Builder;->after(J)Landroid/animation/AnimatorSet$Builder;

    .line 491
    new-instance v0, Lcom/hozonauto/widget/list/FoldListItemView$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/list/FoldListItemView$5;-><init>(Lcom/hozonauto/widget/list/FoldListItemView;)V

    invoke-virtual {v7, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 514
    invoke-virtual {v7}, Landroid/animation/AnimatorSet;->start()V

    :cond_d7
    :goto_d7
    return-void

    :array_d8
    .array-data 4
        0x3f800000    # 1.0f
        0x3f8147ae    # 1.01f
    .end array-data

    :array_e0
    .array-data 4
        0x3f8147ae    # 1.01f
        0x3f800000    # 1.0f
    .end array-data

    :array_e8
    .array-data 4
        0x0
        0x420c0000    # 35.0f
    .end array-data

    :array_f0
    .array-data 4
        0x420c0000    # 35.0f
        -0x3fc00000    # -3.0f
    .end array-data

    :array_f8
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_100
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "child"
        }
    .end annotation

    const/4 v0, -0x1

    .line 105
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/FoldListItemView;->addView(Landroid/view/View;I)V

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

    const/4 p2, -0x1

    .line 110
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 5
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

    .line 120
    iget-object p2, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    if-eqz p2, :cond_9

    const/4 v0, -0x1

    .line 122
    :try_start_5
    invoke-virtual {p2, p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_8} :catch_10

    goto :goto_10

    :cond_9
    const-string p1, "FoldListItemView"

    const-string p2, "addView: fail mContentLayout== null"

    .line 126
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :catch_10
    :goto_10
    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 4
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

    const/4 v0, -0x1

    .line 115
    invoke-virtual {p0, p1, v0, p2}, Lcom/hozonauto/widget/list/FoldListItemView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public closeFolder()V
    .registers 3

    .line 532
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    if-eqz v0, :cond_2a

    iget-object v1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    if-nez v1, :cond_9

    goto :goto_2a

    :cond_9
    const/4 v1, 0x0

    .line 536
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 537
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mStyleType:Ljava/lang/String;

    const-string v1, "2"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 538
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->startOutAnimSetStyleTwo()V

    goto :goto_22

    .line 540
    :cond_1b
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/FoldListItemView;->startOutAnimSet(Landroid/content/Context;)V

    .line 549
    :goto_22
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mFolderStatusListener:Lcom/hozonauto/widget/list/FoldListItemView$IFolderStatusListener;

    if-eqz v0, :cond_29

    .line 550
    invoke-interface {v0}, Lcom/hozonauto/widget/list/FoldListItemView$IFolderStatusListener;->closed()V

    :cond_29
    return-void

    :cond_2a
    :goto_2a
    const-string v0, "FoldListItemView"

    const-string v1, "mCheckBoxFold == null || mContentLayout == null"

    .line 533
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 145
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getIconCDes()Ljava/lang/String;
    .registers 2

    .line 573
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/widget/CheckBox;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 574
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_15
    const-string v0, ""

    return-object v0
.end method

.method public synthetic lambda$initView$0$FoldListItemView(Landroid/view/View;)V
    .registers 3

    .line 326
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mItemClickListener:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_9

    .line 327
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 329
    :cond_9
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_15

    .line 330
    invoke-virtual {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->closeFolder()V

    goto :goto_18

    .line 332
    :cond_15
    invoke-virtual {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->openFolder()V

    :goto_18
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 266
    invoke-super {p0}, Lcom/hozonauto/widget/list/BaseListItemView;->onAttachedToWindow()V

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAttachedToWindow title:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FoldListItemView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/FoldListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 273
    invoke-super {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " title:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FoldListItemView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 276
    iget v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mDrawableResId:I

    if-eqz v0, :cond_32

    .line 277
    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/FoldListItemView;->setBackgroudResId(I)V

    .line 279
    :cond_32
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->setTitleBackgroud()V

    .line 280
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->setContentBackgroud()V

    .line 281
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    if-eqz v0, :cond_49

    .line 282
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->fold_checkbox_selector:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 284
    :cond_49
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_5a

    .line 285
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 287
    :cond_5a
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    if-eqz v0, :cond_6b

    .line 288
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 291
    :cond_6b
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_8b

    .line 292
    sget p1, Lcom/hozon/R$dimen;->body_medium:I

    const/4 v0, 0x1

    new-array v1, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 293
    sget p1, Lcom/hozon/R$dimen;->body_small:I

    new-array v0, v0, [Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    aput-object v1, v0, v3

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_8b
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 150
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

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
            "l",
            "t",
            "r",
            "b"
        }
    .end annotation

    .line 140
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 3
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

    .line 132
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 133
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    .line 134
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    return-void
.end method

.method public openFolder()V
    .registers 3

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "openFolder: mCheckBoxFold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " mContentLayout:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FoldListItemView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    if-eqz v0, :cond_56

    iget-object v1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    if-nez v1, :cond_2b

    goto :goto_56

    :cond_2b
    const/4 v1, 0x1

    .line 383
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 384
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 385
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentBg:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 386
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mStyleType:Ljava/lang/String;

    const-string v1, "2"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 387
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->startInAnimSetStyleTwo()V

    goto :goto_4f

    .line 389
    :cond_48
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/widget/list/FoldListItemView;->startInAnimSetStyleOne(Landroid/content/Context;)V

    .line 392
    :goto_4f
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mFolderStatusListener:Lcom/hozonauto/widget/list/FoldListItemView$IFolderStatusListener;

    if-eqz v0, :cond_56

    .line 393
    invoke-interface {v0}, Lcom/hozonauto/widget/list/FoldListItemView$IFolderStatusListener;->opened()V

    :cond_56
    :goto_56
    return-void
.end method

.method public setBackgroudResId(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawablId"
        }
    .end annotation

    .line 99
    iput p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mDrawableResId:I

    .line 100
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setIconCDes(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconCDes"
        }
    .end annotation

    .line 567
    iput-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mIconCDes:Ljava/lang/String;

    .line 568
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mCheckBoxFold:Landroid/widget/CheckBox;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setItemClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 585
    iput-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mItemClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setStyleType(Lcom/hozonauto/widget/list/FoldListItemView$StyleType;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "style"
        }
    .end annotation

    .line 354
    sget-object v0, Lcom/hozonauto/widget/list/FoldListItemView$StyleType;->TWO:Lcom/hozonauto/widget/list/FoldListItemView$StyleType;

    const-string v1, "2"

    if-ne p1, v0, :cond_8

    move-object p1, v1

    goto :goto_a

    :cond_8
    const-string p1, "1"

    :goto_a
    iput-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mStyleType:Ljava/lang/String;

    .line 355
    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 364
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->setTitleBackgroud()V

    .line 365
    invoke-direct {p0}, Lcom/hozonauto/widget/list/FoldListItemView;->setContentBackgroud()V

    goto :goto_1e

    .line 371
    :cond_19
    sget p1, Lcom/hozon/R$drawable;->bg_dialog_shade_rectangle_shape:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/FoldListItemView;->setBackgroudResId(I)V

    :goto_1e
    return-void
.end method

.method public startOutAnimSet(Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    if-eqz p1, :cond_31

    .line 236
    iget-object v0, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    if-nez v0, :cond_7

    goto :goto_31

    .line 240
    :cond_7
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 241
    sget v1, Lcom/hozon/R$anim;->fold_list_alpha_out:I

    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    check-cast v1, Landroid/view/animation/AlphaAnimation;

    .line 242
    sget v2, Lcom/hozon/R$anim;->fold_list_scale_out:I

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    check-cast p1, Landroid/view/animation/ScaleAnimation;

    .line 243
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 244
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 245
    new-instance p1, Lcom/hozonauto/widget/list/FoldListItemView$3;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/list/FoldListItemView$3;-><init>(Lcom/hozonauto/widget/list/FoldListItemView;)V

    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 261
    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void

    .line 237
    :cond_31
    :goto_31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startOutAnimSet: context="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " mContentLayout:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/hozonauto/widget/list/FoldListItemView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FoldListItemView"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
