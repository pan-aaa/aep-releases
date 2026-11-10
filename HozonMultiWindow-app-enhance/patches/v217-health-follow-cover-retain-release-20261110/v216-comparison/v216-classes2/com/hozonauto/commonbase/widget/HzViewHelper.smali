.class public Lcom/hozonauto/commonbase/widget/HzViewHelper;
.super Ljava/lang/Object;
.source "HzViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;
    }
.end annotation


# instance fields
.field private backgroundResId:I

.field private drawableStartResId:I

.field private hzViewListener:Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;

.field private mFontScale:F

.field private mUiMode:I

.field private srcId:I

.field private textColorId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;)V
    .registers 7

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->backgroundResId:I

    .line 18
    iput v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->drawableStartResId:I

    .line 20
    iput v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->srcId:I

    .line 22
    iput v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->textColorId:I

    .line 27
    iput-object p4, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->hzViewListener:Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p4

    .line 30
    iget v1, p4, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    iput v1, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->mUiMode:I

    .line 31
    iget p4, p4, Landroid/content/res/Configuration;->fontScale:F

    iput p4, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->mFontScale:F

    .line 33
    sget-object p4, Lcom/hozonauto/commonbase/R$styleable;->HzView:[I

    invoke-virtual {p1, p2, p4, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 34
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_background:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_36

    .line 35
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_background:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->backgroundResId:I

    .line 37
    :cond_36
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_drawableStart:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_46

    .line 38
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_drawableStart:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->drawableStartResId:I

    .line 40
    :cond_46
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_src:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_56

    .line 41
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_src:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->srcId:I

    .line 43
    :cond_56
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_textColor:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_66

    .line 44
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_textColor:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->textColorId:I

    .line 46
    :cond_66
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_textSize:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_73

    .line 47
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->HzView_android_textSize:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 49
    :cond_73
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public applyConfig(Landroid/content/res/Configuration;)V
    .registers 5

    .line 93
    iget v0, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    .line 94
    iget-object v1, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->hzViewListener:Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;

    if-nez v1, :cond_9

    return-void

    .line 98
    :cond_9
    iget v2, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->mUiMode:I

    if-eq v2, v0, :cond_12

    .line 99
    invoke-interface {v1}, Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;->onSkinUpdate()V

    .line 100
    iput v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->mUiMode:I

    .line 103
    :cond_12
    iget v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->mFontScale:F

    iget v1, p1, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_23

    .line 104
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->hzViewListener:Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;

    invoke-interface {v0}, Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;->onFontScaleUpdate()V

    .line 105
    iget p1, p1, Landroid/content/res/Configuration;->fontScale:F

    iput p1, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->mFontScale:F

    :cond_23
    return-void
.end method

.method public getBackgroundResId()I
    .registers 2

    .line 53
    iget v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->backgroundResId:I

    return v0
.end method

.method public getDrawableStartResId()I
    .registers 2

    .line 61
    iget v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->drawableStartResId:I

    return v0
.end method

.method public getSrcId()I
    .registers 2

    .line 69
    iget v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->srcId:I

    return v0
.end method

.method public getTextColorId()I
    .registers 2

    .line 77
    iget v0, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->textColorId:I

    return v0
.end method

.method public setBackgroundResId(I)V
    .registers 2

    .line 57
    iput p1, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->backgroundResId:I

    return-void
.end method

.method public setDrawableStartResId(I)V
    .registers 2

    .line 65
    iput p1, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->drawableStartResId:I

    return-void
.end method

.method public setSrcId(I)V
    .registers 2

    .line 73
    iput p1, p0, Lcom/hozonauto/commonbase/widget/HzViewHelper;->srcId:I

    return-void
.end method
