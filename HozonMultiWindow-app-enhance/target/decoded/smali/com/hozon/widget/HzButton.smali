.class public Lcom/hozon/widget/HzButton;
.super Landroid/widget/Button;
.source "HzButton.java"


# instance fields
.field protected mContext:Landroid/content/Context;

.field protected mTextShadowColorResId:I


# direct methods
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

    .line 16
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/HzButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    const v0, 0x1010034

    .line 20
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/HzButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/hozon/widget/HzButton;->mTextShadowColorResId:I

    .line 25
    iput-object p1, p0, Lcom/hozon/widget/HzButton;->mContext:Landroid/content/Context;

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/HzButton;->setShadowColor(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private applyTheme()V
    .locals 4

    .line 43
    iget v0, p0, Lcom/hozon/widget/HzButton;->mTextShadowColorResId:I

    invoke-static {v0}, Lcom/hozon/utils/ThemeUtils;->checkResourceId(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HzButton;->mTextShadowColorResId:I

    if-nez v0, :cond_0

    return-void

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HzButton;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/hozon/widget/HzButton;->mTextShadowColorResId:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v2, 0x0

    const/high16 v3, 0x3f000000    # 0.5f

    .line 48
    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/widget/Button;->setShadowLayer(FFFI)V

    return-void
.end method

.method private setShadowColor(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CustomViewStyleable"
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

    .line 31
    sget-object v0, Lcom/hozon/R$styleable;->TextAppearance:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 33
    :try_start_0
    sget p2, Lcom/hozon/R$styleable;->TextAppearance_android_shadowColor:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 34
    sget p2, Lcom/hozon/R$styleable;->TextAppearance_android_shadowColor:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/HzButton;->mTextShadowColorResId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 39
    invoke-direct {p0}, Lcom/hozon/widget/HzButton;->applyTheme()V

    return-void

    :catchall_0
    move-exception p2

    .line 37
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 38
    throw p2
.end method
