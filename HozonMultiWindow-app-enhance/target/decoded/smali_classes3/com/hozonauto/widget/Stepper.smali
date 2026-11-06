.class public Lcom/hozonauto/widget/Stepper;
.super Landroid/widget/LinearLayout;
.source "Stepper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/Stepper$OnStepperChangeListener;
    }
.end annotation


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field curValue:F

.field private mContentDescription:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mMinusLastClickTime:J

.field private mPlusLastClickTime:J

.field max:F

.field private maxContentDescription:Ljava/lang/String;

.field min:F

.field private minContentDescription:Ljava/lang/String;

.field private minus:Landroid/widget/ImageButton;

.field private onStepperChangeListener:Lcom/hozonauto/widget/Stepper$OnStepperChangeListener;

.field patten:Ljava/lang/String;

.field private plus:Landroid/widget/ImageButton;

.field step:F

.field private stepper:Lcom/hozonauto/widget/Stepper;

.field private text:Landroid/widget/TextView;

.field private textUnit:Landroid/widget/TextView;

.field private touchListener:Landroid/view/View$OnTouchListener;

.field unit:Ljava/lang/String;

.field private view:Landroid/view/View;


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

    .line 58
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/Stepper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3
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
    invoke-direct {p0, p1, p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 35
    iput-object p0, p0, Lcom/hozonauto/widget/Stepper;->stepper:Lcom/hozonauto/widget/Stepper;

    const/4 v1, 0x0

    .line 42
    iput v1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    const/high16 v2, 0x3f800000    # 1.0f

    .line 43
    iput v2, p0, Lcom/hozonauto/widget/Stepper;->step:F

    .line 44
    iput v1, p0, Lcom/hozonauto/widget/Stepper;->max:F

    .line 45
    iput v1, p0, Lcom/hozonauto/widget/Stepper;->min:F

    const-string v1, ""

    .line 46
    iput-object v1, p0, Lcom/hozonauto/widget/Stepper;->unit:Ljava/lang/String;

    .line 47
    iput-object v1, p0, Lcom/hozonauto/widget/Stepper;->patten:Ljava/lang/String;

    .line 49
    iput-object v1, p0, Lcom/hozonauto/widget/Stepper;->mContentDescription:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 50
    iput-wide v1, p0, Lcom/hozonauto/widget/Stepper;->mPlusLastClickTime:J

    .line 51
    iput-wide v1, p0, Lcom/hozonauto/widget/Stepper;->mMinusLastClickTime:J

    .line 391
    new-instance v1, Lcom/hozonauto/widget/Stepper$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/Stepper$1;-><init>(Lcom/hozonauto/widget/Stepper;)V

    iput-object v1, p0, Lcom/hozonauto/widget/Stepper;->touchListener:Landroid/view/View$OnTouchListener;

    .line 63
    new-instance v1, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v1, p0, Lcom/hozonauto/widget/Stepper;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 64
    iput-object p1, p0, Lcom/hozonauto/widget/Stepper;->mContext:Landroid/content/Context;

    .line 66
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 67
    sget v1, Lcom/hozon/R$layout;->stepper:I

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/Stepper;->view:Landroid/view/View;

    .line 68
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 69
    invoke-direct {p0}, Lcom/hozonauto/widget/Stepper;->initDefault()V

    .line 70
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/Stepper;->initAttrs(Landroid/util/AttributeSet;)V

    .line 71
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->view:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/Stepper;->initView(Landroid/view/View;)V

    .line 72
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->view:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/Stepper;FFLandroid/view/View;)Z
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/Stepper;->inView(FFLandroid/view/View;)Z

    move-result p0

    return p0
.end method

.method private clickMin(Landroid/view/View;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 259
    iget-wide v0, p0, Lcom/hozonauto/widget/Stepper;->mMinusLastClickTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/widget/Stepper;->mMinusLastClickTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x12c

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 262
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 263
    iget v0, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    iget v2, p0, Lcom/hozonauto/widget/Stepper;->min:F

    cmpl-float v0, v0, v2

    const/4 v2, 0x0

    if-lez v0, :cond_1

    .line 264
    invoke-virtual {p1, v1}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 265
    iget p1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->step:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->min:F

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    .line 266
    invoke-direct {p0}, Lcom/hozonauto/widget/Stepper;->setText()V

    .line 267
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "clickMin:curValue= "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Stepper"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->onStepperChangeListener:Lcom/hozonauto/widget/Stepper$OnStepperChangeListener;

    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->stepper:Lcom/hozonauto/widget/Stepper;

    iget v3, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/hozonauto/widget/Stepper;->unit:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v0, v3, v4}, Lcom/hozonauto/widget/Stepper$OnStepperChangeListener;->onValueChange(Lcom/hozonauto/widget/Stepper;FLjava/lang/String;)V

    goto :goto_0

    .line 270
    :cond_1
    invoke-virtual {p1, v2}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 272
    :goto_0
    iget p1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->min:F

    cmpl-float p1, p1, v0

    if-nez p1, :cond_2

    .line 273
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    invoke-virtual {p1, v2}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 275
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setSoundEffectsEnabled(Z)V

    .line 276
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/widget/Stepper;->mMinusLastClickTime:J

    return-void
.end method

.method private clickPlus(Landroid/view/View;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 280
    iget-wide v0, p0, Lcom/hozonauto/widget/Stepper;->mPlusLastClickTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/widget/Stepper;->mPlusLastClickTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x12c

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 284
    iget v0, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    iget v2, p0, Lcom/hozonauto/widget/Stepper;->max:F

    cmpg-float v0, v0, v2

    const/4 v2, 0x0

    if-gez v0, :cond_1

    .line 285
    invoke-virtual {p1, v1}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 286
    iget p1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->step:F

    add-float/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->max:F

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    .line 287
    invoke-direct {p0}, Lcom/hozonauto/widget/Stepper;->setText()V

    .line 288
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "clickPlus: curValue ="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Stepper"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->onStepperChangeListener:Lcom/hozonauto/widget/Stepper$OnStepperChangeListener;

    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->stepper:Lcom/hozonauto/widget/Stepper;

    iget v3, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/hozonauto/widget/Stepper;->unit:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v0, v3, v4}, Lcom/hozonauto/widget/Stepper$OnStepperChangeListener;->onValueChange(Lcom/hozonauto/widget/Stepper;FLjava/lang/String;)V

    goto :goto_0

    .line 291
    :cond_1
    invoke-virtual {p1, v2}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 293
    :goto_0
    iget p1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->max:F

    cmpl-float p1, p1, v0

    if-nez p1, :cond_2

    .line 294
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    invoke-virtual {p1, v2}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 296
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setSoundEffectsEnabled(Z)V

    .line 297
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/widget/Stepper;->mPlusLastClickTime:J

    return-void
.end method

.method private inView(FFLandroid/view/View;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "v"
        }
    .end annotation

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_0

    .line 301
    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpg-float p1, p1, v1

    if-gez p1, :cond_0

    cmpl-float p1, p2, v0

    if-ltz p1, :cond_0

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private initAttrs(Landroid/util/AttributeSet;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 195
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/hozon/R$styleable;->StepperAttr:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 196
    sget v0, Lcom/hozon/R$styleable;->StepperAttr_hz_unit:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/Stepper;->unit:Ljava/lang/String;

    .line 197
    sget v0, Lcom/hozon/R$styleable;->StepperAttr_hz_minValue:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/Stepper;->min:F

    .line 198
    sget v0, Lcom/hozon/R$styleable;->StepperAttr_hz_minCD:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/Stepper;->minContentDescription:Ljava/lang/String;

    .line 199
    sget v0, Lcom/hozon/R$styleable;->StepperAttr_hz_maxCD:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/Stepper;->maxContentDescription:Ljava/lang/String;

    .line 200
    sget v0, Lcom/hozon/R$styleable;->StepperAttr_hz_maxValue:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/Stepper;->max:F

    .line 201
    sget v0, Lcom/hozon/R$styleable;->StepperAttr_hz_step:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/Stepper;->step:F

    .line 202
    sget v0, Lcom/hozon/R$styleable;->StepperAttr_hz_patten:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/Stepper;->patten:Ljava/lang/String;

    .line 203
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 204
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/Stepper;->mContentDescription:Ljava/lang/String;

    .line 206
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/widget/Stepper;->mContentDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "$HozonWidget_Stepper"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 207
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 209
    iget p1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->min:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_2

    .line 210
    iput v0, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    .line 212
    :cond_2
    iget p1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->max:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3

    .line 213
    iput v0, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    .line 215
    :cond_3
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/Stepper;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method private initDefault()V
    .locals 3

    .line 76
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->stepper_width:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    .line 77
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->stepper_height:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    const-string v0, "Stepper"

    const-string v1, "initView: "

    .line 115
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    sget v0, Lcom/hozon/R$id;->stepper_minus:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    .line 117
    sget v0, Lcom/hozon/R$id;->stepper_plus:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    .line 118
    sget v0, Lcom/hozon/R$id;->stepper_text:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/Stepper;->text:Landroid/widget/TextView;

    .line 119
    sget v0, Lcom/hozon/R$id;->stepper_text_unit:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/widget/Stepper;->textUnit:Landroid/widget/TextView;

    .line 120
    invoke-direct {p0}, Lcom/hozonauto/widget/Stepper;->setText()V

    .line 121
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->minContentDescription:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/Stepper;->setMinContentDescription(Ljava/lang/String;)V

    .line 122
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->maxContentDescription:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/Stepper;->setMaxContentDescription(Ljava/lang/String;)V

    return-void
.end method

.method private setBtnEnable()V
    .locals 6

    .line 150
    iget v0, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    iget v1, p0, Lcom/hozonauto/widget/Stepper;->max:F

    cmpl-float v2, v0, v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_0

    .line 151
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 152
    iget v0, p0, Lcom/hozonauto/widget/Stepper;->min:F

    iget v1, p0, Lcom/hozonauto/widget/Stepper;->max:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    .line 153
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setEnabled(Z)V

    goto :goto_0

    .line 155
    :cond_0
    iget v2, p0, Lcom/hozonauto/widget/Stepper;->min:F

    cmpl-float v5, v0, v2

    if-nez v5, :cond_1

    .line 156
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 157
    iget v0, p0, Lcom/hozonauto/widget/Stepper;->min:F

    iget v1, p0, Lcom/hozonauto/widget/Stepper;->max:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    .line 158
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setEnabled(Z)V

    goto :goto_0

    :cond_1
    cmpg-float v1, v0, v1

    if-gez v1, :cond_2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    .line 161
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 162
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setEnabled(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private setText()V
    .locals 4

    .line 133
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->patten:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "##0"

    .line 134
    iput-object v0, p0, Lcom/hozonauto/widget/Stepper;->patten:Ljava/lang/String;

    .line 137
    :cond_0
    :try_start_0
    new-instance v0, Ljava/text/DecimalFormat;

    iget-object v1, p0, Lcom/hozonauto/widget/Stepper;->patten:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    .line 138
    iget-object v1, p0, Lcom/hozonauto/widget/Stepper;->text:Landroid/widget/TextView;

    iget v2, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    float-to-double v2, v2

    invoke-virtual {v0, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 140
    :catch_0
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->text:Landroid/widget/TextView;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/hozonauto/widget/Stepper;->unit:Ljava/lang/String;

    aput-object v3, v1, v2

    const-string v2, "%s%s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    :goto_0
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->textUnit:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/Stepper;->unit:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    invoke-direct {p0}, Lcom/hozonauto/widget/Stepper;->setBtnEnable()V

    return-void
.end method


# virtual methods
.method public getMaxContentDescription()Ljava/lang/String;
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 237
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ImageButton;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMinContentDescription()Ljava/lang/String;
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 225
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ImageButton;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$setOnStepperChangeListener$0$Stepper(Landroid/view/View;)V
    .locals 0

    .line 248
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/Stepper;->clickPlus(Landroid/view/View;)V

    return-void
.end method

.method public synthetic lambda$setOnStepperChangeListener$1$Stepper(Landroid/view/View;)V
    .locals 0

    .line 252
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/Stepper;->clickMin(Landroid/view/View;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 82
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 83
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/Stepper;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 88
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const-string v0, "Stepper"

    const-string v1, "ThemesUtil applySkin: "

    .line 90
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 92
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->stepper_minus_selector:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    .line 96
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->stepper_plus_selector:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->text:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 99
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 101
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->textUnit:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 102
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 104
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->view:Landroid/view/View;

    if-eqz v0, :cond_4

    .line 105
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->neutral_color_background_surface_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    :cond_4
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 109
    sget p1, Lcom/hozon/R$dimen;->body_medium:I

    const/4 v0, 0x1

    new-array v1, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/Stepper;->text:Landroid/widget/TextView;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 110
    sget p1, Lcom/hozon/R$dimen;->caption_small:I

    new-array v0, v0, [Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/Stepper;->textUnit:Landroid/widget/TextView;

    aput-object v1, v0, v3

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_5
    return-void
.end method

.method public setBtnEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    .line 180
    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    .line 183
    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    :cond_1
    return-void
.end method

.method public setCurValue(F)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 347
    iget v0, p0, Lcom/hozonauto/widget/Stepper;->step:F

    rem-float v0, p1, v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const-string v1, "Stepper"

    if-nez v0, :cond_0

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->min:F

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/hozonauto/widget/Stepper;->max:F

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCurValue: value="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    iput p1, p0, Lcom/hozonauto/widget/Stepper;->curValue:F

    .line 350
    invoke-direct {p0}, Lcom/hozonauto/widget/Stepper;->setText()V

    goto :goto_0

    .line 352
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "!!setCurValue: value="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 127
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 128
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 129
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    return-void
.end method

.method public setMaxContentDescription(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxContentDescription"
        }
    .end annotation

    .line 241
    iput-object p1, p0, Lcom/hozonauto/widget/Stepper;->maxContentDescription:Ljava/lang/String;

    .line 242
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setMinContentDescription(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minContentDescription"
        }
    .end annotation

    .line 229
    iput-object p1, p0, Lcom/hozonauto/widget/Stepper;->minContentDescription:Ljava/lang/String;

    .line 230
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setMinusBtnEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method public setOnStepperChangeListener(Lcom/hozonauto/widget/Stepper$OnStepperChangeListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lcom/hozonauto/widget/Stepper;->onStepperChangeListener:Lcom/hozonauto/widget/Stepper$OnStepperChangeListener;

    .line 247
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    new-instance v0, Lcom/hozonauto/widget/-$$Lambda$Stepper$SE7Qnb6ypgylrD6d597Xg0fPNIM;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/-$$Lambda$Stepper$SE7Qnb6ypgylrD6d597Xg0fPNIM;-><init>(Lcom/hozonauto/widget/Stepper;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->touchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 251
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    new-instance v0, Lcom/hozonauto/widget/-$$Lambda$Stepper$SwTgm5GjIND392h4ZeolgfqNj64;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/-$$Lambda$Stepper$SwTgm5GjIND392h4ZeolgfqNj64;-><init>(Lcom/hozonauto/widget/Stepper;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 254
    iget-object p1, p0, Lcom/hozonauto/widget/Stepper;->minus:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->touchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public setPlusBtnEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper;->plus:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    .line 174
    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method public setStep(F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "step"
        }
    .end annotation

    .line 357
    iput p1, p0, Lcom/hozonauto/widget/Stepper;->step:F

    return-void
.end method
