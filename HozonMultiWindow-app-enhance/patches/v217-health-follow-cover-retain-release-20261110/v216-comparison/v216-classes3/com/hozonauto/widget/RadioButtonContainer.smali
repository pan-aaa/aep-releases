.class public Lcom/hozonauto/widget/RadioButtonContainer;
.super Landroid/widget/ScrollView;
.source "RadioButtonContainer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private childParams:Landroid/widget/LinearLayout$LayoutParams;

.field private horizontalSpace:I

.field private mContentDescription:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private rLinearlayout:Landroid/widget/LinearLayout;

.field private rOrientation:I

.field private rTitle:Ljava/lang/String;

.field private rTitleView:Landroid/widget/TextView;

.field private selectPos:I

.field private verticalSpace:I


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

    .line 80
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/RadioButtonContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 84
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/RadioButtonContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8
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

    .line 88
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x1

    .line 50
    iput p3, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rOrientation:I

    .line 62
    new-instance p3, Lcom/hozonauto/widget/animation/BezierInterpolator;

    const v0, 0x3ea8f5c3    # 0.33f

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const v3, 0x3f1eb852    # 0.62f

    invoke-direct {p3, v0, v2, v3, v1}, Lcom/hozonauto/widget/animation/BezierInterpolator;-><init>(FFFF)V

    .line 63
    new-instance p3, Lcom/hozonauto/widget/animation/BezierInterpolator;

    const v3, 0x3ef5c28f    # 0.48f

    invoke-direct {p3, v0, v2, v3, v1}, Lcom/hozonauto/widget/animation/BezierInterpolator;-><init>(FFFF)V

    .line 64
    new-instance p3, Lcom/hozonauto/widget/animation/BezierInterpolator;

    const v0, 0x3e2e147b    # 0.17f

    const v3, 0x3ea3d70a    # 0.32f

    invoke-direct {p3, v0, v2, v3, v1}, Lcom/hozonauto/widget/animation/BezierInterpolator;-><init>(FFFF)V

    .line 66
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 p3, -0x1

    .line 68
    iput p3, p0, Lcom/hozonauto/widget/RadioButtonContainer;->selectPos:I

    const-string p3, ""

    .line 72
    iput-object p3, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContentDescription:Ljava/lang/String;

    .line 89
    iput-object p1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    .line 90
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/RadioButtonContainer;->initAttribute(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private initAttribute(Landroid/util/AttributeSet;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 97
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/hozon/R$styleable;->RadioButtonContainer:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 98
    sget v0, Lcom/hozon/R$styleable;->RadioButtonContainer_hz_custom_orientation:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rOrientation:I

    .line 99
    sget v0, Lcom/hozon/R$styleable;->RadioButtonContainer_hz_container_title:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitle:Ljava/lang/String;

    .line 100
    sget v0, Lcom/hozon/R$styleable;->RadioButtonContainer_android_horizontalSpacing:I

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->horizontalSpace:I

    .line 101
    sget v0, Lcom/hozon/R$styleable;->RadioButtonContainer_android_verticalSpacing:I

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->verticalSpace:I

    .line 102
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_5e

    .line 103
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContentDescription:Ljava/lang/String;

    .line 105
    :cond_5e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContentDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "$HozonWidget_RadioButtonContainer"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rOrientation:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rOrientation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ,rTitle:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RadioButtonContainer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    invoke-direct {p0}, Lcom/hozonauto/widget/RadioButtonContainer;->initDefault()V

    .line 110
    invoke-direct {p0}, Lcom/hozonauto/widget/RadioButtonContainer;->initTitleView()V

    .line 112
    invoke-direct {p0}, Lcom/hozonauto/widget/RadioButtonContainer;->initRadioView()V

    .line 113
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initDefault()V
    .registers 4

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initDefault selectPos:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->selectPos:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RadioButtonContainer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    invoke-direct {p0}, Lcom/hozonauto/widget/RadioButtonContainer;->isVertical()Z

    move-result v0

    if-eqz v0, :cond_26

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    goto :goto_2d

    :cond_26
    new-instance v0, Lcom/hozonauto/widget/FlowRadioGroup;

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/FlowRadioGroup;-><init>(Landroid/content/Context;)V

    :goto_2d
    iput-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    .line 127
    iget v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rOrientation:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->childParams:Landroid/widget/LinearLayout$LayoutParams;

    .line 131
    iget v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->verticalSpace:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 132
    invoke-direct {p0}, Lcom/hozonauto/widget/RadioButtonContainer;->isVertical()Z

    move-result v0

    if-nez v0, :cond_56

    .line 133
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->childParams:Landroid/widget/LinearLayout$LayoutParams;

    iget v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->horizontalSpace:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_56
    return-void
.end method

.method private initRadioView()V
    .registers 3

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initRadioView selectPos:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->selectPos:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RadioButtonContainer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    invoke-virtual {p0}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 165
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    if-nez v0, :cond_20

    return-void

    .line 166
    :cond_20
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_33

    .line 167
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 169
    :cond_33
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitleView:Landroid/widget/TextView;

    if-nez v0, :cond_3d

    .line 170
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    goto :goto_69

    .line 172
    :cond_3d
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_50

    .line 173
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitleView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitleView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 175
    :cond_50
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 176
    iget v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rOrientation:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 177
    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitleView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 179
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    :goto_69
    return-void
.end method

.method private initTitleView()V
    .registers 5

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initTitleView selectPos:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->selectPos:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RadioButtonContainer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitle:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_83

    .line 143
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitleView:Landroid/widget/TextView;

    if-nez v0, :cond_31

    .line 144
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$layout;->radiobutton_title_layout:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitleView:Landroid/widget/TextView;

    .line 146
    :cond_31
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitleView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 148
    invoke-direct {p0}, Lcom/hozonauto/widget/RadioButtonContainer;->isVertical()Z

    move-result v1

    if-eqz v1, :cond_58

    .line 149
    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    goto :goto_7e

    .line 151
    :cond_58
    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 152
    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 154
    :goto_7e
    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rTitleView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_83
    return-void
.end method

.method private isVertical()Z
    .registers 3

    .line 117
    iget v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rOrientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    return v1
.end method


# virtual methods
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

    .line 523
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 524
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_28

    .line 525
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_14
    if-ge v1, v0, :cond_28

    .line 527
    iget-object v2, p0, Lcom/hozonauto/widget/RadioButtonContainer;->rLinearlayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 528
    instance-of v3, v2, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;

    if-eqz v3, :cond_25

    .line 529
    check-cast v2, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;

    .line 530
    invoke-virtual {v2, p1}, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_28
    return-void
.end method
