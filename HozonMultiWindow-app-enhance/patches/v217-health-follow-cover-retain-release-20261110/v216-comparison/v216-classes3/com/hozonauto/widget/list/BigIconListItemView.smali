.class public Lcom/hozonauto/widget/list/BigIconListItemView;
.super Lcom/hozonauto/widget/list/BaseListItemView;
.source "BigIconListItemView.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "BigIconListItemView"


# instance fields
.field private final configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private mAssitResId:I

.field private mBigIconResId:I

.field private mContentDescription:Ljava/lang/String;

.field private mEndIconCDesc:Ljava/lang/String;

.field private mEndLeftIconCDesc:Ljava/lang/String;

.field private mEndLeftIconResId:I

.field private mEndLeftText:Ljava/lang/String;

.field private mItemClickListener:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;

.field private mIvAssitIcon:Landroid/widget/ImageView;

.field private mIvBigIcon:Landroid/widget/ImageView;

.field private mIvEndLeftIcon:Landroid/widget/ImageView;

.field private mLayoutAssist:Landroid/widget/LinearLayout;

.field private mTvEndLeft:Landroid/widget/TextView;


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

    .line 50
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 54
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 58
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/list/BaseListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, ""

    .line 42
    iput-object p3, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mContentDescription:Ljava/lang/String;

    .line 59
    new-instance p3, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p3, v0}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p3, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 p3, 0x1

    .line 60
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 61
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/list/BigIconListItemView;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 62
    sget p2, Lcom/hozon/R$layout;->double_line_item:I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 63
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BigIconListItemView;->bindUI(Landroid/view/View;)V

    .line 64
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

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

    .line 69
    sget-object v0, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 70
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_title:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    .line 71
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_leftIcon:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mBigIconResId:I

    .line 72
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_assitIcon:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mAssitResId:I

    .line 73
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_assitText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    .line 74
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_endLeftText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndLeftText:Ljava/lang/String;

    .line 75
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_endLeftIcon:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndLeftIconResId:I

    .line 76
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_endText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndText:Ljava/lang/String;

    .line 77
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_endIcon:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndIconResId:I

    .line 78
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_endLeftIconCDesc:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndLeftIconCDesc:Ljava/lang/String;

    .line 79
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_endIconCDesc:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndIconCDesc:Ljava/lang/String;

    .line 80
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_maxCharSize:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mMaxCharSize:I

    .line 81
    sget p2, Lcom/hozon/R$styleable;->DoubleLineBigIconItemViewStyle_hz_charConvertSize:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mCharConvertSize:I

    .line 82
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 83
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_7c

    .line 84
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mContentDescription:Ljava/lang/String;

    .line 86
    :cond_7c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "$HozonWidget_BigIconListItemView"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$setBigIconClickListener$1(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 212
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$setEndIconClickListener$4(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 250
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$setEndLeftIconClickListener$3(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 237
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$setIvAssitClickListener$2(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 224
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method private setIcon(ILandroid/widget/ImageView;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "iconResId",
            "icon"
        }
    .end annotation

    if-nez p2, :cond_3

    return-void

    :cond_3
    if-eqz p1, :cond_15

    const/4 v0, 0x0

    .line 294
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 295
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1a

    :cond_15
    const/16 p1, 0x8

    .line 297
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1a
    return-void
.end method


# virtual methods
.method protected bindUI(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 135
    :cond_3
    new-instance v0, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$KHzhdqshYNnoZFwRhG0XumqXqQk;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$KHzhdqshYNnoZFwRhG0XumqXqQk;-><init>(Lcom/hozonauto/widget/list/BigIconListItemView;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    sget v0, Lcom/hozon/R$id;->tv_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    .line 141
    sget v0, Lcom/hozon/R$id;->iv_left_big_icon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvBigIcon:Landroid/widget/ImageView;

    .line 142
    sget v0, Lcom/hozon/R$id;->iv_assist:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvAssitIcon:Landroid/widget/ImageView;

    .line 144
    sget v0, Lcom/hozon/R$id;->tv_end_left:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mTvEndLeft:Landroid/widget/TextView;

    .line 145
    sget v0, Lcom/hozon/R$id;->iv_end_left:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvEndLeftIcon:Landroid/widget/ImageView;

    .line 146
    sget v0, Lcom/hozon/R$id;->tv_end:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    .line 147
    sget v0, Lcom/hozon/R$id;->iv_icon_end:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    .line 148
    sget v0, Lcom/hozon/R$id;->tv_assist:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    .line 149
    sget v0, Lcom/hozon/R$id;->layout_assit:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mLayoutAssist:Landroid/widget/LinearLayout;

    .line 151
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_14:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    .line 152
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    .line 153
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->setTitle(Ljava/lang/String;)V

    .line 154
    iget p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mBigIconResId:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BigIconListItemView;->setBigIconResId(I)V

    .line 155
    iget p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mAssitResId:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BigIconListItemView;->setAssitIconResId(I)V

    .line 156
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BigIconListItemView;->setAssitText(Ljava/lang/String;)V

    .line 157
    iget-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndLeftText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BigIconListItemView;->setEndLeftText(Ljava/lang/String;)V

    .line 158
    iget p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndLeftIconResId:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BigIconListItemView;->setEndLeftIconResId(I)V

    .line 159
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->setEndText(Ljava/lang/String;)V

    .line 160
    iget p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndIconResId:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BigIconListItemView;->setEndIconResId(I)V

    .line 161
    iget-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndLeftIconCDesc:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BigIconListItemView;->setEndLeftIconDescription(Ljava/lang/String;)V

    .line 162
    iget-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndIconCDesc:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BigIconListItemView;->setEndIconDescription(Ljava/lang/String;)V

    return-void
.end method

.method public getEndIconDescription()Ljava/lang/String;
    .registers 2

    .line 188
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 189
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_15
    const-string v0, ""

    return-object v0
.end method

.method public getEndLeftIconDescription()Ljava/lang/String;
    .registers 2

    .line 181
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvEndLeftIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 182
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvEndLeftIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_15
    const-string v0, ""

    return-object v0
.end method

.method public getEndLeftText()Ljava/lang/String;
    .registers 2

    .line 349
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mTvEndLeft:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 350
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public synthetic lambda$bindUI$0$BigIconListItemView(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    .line 136
    iget-object p2, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mItemClickListener:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;

    if-eqz p2, :cond_7

    .line 137
    invoke-interface {p2, p1}, Lcom/hozonauto/widget/interfaces/IOnItemClickListener;->itemClick(Landroid/view/View;)V

    :cond_7
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 92
    invoke-super {p0}, Lcom/hozonauto/widget/list/BaseListItemView;->onAttachedToWindow()V

    .line 93
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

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

    .line 98
    invoke-super {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 99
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

    const-string v1, "BigIconListItemView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_85

    .line 101
    iget v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mBigIconResId:I

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;->setBigIconResId(I)V

    .line 102
    iget v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mAssitResId:I

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;->setAssitIconResId(I)V

    .line 103
    iget v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndLeftIconResId:I

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;->setEndLeftIconResId(I)V

    .line 104
    iget v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndIconResId:I

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;->setEndIconResId(I)V

    .line 105
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_52

    .line 106
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 108
    :cond_52
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    if-eqz v0, :cond_63

    .line 109
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    :cond_63
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mTvEndLeft:Landroid/widget/TextView;

    if-eqz v0, :cond_74

    .line 112
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 114
    :cond_74
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    if-eqz v0, :cond_85

    .line 115
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    :cond_85
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_af

    .line 119
    sget p1, Lcom/hozon/R$dimen;->body_medium:I

    const/4 v0, 0x1

    new-array v1, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 120
    sget p1, Lcom/hozon/R$dimen;->body_small:I

    const/4 v1, 0x3

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mTvEndLeft:Landroid/widget/TextView;

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    aput-object v2, v1, v0

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_af
    return-void
.end method

.method public setAssitIconResId(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 280
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvAssitIcon:Landroid/widget/ImageView;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;->setIcon(ILandroid/widget/ImageView;)V

    return-void
.end method

.method public setAssitText(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "assit"
        }
    .end annotation

    .line 316
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 319
    :cond_5
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 320
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mLayoutAssist:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 321
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 322
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->formatAssitText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2c

    .line 324
    :cond_20
    iget-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mLayoutAssist:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 325
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_2c
    return-void
.end method

.method public setBigIconClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 211
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvBigIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$wOrE87FqEpKWN7avLWrAYMj1ItQ;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$wOrE87FqEpKWN7avLWrAYMj1ItQ;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setBigIconResId(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 271
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvBigIcon:Landroid/widget/ImageView;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;->setIcon(ILandroid/widget/ImageView;)V

    return-void
.end method

.method public setEndIconClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 249
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$JNOfCCq7zsr7eLZIcLU-C9CeCK4;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$JNOfCCq7zsr7eLZIcLU-C9CeCK4;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setEndIconDescription(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentDescription"
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndIconCDesc:Ljava/lang/String;

    .line 175
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_b

    if-eqz p1, :cond_b

    .line 176
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_b
    return-void
.end method

.method public setEndIconResId(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 308
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;->setIcon(ILandroid/widget/ImageView;)V

    return-void
.end method

.method public setEndLeftIconClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 236
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvEndLeftIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$mUX0lG6eig1aRfOFi2imuJDs3nw;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$mUX0lG6eig1aRfOFi2imuJDs3nw;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setEndLeftIconDescription(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentDescription"
        }
    .end annotation

    .line 167
    iput-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mEndLeftIconCDesc:Ljava/lang/String;

    .line 168
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvEndLeftIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_b

    if-eqz p1, :cond_b

    .line 169
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_b
    return-void
.end method

.method public setEndLeftIconResId(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvEndLeftIcon:Landroid/widget/ImageView;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/BigIconListItemView;->setIcon(ILandroid/widget/ImageView;)V

    return-void
.end method

.method public setEndLeftText(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "content"
        }
    .end annotation

    .line 333
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mTvEndLeft:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 336
    :cond_5
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 337
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mTvEndLeft:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 338
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mTvEndLeft:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1e

    .line 340
    :cond_17
    iget-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mTvEndLeft:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1e
    return-void
.end method

.method public setIvAssitClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 223
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mIvAssitIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$YJnwCMd16yEjlDkmSjdGIcGjvc0;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/list/-$$Lambda$BigIconListItemView$YJnwCMd16yEjlDkmSjdGIcGjvc0;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnItemClickListener(Lcom/hozonauto/widget/interfaces/IOnItemClickListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemClickListener"
        }
    .end annotation

    .line 200
    iput-object p1, p0, Lcom/hozonauto/widget/list/BigIconListItemView;->mItemClickListener:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;

    return-void
.end method
