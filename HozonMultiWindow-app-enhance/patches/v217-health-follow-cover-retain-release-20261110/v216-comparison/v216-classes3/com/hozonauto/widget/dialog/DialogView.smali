.class public Lcom/hozonauto/widget/dialog/DialogView;
.super Landroid/widget/LinearLayout;
.source "DialogView.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "DialogView"


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private final context:Landroid/content/Context;

.field private hzNestScrollView:Lcom/hozonauto/widget/HzNestScrollView;

.field private mBackIconResId:I

.field private mBtnContainer:Landroid/widget/LinearLayout;

.field private mContentGravity:I

.field private mContentLayout:Landroid/widget/LinearLayout;

.field private mContentTextGravity:I

.field private mFirstBtnListener:Landroid/view/View$OnClickListener;

.field private mHeight:I

.field private mIconBack:Landroid/widget/ImageView;

.field private mIsUsedInFragment:Z

.field private mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

.field private mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

.field private mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

.field protected mPrimaryBtnMaxLines:I

.field private mSecondBtnListener:Landroid/view/View$OnClickListener;

.field private mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

.field protected mSecondaryBtnMaxLines:I

.field private mTvSubTitle:Landroid/widget/TextView;

.field private mTvTitle:Landroid/widget/TextView;

.field private mTypeface:Landroid/graphics/Typeface;

.field private mWidth:I

.field protected primaryDes:Ljava/lang/String;

.field protected secondaryDes:Ljava/lang/String;

.field private standardDialog:Lcom/hozonauto/widget/dialog/StandardDialog;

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

    .line 83
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/dialog/DialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 87
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/dialog/DialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 91
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x3

    .line 65
    iput p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentGravity:I

    const/16 p3, 0x11

    .line 66
    iput p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentTextGravity:I

    const/4 p3, -0x1

    .line 76
    iput p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtnMaxLines:I

    .line 77
    iput p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtnMaxLines:I

    .line 92
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->context:Landroid/content/Context;

    .line 93
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "init uiMode:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " fontScale:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "DialogView"

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    new-instance p3, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p3, v0}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 p3, 0x1

    .line 95
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 96
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/dialog/DialogView;->init(Landroid/util/AttributeSet;)V

    .line 98
    sget p2, Lcom/hozon/R$layout;->common_dialog:I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 99
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/dialog/DialogView;->initView(Landroid/view/View;)V

    .line 100
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/dialog/DialogView;)Landroid/widget/TextView;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/dialog/DialogView;Landroid/widget/TextView;)Ljava/lang/String;
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/dialog/DialogView;->autoSplitText(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/dialog/DialogView;)I
    .registers 1

    .line 47
    iget p0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBackIconResId:I

    return p0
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

    if-eqz p1, :cond_b3

    .line 303
    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_b3

    .line 306
    :cond_10
    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 308
    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    .line 309
    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    const-string v4, "\r"

    .line 311
    invoke-virtual {v1, v4, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 313
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v4, :cond_b3

    .line 314
    array-length v7, v4

    if-gtz v7, :cond_43

    goto/16 :goto_b3

    .line 317
    :cond_43
    array-length v7, v4

    const/4 v8, 0x0

    move v9, v8

    :goto_46
    if-ge v9, v7, :cond_86

    aget-object v10, v4, v9

    .line 318
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    cmpg-float v11, v11, v3

    if-gtz v11, :cond_56

    .line 320
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_80

    :cond_56
    if-nez v10, :cond_59

    return-object v0

    :cond_59
    const/4 v11, 0x0

    move v12, v8

    move v13, v11

    .line 327
    :goto_5c
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v14

    if-eq v12, v14, :cond_80

    .line 328
    invoke-virtual {v10, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 329
    invoke-static {v14}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v15

    add-float/2addr v13, v15

    cmpg-float v15, v13, v3

    if-gtz v15, :cond_77

    .line 331
    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_7d

    .line 333
    :cond_77
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v12, v12, -0x1

    move v13, v11

    :goto_7d
    add-int/lit8 v12, v12, 0x1

    goto :goto_5c

    .line 339
    :cond_80
    :goto_80
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_46

    .line 342
    :cond_86
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_95

    .line 343
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 345
    :cond_95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "autoSplitText: sbNewText.toString()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DialogView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_b3
    :goto_b3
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

    .line 721
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->context:Landroid/content/Context;

    sget-object v1, Lcom/hozon/R$styleable;->StandardDialogStyle:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 724
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 725
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$font;->fzlt_black_simple:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTypeface:Landroid/graphics/Typeface;

    return-void
.end method

.method private initFirstBtn(Ljava/lang/String;II)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "primaryBtnText",
            "primaryBtnStyle",
            "height"
        }
    .end annotation

    .line 684
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 685
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnStyle(I)V

    if-lez p3, :cond_19

    .line 688
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 689
    iput p3, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 690
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_19
    return-void
.end method

.method private initSecondBtn(Ljava/lang/String;II)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "secondaryBtnText",
            "secondaryBtnStyle",
            "height"
        }
    .end annotation

    .line 700
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 701
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnStyle(I)V

    if-lez p3, :cond_19

    .line 704
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 705
    iput p3, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 706
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_19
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

    .line 105
    sget v0, Lcom/hozon/R$id;->tv_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvTitle:Landroid/widget/TextView;

    .line 106
    sget v0, Lcom/hozon/R$id;->tv_subTitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    .line 107
    sget v0, Lcom/hozon/R$id;->layout_content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

    .line 108
    sget v0, Lcom/hozon/R$id;->primary_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/btn/ContainerButton;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    .line 109
    sget v0, Lcom/hozon/R$id;->secondary_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/btn/ContainerButton;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    .line 110
    sget v0, Lcom/hozon/R$id;->dialog_btn_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    .line 111
    sget v0, Lcom/hozon/R$id;->iv_back:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mIconBack:Landroid/widget/ImageView;

    .line 112
    sget v0, Lcom/hozon/R$id;->dialog_scrollView:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/HzNestScrollView;

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->hzNestScrollView:Lcom/hozonauto/widget/HzNestScrollView;

    .line 113
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lcom/hozonauto/widget/dialog/DialogView$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/dialog/DialogView$1;-><init>(Lcom/hozonauto/widget/dialog/DialogView;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method static synthetic lambda$setOnPrimaryBtnClickListener$0(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 540
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$setOnSecondaryBtnClickListener$1(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 553
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method private setScrollViewHeight(IIILandroidx/core/widget/NestedScrollView;)I
    .registers 8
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

    .line 781
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/hozon/R$dimen;->px_180:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    .line 782
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_34:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    int-to-float v1, p3

    cmpl-float v2, v1, p2

    if-ltz v2, :cond_26

    .line 785
    invoke-virtual {p4}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    float-to-int p2, p2

    .line 786
    iput p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 787
    invoke-virtual {p4, p3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5b

    :cond_26
    cmpg-float p2, v1, v0

    if-gtz p2, :cond_50

    .line 789
    invoke-virtual {p4}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    float-to-int p3, v0

    .line 790
    iput p3, p2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 791
    invoke-virtual {p4, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 792
    iget p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentGravity:I

    const/16 p4, 0x11

    if-eq p2, p4, :cond_40

    const/16 p4, 0x10

    if-ne p2, p4, :cond_5b

    .line 793
    :cond_40
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 794
    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 795
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5b

    .line 798
    :cond_50
    invoke-virtual {p4}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 799
    iput p3, p2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 800
    invoke-virtual {p4, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5b
    :goto_5b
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

    .line 358
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_d

    .line 360
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 362
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_19

    .line 363
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 364
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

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

    .line 633
    new-instance v0, Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;-><init>(Landroid/content/Context;)V

    .line 634
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 635
    sget p3, Lcom/hozon/R$dimen;->px_8:I

    const/4 v2, 0x1

    if-ne p4, v2, :cond_1a

    const/16 p3, 0x11

    .line 637
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto :goto_2a

    :cond_1a
    if-lt p5, v2, :cond_2a

    .line 640
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p3

    iput p3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 643
    :cond_2a
    :goto_2a
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 644
    invoke-virtual {v0, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 645
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnStyle(I)V

    .line 646
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 647
    new-instance p1, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$-jU2SGXbK7T-JIFWkTJoOYxaqtc;

    invoke-direct {p1, p0, p5, v0}, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$-jU2SGXbK7T-JIFWkTJoOYxaqtc;-><init>(Lcom/hozonauto/widget/dialog/DialogView;ILcom/hozonauto/widget/btn/ContainerButton;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method protected getContentText()Ljava/lang/String;
    .registers 2

    .line 296
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 297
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

    .line 835
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    return-object v0
.end method

.method public getSecondBtn()Lcom/hozonauto/widget/btn/ContainerButton;
    .registers 2

    .line 831
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    return-object v0
.end method

.method public getSubTitle()Ljava/lang/String;
    .registers 2

    .line 208
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 209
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

    .line 195
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 196
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method protected handleLimitedBtn(Ljava/lang/String;ILjava/lang/String;IZZII)V
    .registers 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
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
            "isSecondBtnClickable",
            "primaryBtnHeight",
            "secondaryBtnHeight"
        }
    .end annotation

    .line 449
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_103

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-nez v0, :cond_a

    goto/16 :goto_103

    .line 452
    :cond_a
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_76:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    .line 453
    sget v1, Lcom/hozon/R$dimen;->px_8:I

    .line 454
    iget v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mWidth:I

    if-lez v2, :cond_2f

    .line 455
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/hozon/R$dimen;->px_56:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    sub-int/2addr v2, v0

    div-int/lit8 v0, v2, 0x2

    .line 457
    :cond_2f
    iget v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtnMaxLines:I

    if-lez v2, :cond_38

    .line 458
    iget-object v3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v3, v2}, Lcom/hozonauto/widget/btn/ContainerButton;->setMaxLines(I)V

    .line 460
    :cond_38
    iget v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtnMaxLines:I

    if-lez v2, :cond_41

    .line 461
    iget-object v3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v3, v2}, Lcom/hozonauto/widget/btn/ContainerButton;->setMaxLines(I)V

    .line 463
    :cond_41
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 464
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v4, -0x2

    if-nez v2, :cond_87

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_87

    .line 465
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 466
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 468
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 469
    iget-object v3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 471
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 472
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 473
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    invoke-direct {p0, p1, p2, p7}, Lcom/hozonauto/widget/dialog/DialogView;->initFirstBtn(Ljava/lang/String;II)V

    .line 475
    invoke-direct {p0, p3, p4, p8}, Lcom/hozonauto/widget/dialog/DialogView;->initSecondBtn(Ljava/lang/String;II)V

    goto :goto_e7

    .line 476
    :cond_87
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, -0x1

    const/16 v2, 0x8

    if-nez v0, :cond_b4

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 477
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p3, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 478
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 479
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 481
    iget-object p4, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p4, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 482
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 p4, 0x1

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 483
    invoke-direct {p0, p1, p2, p7}, Lcom/hozonauto/widget/dialog/DialogView;->initFirstBtn(Ljava/lang/String;II)V

    goto :goto_e7

    .line 484
    :cond_b4
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_d8

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_d8

    .line 485
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 486
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 487
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 488
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    invoke-direct {p0, p3, p4, p8}, Lcom/hozonauto/widget/dialog/DialogView;->initSecondBtn(Ljava/lang/String;II)V

    goto :goto_e7

    .line 491
    :cond_d8
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 492
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 493
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 496
    :goto_e7
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, p5}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 497
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->primaryDes:Ljava/lang/String;

    if-eqz p1, :cond_f5

    .line 498
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 501
    :cond_f5
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, p6}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 502
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->secondaryDes:Ljava/lang/String;

    if-eqz p1, :cond_103

    .line 503
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_103
    :goto_103
    return-void
.end method

.method protected handleMultiBtn([I[Ljava/lang/String;I)V
    .registers 13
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

    .line 588
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 589
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-lez p3, :cond_c

    move v2, v1

    goto :goto_e

    :cond_c
    const/16 v2, 0x8

    :goto_e
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_11
    if-ge v1, p3, :cond_87

    if-eqz p1, :cond_87

    .line 591
    array-length v0, p1

    if-le v0, v1, :cond_87

    .line 592
    aget v4, p1, v1

    if-eqz p2, :cond_87

    .line 597
    array-length v0, p2

    if-le v0, v1, :cond_87

    .line 598
    aget-object v5, p2, v1

    const/4 v0, 0x1

    if-ne p3, v0, :cond_34

    .line 604
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$dimen;->px_146:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    :goto_32
    move v6, v0

    goto :goto_78

    .line 606
    :cond_34
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4b

    add-int/lit8 v0, p3, -0x1

    mul-int/lit8 v0, v0, 0x18

    rsub-int v0, v0, 0x2c0

    int-to-float v0, v0

    .line 607
    invoke-static {v0}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v0

    div-int/2addr v0, p3

    goto :goto_32

    .line 609
    :cond_4b
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$dimen;->px_192:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->context:Landroid/content/Context;

    .line 610
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_16:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    add-int/lit8 v2, p3, -0x1

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/DialogView;->context:Landroid/content/Context;

    .line 611
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v6, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    mul-int/2addr v2, v3

    sub-int/2addr v0, v2

    div-int/2addr v0, p3

    goto :goto_32

    :goto_78
    move-object v3, p0

    move v7, p3

    move v8, v1

    .line 614
    invoke-virtual/range {v3 .. v8}, Lcom/hozonauto/widget/dialog/DialogView;->buildBtn(ILjava/lang/String;III)Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object v0

    .line 615
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_87
    return-void
.end method

.method public synthetic lambda$buildBtn$2$DialogView(ILcom/hozonauto/widget/btn/ContainerButton;Landroid/view/View;)V
    .registers 4

    .line 648
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    if-eqz p3, :cond_9

    add-int/lit8 p1, p1, 0x1

    .line 649
    invoke-interface {p3, p1, p2}, Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;->onClick(ILandroid/view/View;)V

    :cond_9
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

    .line 402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " title:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/DialogView;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DialogView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 404
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    if-eqz v0, :cond_39

    .line 405
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/DialogView;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 407
    :cond_39
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_48

    .line 408
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/DialogView;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 410
    :cond_48
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_57

    .line 411
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/DialogView;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 413
    :cond_57
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->dialog_bg:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 414
    iget v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBackIconResId:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/hozonauto/widget/dialog/DialogView;->setBackIconRes(ILjava/lang/String;)V

    .line 415
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->hzNestScrollView:Lcom/hozonauto/widget/HzNestScrollView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/HzNestScrollView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 417
    :cond_6f
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_bd

    .line 419
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_89

    .line 420
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    .line 421
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 422
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    :cond_89
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_9b

    .line 426
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->body_small:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 428
    :cond_9b
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_ac

    .line 429
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->body_medium:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 431
    :cond_ac
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_bd

    .line 432
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->body_small:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 435
    :cond_bd
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_c4

    .line 436
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 438
    :cond_c4
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_cb

    .line 439
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_cb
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

    .line 515
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 517
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p1

    .line 518
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p2

    if-ge p1, p2, :cond_29

    .line 519
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p3

    if-nez p3, :cond_29

    .line 520
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 521
    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 522
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/DialogView;->getPrimaryBtn()Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_42

    :cond_29
    if-ge p2, p1, :cond_42

    .line 523
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p2

    if-nez p2, :cond_42

    .line 524
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 525
    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 526
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/DialogView;->getSecondBtn()Lcom/hozonauto/widget/btn/ContainerButton;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_42
    :goto_42
    return-void
.end method

.method protected onMeasure(II)V
    .registers 16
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

    const/4 v0, 0x0

    .line 734
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_a

    return-void

    .line 736
    :cond_a
    iget v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mWidth:I

    if-lez v2, :cond_18

    .line 737
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    .line 738
    iget v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mWidth:I

    invoke-static {v2, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    :cond_18
    const/4 v8, 0x0

    const/4 v2, 0x0

    move v9, v0

    move v10, v9

    move-object v11, v2

    .line 741
    :goto_1d
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_5a

    .line 742
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v12

    move v4, p1

    move v5, v8

    move v6, p2

    .line 743
    invoke-virtual/range {v2 .. v7}, Landroid/widget/LinearLayout;->measureChildWithMargins(Landroid/view/View;IIII)V

    .line 744
    instance-of v2, v12, Landroidx/core/widget/NestedScrollView;

    if-eqz v2, :cond_3f

    .line 746
    move-object v3, v12

    check-cast v3, Landroidx/core/widget/NestedScrollView;

    .line 747
    iget-object v4, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v4

    move-object v11, v3

    move v10, v4

    .line 749
    :cond_3f
    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_57

    instance-of v3, v12, Landroid/widget/ImageView;

    if-nez v3, :cond_57

    if-eqz v2, :cond_52

    .line 751
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v2

    goto :goto_56

    .line 753
    :cond_52
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    :goto_56
    add-int/2addr v9, v2

    :cond_57
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    :cond_5a
    if-eqz v11, :cond_60

    .line 758
    invoke-direct {p0, p2, v9, v10, v11}, Lcom/hozonauto/widget/dialog/DialogView;->setScrollViewHeight(IIILandroidx/core/widget/NestedScrollView;)I

    move-result p2

    .line 761
    :cond_60
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 763
    new-instance p1, Lcom/hozonauto/widget/dialog/DialogView$3;

    invoke-direct {p1, p0}, Lcom/hozonauto/widget/dialog/DialogView$3;-><init>(Lcom/hozonauto/widget/dialog/DialogView;)V

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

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

    .line 676
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    return-void
.end method

.method public setBackIconCdes(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cdes"
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mIconBack:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    .line 149
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method protected setBackIconClickListener(Lcom/hozonauto/widget/interfaces/IIconClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-eqz p1, :cond_e

    .line 161
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mIconBack:Landroid/widget/ImageView;

    if-eqz v0, :cond_e

    .line 162
    new-instance v1, Lcom/hozonauto/widget/dialog/DialogView$2;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/widget/dialog/DialogView$2;-><init>(Lcom/hozonauto/widget/dialog/DialogView;Lcom/hozonauto/widget/interfaces/IIconClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    return-void
.end method

.method public setBackIconRes(ILjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "res",
            "cdes"
        }
    .end annotation

    .line 134
    iput p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBackIconResId:I

    .line 135
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mIconBack:Landroid/widget/ImageView;

    if-eqz v0, :cond_29

    if-eqz p1, :cond_1d

    const/4 v1, 0x0

    .line 137
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 138
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mIconBack:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 139
    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/dialog/DialogView;->setBackIconCdes(Ljava/lang/String;)V

    goto :goto_29

    :cond_1d
    const/16 p1, 0x8

    .line 141
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 142
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mIconBack:Landroid/widget/ImageView;

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_29
    :goto_29
    return-void
.end method

.method protected setBackIconVisible(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mIconBack:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    .line 156
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_7
    return-void
.end method

.method public setBtnDescription(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "primaryDes",
            "secondaryDes"
        }
    .end annotation

    .line 849
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->primaryDes:Ljava/lang/String;

    .line 850
    iput-object p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->secondaryDes:Ljava/lang/String;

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

    .line 660
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_19

    if-ltz p1, :cond_19

    .line 661
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lt p1, v0, :cond_d

    goto :goto_19

    .line 664
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/btn/ContainerButton;

    .line 665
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

    .line 371
    iput p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentGravity:I

    .line 372
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentLayout:Landroid/widget/LinearLayout;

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

    .line 271
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 274
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    if-nez v0, :cond_58

    .line 275
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    .line 276
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 277
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 279
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    sget v1, Lcom/hozon/R$style;->HozonTheme_TextAppearance_Body_Small_Regular:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 280
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->body_small:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 281
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/DialogView;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 282
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    iget v1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentTextGravity:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 283
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/dialog/DialogView;->addContentView(Landroid/view/View;)V

    .line 285
    :cond_58
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->tvContent:Landroid/widget/TextView;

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

    .line 289
    iput p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mContentTextGravity:I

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

    .line 510
    iput-boolean p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mIsUsedInFragment:Z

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

    .line 538
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_e

    if-eqz p1, :cond_e

    .line 539
    new-instance v1, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$uwESVudQvVXcyQ0-iP-TyZwGn7M;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$uwESVudQvVXcyQ0-iP-TyZwGn7M;-><init>(Landroid/view/View$OnClickListener;)V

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

    .line 551
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_e

    if-eqz p1, :cond_e

    .line 552
    new-instance v1, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$fjkNFfb6u9zd4eckjJCydR0JGSA;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/dialog/-$$Lambda$DialogView$fjkNFfb6u9zd4eckjJCydR0JGSA;-><init>(Landroid/view/View$OnClickListener;)V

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

    .line 811
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_c

    .line 812
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 813
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/hozonauto/widget/btn/ContainerButton;->mIsInDialog:Z

    :cond_c
    return-void
.end method

.method protected setPrimaryBtnMaxLine(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxLine"
        }
    .end annotation

    .line 376
    iput p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtnMaxLines:I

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

    .line 564
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_d

    .line 565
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

    .line 823
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_c

    .line 824
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 825
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/hozonauto/widget/btn/ContainerButton;->mIsInDialog:Z

    :cond_c
    return-void
.end method

.method protected setSecondaryBtnMaxLine(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxLine"
        }
    .end annotation

    .line 380
    iput p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtnMaxLines:I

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

    .line 576
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_d

    .line 577
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public setStandardDialog(Lcom/hozonauto/widget/dialog/StandardDialog;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dialog"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->standardDialog:Lcom/hozonauto/widget/dialog/StandardDialog;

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

    .line 221
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 224
    :cond_5
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 225
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 226
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1e

    .line 228
    :cond_17
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1e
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

    .line 240
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_c

    const/4 p1, 0x0

    .line 244
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_11

    :cond_c
    const/16 p1, 0x8

    .line 246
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

    .line 178
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvTitle:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 181
    :cond_5
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 182
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 183
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1e

    .line 185
    :cond_17
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mTvTitle:Landroid/widget/TextView;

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

    .line 840
    iput p1, p0, Lcom/hozonauto/widget/dialog/DialogView;->mWidth:I

    .line 841
    iput p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mHeight:I

    .line 842
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setWidthAndHeight: mWdith ="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "mHeight="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/dialog/DialogView;->mHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DialogView"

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

    .line 388
    :try_start_0
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 389
    sget v1, Lcom/hozon/R$anim;->dialog_alpha_in:I

    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    check-cast v1, Landroid/view/animation/AlphaAnimation;

    .line 390
    sget v2, Lcom/hozon/R$anim;->dialog_scale_in:I

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    check-cast p1, Landroid/view/animation/ScaleAnimation;

    .line 391
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 392
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 393
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1f} :catch_20

    goto :goto_3e

    :catch_20
    move-exception p1

    .line 395
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startDialogInAnim: e.getmessage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DialogView"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3e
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

    .line 257
    :cond_3
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 258
    sget v1, Lcom/hozon/R$anim;->dialog_alpha_out:I

    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    check-cast v1, Landroid/view/animation/AlphaAnimation;

    .line 259
    sget v2, Lcom/hozon/R$anim;->dialog_scale_out:I

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    check-cast p1, Landroid/view/animation/ScaleAnimation;

    .line 260
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 261
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 262
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
