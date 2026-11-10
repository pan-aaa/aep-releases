.class public Lcom/hozonauto/widget/dialog/InputDialogView;
.super Landroid/widget/LinearLayout;
.source "InputDialogView.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "InputDialogView"


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private final context:Landroid/content/Context;

.field private hzNestScrollView:Lcom/hozonauto/widget/HzNestScrollView;

.field private mBtnContainer:Landroid/widget/LinearLayout;

.field private mContentGravity:I

.field private mContentLayout:Landroid/widget/LinearLayout;

.field private mContentTextGravity:I

.field private mFirstBtnListener:Landroid/view/View$OnClickListener;

.field private mHeight:I

.field private mIsUsedInFragment:Z

.field private mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

.field private mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

.field private mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

.field private mSecondBtnListener:Landroid/view/View$OnClickListener;

.field private mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

.field private mTvSubTitle:Landroid/widget/TextView;

.field private mTvTitle:Landroid/widget/TextView;

.field private mTypeface:Landroid/graphics/Typeface;

.field private mWidth:I

.field private tvContent:Landroid/widget/TextView;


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

    .line 72
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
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

    .line 76
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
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

    .line 80
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x3

    .line 62
    iput p3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentGravity:I

    const/16 p3, 0x11

    .line 63
    iput p3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentTextGravity:I

    .line 81
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->context:Landroid/content/Context;

    .line 82
    new-instance p3, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p3, v0}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 p3, 0x1

    .line 83
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 84
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/dialog/InputDialogView;->init(Landroid/util/AttributeSet;)V

    .line 86
    sget p2, Lcom/hozon/R$layout;->input_dialog:I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 87
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/dialog/InputDialogView;->initView(Landroid/view/View;)V

    .line 88
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/dialog/InputDialogView;)Landroid/widget/TextView;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/dialog/InputDialogView;Landroid/widget/TextView;)Ljava/lang/String;
    .registers 2

    .line 44
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/dialog/InputDialogView;->autoSplitText(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/dialog/InputDialogView;)Lcom/hozonauto/widget/btn/ContainerButton;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/widget/dialog/InputDialogView;)Landroid/content/Context;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->context:Landroid/content/Context;

    return-object p0
.end method

.method private autoSplitText(Landroid/widget/TextView;)Ljava/lang/String;
    .registers 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "tv"
        }
    .end annotation

    const-string v0, ""

    if-eqz p1, :cond_b7

    .line 288
    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_b7

    .line 291
    :cond_10
    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n"

    .line 292
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 294
    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    .line 295
    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    const-string v5, "\r"

    .line 297
    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 299
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v5, :cond_b7

    .line 300
    array-length v7, v5

    if-gtz v7, :cond_47

    goto/16 :goto_b7

    .line 303
    :cond_47
    array-length v7, v5

    const/4 v8, 0x0

    move v9, v8

    :goto_4a
    if-ge v9, v7, :cond_8a

    aget-object v10, v5, v9

    .line 304
    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    cmpg-float v11, v11, v4

    if-gtz v11, :cond_5a

    .line 306
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_84

    :cond_5a
    if-nez v10, :cond_5d

    return-object v0

    :cond_5d
    const/4 v11, 0x0

    move v12, v8

    move v13, v11

    .line 313
    :goto_60
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v14

    if-eq v12, v14, :cond_84

    .line 314
    invoke-virtual {v10, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 315
    invoke-static {v14}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v15

    add-float/2addr v13, v15

    cmpg-float v15, v13, v4

    if-gtz v15, :cond_7b

    .line 317
    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_81

    .line 319
    :cond_7b
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v12, v12, -0x1

    move v13, v11

    :goto_81
    add-int/lit8 v12, v12, 0x1

    goto :goto_60

    .line 325
    :cond_84
    :goto_84
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_4a

    .line 328
    :cond_8a
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_99

    .line 329
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 331
    :cond_99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "autoSplitText: sbNewText.toString()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InputDialogView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_b7
    :goto_b7
    return-object v0
.end method

.method private init(Landroid/util/AttributeSet;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    .line 629
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->context:Landroid/content/Context;

    sget-object v1, Lcom/hozon/R$styleable;->StandardDialogStyle:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 632
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 633
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$font;->fzlt_black_simple:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTypeface:Landroid/graphics/Typeface;

    return-void
.end method

.method private initFirstBtn(Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "primaryBtnText",
            "primaryBtnStyle"
        }
    .end annotation

    .line 607
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 608
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnStyle(I)V

    return-void
.end method

.method private initSecondBtn(Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "secondaryBtnText",
            "secondaryBtnStyle"
        }
    .end annotation

    .line 616
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 617
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnStyle(I)V

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 93
    sget v0, Lcom/hozon/R$id;->tv_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvTitle:Landroid/widget/TextView;

    .line 94
    sget v0, Lcom/hozon/R$id;->tv_subTitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    .line 95
    sget v0, Lcom/hozon/R$id;->layout_content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    .line 96
    sget v0, Lcom/hozon/R$id;->primary_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/btn/ContainerButton;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    .line 97
    sget v0, Lcom/hozon/R$id;->secondary_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/btn/ContainerButton;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    .line 98
    sget v0, Lcom/hozon/R$id;->dialog_btn_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    .line 99
    sget v0, Lcom/hozon/R$id;->dialog_scrollView:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/HzNestScrollView;

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->hzNestScrollView:Lcom/hozonauto/widget/HzNestScrollView;

    .line 100
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/InputDialogView;->setFontFaimily()V

    .line 101
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lcom/hozonauto/widget/dialog/InputDialogView$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/dialog/InputDialogView$1;-><init>(Lcom/hozonauto/widget/dialog/InputDialogView;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method static synthetic lambda$setOnPrimaryBtnClickListener$0(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 464
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$setOnSecondaryBtnClickListener$1(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 477
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method private setFontFaimily()V
    .registers 4

    .line 143
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_16:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLineHeight(I)V

    .line 144
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_14:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLineHeight(I)V

    return-void
.end method

.method private setScrollViewHeight(IIILandroidx/core/widget/NestedScrollView;)I
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "heightMeasureSpec",
            "childTotalHeight",
            "actualScrollViewHeight",
            "scrollView"
        }
    .end annotation

    .line 685
    sget v0, Lcom/hozon/R$dimen;->px_36:I

    .line 686
    sget v1, Lcom/hozon/R$dimen;->px_8:I

    .line 688
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    add-int/2addr p2, v0

    .line 691
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$dimen;->px_260:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    .line 692
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_102:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, -0x1

    if-lt p2, v0, :cond_40

    sub-int/2addr p2, p3

    sub-int p1, v0, p2

    .line 697
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 698
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 699
    invoke-virtual {p4, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 701
    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    goto :goto_93

    :cond_40
    const/16 v0, 0x11

    if-ge p2, v2, :cond_6e

    sub-int/2addr p2, p3

    sub-int p1, v2, p2

    .line 708
    invoke-virtual {p4}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 709
    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 710
    invoke-virtual {p4, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 711
    iget p2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentGravity:I

    if-eq p2, v0, :cond_5a

    const/16 p3, 0x10

    if-ne p2, p3, :cond_69

    .line 712
    :cond_5a
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 713
    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 714
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 716
    :cond_69
    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    goto :goto_93

    .line 719
    :cond_6e
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 720
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 721
    invoke-virtual {p4, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 723
    iget p2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentGravity:I

    if-ne p2, v0, :cond_93

    .line 724
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 725
    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 726
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_93
    :goto_93
    return p1
.end method


# virtual methods
.method protected addContentView(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentView"
        }
    .end annotation

    if-eqz p1, :cond_19

    .line 344
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_d

    .line 346
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 348
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_19

    .line 349
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 350
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_19
    return-void
.end method

.method public buildBtn(ILjava/lang/String;III)Lcom/hozonauto/widget/btn/ContainerButton;
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "btnStyle",
            "btnText",
            "btnWidth",
            "btnNum",
            "btnIndex"
        }
    .end annotation

    .line 556
    new-instance v0, Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;-><init>(Landroid/content/Context;)V

    .line 557
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 558
    sget p3, Lcom/hozon/R$dimen;->px_8:I

    const/4 v2, 0x1

    if-ne p4, v2, :cond_1a

    const/16 p3, 0x11

    .line 560
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto :goto_2a

    :cond_1a
    if-lt p5, v2, :cond_2a

    .line 563
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p3

    iput p3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 566
    :cond_2a
    :goto_2a
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 567
    invoke-virtual {v0, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 568
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnStyle(I)V

    .line 569
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 570
    new-instance p1, Lcom/hozonauto/widget/dialog/-$$Lambda$InputDialogView$Fva6LyB_5f3kDw6ou22na4eq0NU;

    invoke-direct {p1, p0, p5, v0}, Lcom/hozonauto/widget/dialog/-$$Lambda$InputDialogView$Fva6LyB_5f3kDw6ou22na4eq0NU;-><init>(Lcom/hozonauto/widget/dialog/InputDialogView;ILcom/hozonauto/widget/btn/ContainerButton;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method protected getContentText()Ljava/lang/String;
    .registers 2

    .line 281
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 282
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public getPrimaryBtn()Lcom/hozonauto/widget/btn/ContainerButton;
    .registers 2

    .line 763
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    return-object v0
.end method

.method public getSecondBtn()Lcom/hozonauto/widget/btn/ContainerButton;
    .registers 2

    .line 759
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    return-object v0
.end method

.method public getSubTitle()Ljava/lang/String;
    .registers 2

    .line 184
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 185
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 171
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 172
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method protected handleLimitedBtn(Ljava/lang/String;ILjava/lang/String;IZZ)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "primaryBtnText",
            "primaryBtnStyle",
            "secondaryBtnText",
            "secondaryBtnStyle",
            "isPrimaryBtnClickable",
            "isSecondBtnClickable"
        }
    .end annotation

    .line 410
    sget v0, Lcom/hozon/R$dimen;->px_76:I

    .line 411
    sget v1, Lcom/hozon/R$dimen;->px_8:I

    .line 412
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, -0x2

    const/4 v4, 0x0

    if-nez v2, :cond_51

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_51

    .line 413
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 414
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 416
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 417
    iget-object v4, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 419
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-direct {v2, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 420
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 421
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/dialog/InputDialogView;->initFirstBtn(Ljava/lang/String;I)V

    .line 423
    invoke-direct {p0, p3, p4}, Lcom/hozonauto/widget/dialog/InputDialogView;->initSecondBtn(Ljava/lang/String;I)V

    goto :goto_ac

    .line 424
    :cond_51
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, -0x1

    const/16 v2, 0x8

    if-nez v0, :cond_7e

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 425
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 426
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 427
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 428
    iget-object p4, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p4, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 p4, 0x1

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 430
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/dialog/InputDialogView;->initFirstBtn(Ljava/lang/String;I)V

    goto :goto_ac

    .line 431
    :cond_7e
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a2

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a2

    .line 432
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 433
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 434
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 435
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 436
    invoke-direct {p0, p3, p4}, Lcom/hozonauto/widget/dialog/InputDialogView;->initSecondBtn(Ljava/lang/String;I)V

    goto :goto_ac

    .line 438
    :cond_a2
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 439
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 441
    :goto_ac
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz p1, :cond_b3

    .line 442
    invoke-virtual {p1, p5}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 445
    :cond_b3
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz p1, :cond_ba

    .line 446
    invoke-virtual {p1, p6}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    :cond_ba
    return-void
.end method

.method protected handleMultiBtn([I[Ljava/lang/String;I)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mBtnStyleArray",
            "mBtnTextArray",
            "mBtnNum"
        }
    .end annotation

    .line 512
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    :goto_6
    if-ge v0, p3, :cond_7c

    if-eqz p1, :cond_7c

    .line 514
    array-length v1, p1

    if-le v1, v0, :cond_7c

    .line 515
    aget v2, p1, v0

    if-eqz p2, :cond_7c

    .line 520
    array-length v1, p2

    if-le v1, v0, :cond_7c

    .line 521
    aget-object v3, p2, v0

    const/4 v1, 0x1

    if-ne p3, v1, :cond_29

    .line 527
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v4, Lcom/hozon/R$dimen;->px_146:I

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    :goto_27
    move v4, v1

    goto :goto_6d

    .line 529
    :cond_29
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_40

    add-int/lit8 v1, p3, -0x1

    mul-int/lit8 v1, v1, 0x18

    rsub-int v1, v1, 0x2c0

    int-to-float v1, v1

    .line 530
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v1

    div-int/2addr v1, p3

    goto :goto_27

    .line 532
    :cond_40
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v4, Lcom/hozon/R$dimen;->px_192:I

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->context:Landroid/content/Context;

    .line 533
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->px_16:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr v1, v4

    add-int/lit8 v4, p3, -0x1

    iget-object v5, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->context:Landroid/content/Context;

    .line 534
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v5

    mul-int/2addr v4, v5

    sub-int/2addr v1, v4

    div-int/2addr v1, p3

    goto :goto_27

    :goto_6d
    move-object v1, p0

    move v5, p3

    move v6, v0

    .line 537
    invoke-virtual/range {v1 .. v6}, Lcom/hozonauto/widget/dialog/InputDialogView;->buildBtn(ILjava/lang/String;III)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v1

    .line 538
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_7c
    return-void
.end method

.method public synthetic lambda$buildBtn$2$InputDialogView(ILcom/hozonauto/widget/btn/ContainerButton;Landroid/view/View;)V
    .registers 4

    .line 571
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    if-eqz p3, :cond_9

    add-int/lit8 p1, p1, 0x1

    .line 572
    invoke-interface {p3, p1, p2}, Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;->onClick(ILandroid/view/View;)V

    :cond_9
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " title:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/InputDialogView;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InputDialogView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 381
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_3b

    .line 382
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 384
    :cond_3b
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_4c

    .line 385
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 387
    :cond_4c
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    if-eqz v0, :cond_5d

    .line 388
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->com_dialog_text_content_color:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 390
    :cond_5d
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->dialog_bg:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 391
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->hzNestScrollView:Lcom/hozonauto/widget/HzNestScrollView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/HzNestScrollView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 393
    :cond_6f
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_9d

    .line 394
    sget v0, Lcom/hozon/R$dimen;->body_medium:I

    const/4 v1, 0x1

    new-array v2, v1, [Landroid/widget/TextView;

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvTitle:Landroid/widget/TextView;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 395
    sget v0, Lcom/hozon/R$dimen;->body_small:I

    const/4 v2, 0x2

    new-array v2, v2, [Landroid/widget/TextView;

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    aput-object v3, v2, v1

    invoke-static {v0, v2}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 397
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->autoSplitText(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 399
    :cond_9d
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_a4

    .line 400
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 402
    :cond_a4
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_ab

    .line 403
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_ab
    return-void
.end method

.method protected onMeasure(II)V
    .registers 12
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

    const-string v0, "InputDialogView"

    const-string v1, "onMeasure: is called"

    .line 639
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 643
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_11

    return-void

    .line 645
    :cond_11
    iget v2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mWidth:I

    if-lez v2, :cond_1f

    .line 646
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    .line 647
    iget v2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mWidth:I

    invoke-static {v2, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 650
    :cond_1f
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    const/4 v2, 0x0

    move v3, v0

    move-object v4, v2

    move v2, v3

    .line 651
    :goto_26
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v0, v5, :cond_51

    .line 652
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 653
    instance-of v6, v5, Landroidx/core/widget/NestedScrollView;

    if-eqz v6, :cond_41

    .line 655
    invoke-virtual {v5, p1, p2}, Landroid/view/View;->measure(II)V

    .line 656
    move-object v3, v5

    check-cast v3, Landroidx/core/widget/NestedScrollView;

    .line 657
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    move v8, v4

    move-object v4, v3

    move v3, v8

    .line 661
    :cond_41
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    const/16 v7, 0x8

    if-eq v6, v7, :cond_4e

    .line 662
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    add-int/2addr v2, v5

    :cond_4e
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    :cond_51
    if-eqz v4, :cond_57

    .line 666
    invoke-direct {p0, p2, v2, v3, v4}, Lcom/hozonauto/widget/dialog/InputDialogView;->setScrollViewHeight(IIILandroidx/core/widget/NestedScrollView;)I

    move-result p2

    .line 670
    :cond_57
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public registerMultiBtnClickListener(Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 599
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    return-void
.end method

.method public setBtnText(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "index",
            "text"
        }
    .end annotation

    .line 583
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_19

    if-ltz p1, :cond_19

    .line 584
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lt p1, v0, :cond_d

    goto :goto_19

    .line 587
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/btn/ContainerButton;

    .line 588
    invoke-virtual {p1, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    nop

    :cond_19
    :goto_19
    return-void
.end method

.method protected setContentGravity(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 362
    iput p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentGravity:I

    .line 363
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-void
.end method

.method protected setContentText(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "content"
        }
    .end annotation

    .line 248
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 251
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    if-nez v0, :cond_75

    .line 252
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    .line 253
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 254
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 258
    sget v0, Lcom/hozon/R$color;->com_dialog_text_content_color:I

    .line 259
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->font_size_7:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    .line 260
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 261
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 262
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_60

    .line 263
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_10:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLineHeight(I)V

    goto :goto_69

    .line 265
    :cond_60
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    const/4 v1, 0x0

    const v2, 0x3f8ccccd    # 1.1f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 267
    :goto_69
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    iget v1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentTextGravity:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 268
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/dialog/InputDialogView;->addContentView(Landroid/view/View;)V

    .line 270
    :cond_75
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected setContentTextGravity(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 274
    iput p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mContentTextGravity:I

    return-void
.end method

.method public setIsUsedInFragment(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isUsedInFragment"
        }
    .end annotation

    .line 452
    iput-boolean p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mIsUsedInFragment:Z

    return-void
.end method

.method protected setOnPrimaryBtnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 462
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_e

    if-eqz p1, :cond_e

    .line 463
    new-instance v1, Lcom/hozonauto/widget/dialog/-$$Lambda$InputDialogView$pvmZHHOvSi9vFtbfQDsGn3aWNTE;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/dialog/-$$Lambda$InputDialogView$pvmZHHOvSi9vFtbfQDsGn3aWNTE;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    return-void
.end method

.method protected setOnSecondaryBtnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 475
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_e

    if-eqz p1, :cond_e

    .line 476
    new-instance v1, Lcom/hozonauto/widget/dialog/-$$Lambda$InputDialogView$o2u2K8ApXuOCMcmAagvFeiCjUls;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/dialog/-$$Lambda$InputDialogView$o2u2K8ApXuOCMcmAagvFeiCjUls;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    return-void
.end method

.method public setPrimaryBtnClickable(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickable"
        }
    .end annotation

    .line 738
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_c

    .line 739
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 740
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/hozonauto/widget/btn/ContainerButton;->mIsInDialog:Z

    :cond_c
    return-void
.end method

.method protected setPrimaryBtnText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "btnText"
        }
    .end annotation

    .line 488
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_d

    .line 489
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public setSecondaryBtnClickable(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickable"
        }
    .end annotation

    .line 751
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_c

    .line 752
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 753
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/hozonauto/widget/btn/ContainerButton;->mIsInDialog:Z

    :cond_c
    return-void
.end method

.method public setSecondaryBtnText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "btnText"
        }
    .end annotation

    .line 500
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_d

    .line 501
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public setSubTitle(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 200
    :cond_5
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 201
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 202
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1d

    .line 204
    :cond_17
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1d
    return-void
.end method

.method public setSubTitleVisible(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isVisible"
        }
    .end annotation

    .line 216
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_c

    const/4 p1, 0x0

    .line 220
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_11

    :cond_c
    const/16 p1, 0x8

    .line 222
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_11
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvTitle:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 157
    :cond_5
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 158
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 159
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1e

    .line 161
    :cond_17
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mTvTitle:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1e
    return-void
.end method

.method public setWidthAndHeight(II)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    .line 767
    iput p1, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mWidth:I

    .line 768
    iput p2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mHeight:I

    .line 769
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setWidthAndHeight: mWdith ="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "mHeight="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/dialog/InputDialogView;->mHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "InputDialogView"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public startDialogInAnim(Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 370
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 371
    sget v1, Lcom/hozon/R$anim;->dialog_alpha_in:I

    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    check-cast v1, Landroid/view/animation/AlphaAnimation;

    .line 372
    sget v2, Lcom/hozon/R$anim;->dialog_scale_in:I

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    check-cast p1, Landroid/view/animation/ScaleAnimation;

    .line 373
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 374
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 375
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public startDialogOutAnim(Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 233
    :cond_3
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 234
    sget v1, Lcom/hozon/R$anim;->dialog_alpha_out:I

    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    check-cast v1, Landroid/view/animation/AlphaAnimation;

    .line 235
    sget v2, Lcom/hozon/R$anim;->dialog_scale_out:I

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    check-cast p1, Landroid/view/animation/ScaleAnimation;

    .line 236
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 237
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    const/4 p1, 0x1

    .line 238
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V

    .line 239
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
