.class public Lcom/hozonauto/widget/EmptyAbnormalView;
.super Landroid/widget/LinearLayout;
.source "EmptyAbnormalView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/EmptyAbnormalView$EmptyAbnormalListener;
    }
.end annotation


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private ivIcon:Landroid/widget/ImageView;

.field private mAbnormalListener:Lcom/hozonauto/widget/EmptyAbnormalView$EmptyAbnormalListener;

.field private mContentDescription:Ljava/lang/String;

.field private mIconResId:I

.field private mIsLeftShowBtn:Z

.field private mIsRightShowBtn:Z

.field private mIsShowHint:Z

.field private mIsShowPic:Z

.field private mLeftBtnText:Ljava/lang/String;

.field private mMessageText:Ljava/lang/String;

.field private mRightBtnText:Ljava/lang/String;

.field private tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

.field private tvHint:Landroid/widget/TextView;

.field private tvMsg:Landroid/widget/TextView;

.field private tvOk:Lcom/hozonauto/widget/btn/ContainerButton;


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

    .line 42
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/EmptyAbnormalView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 46
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/EmptyAbnormalView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 50
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, ""

    .line 35
    iput-object p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mContentDescription:Ljava/lang/String;

    .line 51
    new-instance p3, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p3, v0}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 52
    sget-object p3, Lcom/hozon/R$styleable;->EmptyAbnormalView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 53
    sget p3, Lcom/hozon/R$styleable;->EmptyAbnormalView_hz_messageText:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mMessageText:Ljava/lang/String;

    .line 54
    sget p3, Lcom/hozon/R$styleable;->EmptyAbnormalView_hz_isShowHint:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsShowHint:Z

    .line 55
    sget p3, Lcom/hozon/R$styleable;->EmptyAbnormalView_hz_isShowPic:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsShowPic:Z

    .line 56
    sget p3, Lcom/hozon/R$styleable;->EmptyAbnormalView_hz_icon:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIconResId:I

    .line 57
    sget p3, Lcom/hozon/R$styleable;->EmptyAbnormalView_hz_isLeftShowBtn:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsLeftShowBtn:Z

    .line 58
    sget p3, Lcom/hozon/R$styleable;->EmptyAbnormalView_hz_isRightShowBtn:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsRightShowBtn:Z

    .line 59
    sget p3, Lcom/hozon/R$styleable;->EmptyAbnormalView_hz_leftBtnText:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mLeftBtnText:Ljava/lang/String;

    .line 60
    sget p3, Lcom/hozon/R$styleable;->EmptyAbnormalView_hz_rightBtnText:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mRightBtnText:Ljava/lang/String;

    .line 61
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p2

    if-eqz p2, :cond_6d

    .line 62
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mContentDescription:Ljava/lang/String;

    .line 64
    :cond_6d
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "$HozonWidget_EmptyAbnormalView"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 65
    sget p2, Lcom/hozon/R$layout;->empty_abnormal_view:I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 66
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/EmptyAbnormalView;->initView(Landroid/view/View;)V

    .line 67
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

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

    .line 119
    sget v0, Lcom/hozon/R$id;->iv_icon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->ivIcon:Landroid/widget/ImageView;

    .line 120
    sget v0, Lcom/hozon/R$id;->tv_msg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvMsg:Landroid/widget/TextView;

    .line 121
    sget v0, Lcom/hozon/R$id;->tv_hint:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvHint:Landroid/widget/TextView;

    .line 122
    sget v0, Lcom/hozon/R$id;->tv_ensure2:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/btn/ContainerButton;

    iput-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    .line 123
    sget v0, Lcom/hozon/R$id;->tv_cancel2:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/btn/ContainerButton;

    iput-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    .line 124
    iget p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIconResId:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/EmptyAbnormalView;->setIcon(I)V

    .line 125
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mMessageText:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_47

    .line 126
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvMsg:Landroid/widget/TextView;

    const-string v0, "\u6682\u2f46\u6570\u636e"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4e

    .line 128
    :cond_47
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvMsg:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mMessageText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    :goto_4e
    invoke-direct {p0}, Lcom/hozonauto/widget/EmptyAbnormalView;->judgeVisible()V

    .line 132
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mLeftBtnText:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_60

    .line 133
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mLeftBtnText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 136
    :cond_60
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mRightBtnText:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6f

    .line 137
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mRightBtnText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 140
    :cond_6f
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    new-instance v0, Lcom/hozonauto/widget/-$$Lambda$EmptyAbnormalView$f2N70h0vgs8dBOAm6MoTPgvOz9I;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/-$$Lambda$EmptyAbnormalView$f2N70h0vgs8dBOAm6MoTPgvOz9I;-><init>(Lcom/hozonauto/widget/EmptyAbnormalView;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    new-instance v0, Lcom/hozonauto/widget/-$$Lambda$EmptyAbnormalView$dXpxkFl7UutGYdUusF_CA3zkXPg;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/-$$Lambda$EmptyAbnormalView$dXpxkFl7UutGYdUusF_CA3zkXPg;-><init>(Lcom/hozonauto/widget/EmptyAbnormalView;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private judgeVisible()V
    .registers 4

    .line 185
    iget-boolean v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsShowPic:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_d

    .line 186
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->ivIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_12

    .line 188
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->ivIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 190
    :goto_12
    iget-boolean v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsLeftShowBtn:Z

    if-eqz v0, :cond_1c

    .line 191
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_21

    .line 193
    :cond_1c
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 195
    :goto_21
    iget-boolean v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsRightShowBtn:Z

    if-eqz v0, :cond_2b

    .line 196
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_30

    .line 198
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 200
    :goto_30
    iget-boolean v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsShowHint:Z

    if-eqz v0, :cond_3a

    .line 201
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvHint:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3f

    .line 203
    :cond_3a
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvHint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 206
    :goto_3f
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 207
    iget-boolean v1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsRightShowBtn:Z

    if-eqz v1, :cond_52

    iget-boolean v1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsLeftShowBtn:Z

    if-nez v1, :cond_52

    .line 208
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_62

    .line 210
    :cond_52
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 212
    :goto_62
    iget-object v1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public getCancelBtn()Lcom/hozonauto/widget/btn/ContainerButton;
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    return-object v0
.end method

.method public getOkBtn()Lcom/hozonauto/widget/btn/ContainerButton;
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    return-object v0
.end method

.method public synthetic lambda$initView$0$EmptyAbnormalView(Landroid/view/View;)V
    .registers 3

    .line 141
    iget-boolean v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsLeftShowBtn:Z

    if-eqz v0, :cond_b

    .line 142
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mAbnormalListener:Lcom/hozonauto/widget/EmptyAbnormalView$EmptyAbnormalListener;

    if-eqz v0, :cond_b

    .line 143
    invoke-interface {v0, p1}, Lcom/hozonauto/widget/EmptyAbnormalView$EmptyAbnormalListener;->submit(Landroid/view/View;)V

    :cond_b
    return-void
.end method

.method public synthetic lambda$initView$1$EmptyAbnormalView(Landroid/view/View;)V
    .registers 3

    .line 148
    iget-boolean v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIsRightShowBtn:Z

    if-eqz v0, :cond_b

    .line 149
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mAbnormalListener:Lcom/hozonauto/widget/EmptyAbnormalView$EmptyAbnormalListener;

    if-eqz v0, :cond_b

    .line 150
    invoke-interface {v0, p1}, Lcom/hozonauto/widget/EmptyAbnormalView$EmptyAbnormalListener;->cancel(Landroid/view/View;)V

    :cond_b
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

    .line 96
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 97
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 98
    iget v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIconResId:I

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/EmptyAbnormalView;->setIcon(I)V

    .line 99
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvMsg:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    .line 100
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvHint:Landroid/widget/TextView;

    if-eqz v0, :cond_33

    .line 103
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 106
    :cond_33
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 107
    sget v0, Lcom/hozon/R$dimen;->body_small:I

    const/4 v1, 0x1

    new-array v2, v1, [Landroid/widget/TextView;

    iget-object v3, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvMsg:Landroid/widget/TextView;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 108
    sget v0, Lcom/hozon/R$dimen;->body_medium:I

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvHint:Landroid/widget/TextView;

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 110
    :cond_53
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_5a

    .line 111
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 113
    :cond_5a
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_61

    .line 114
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_61
    return-void
.end method

.method public setCancelBtnWidth(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_11

    .line 88
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 89
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 90
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11
    return-void
.end method

.method public setCancelText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 234
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvCancel:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_7

    .line 235
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public setHintText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 246
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvHint:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 247
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public setIcon(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 216
    iput p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIconResId:I

    .line 217
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->ivIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_7

    return-void

    :cond_7
    if-eqz p1, :cond_17

    .line 221
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    iget v1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mIconResId:I

    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1c

    .line 223
    :cond_17
    sget p1, Lcom/hozon/R$drawable;->date_no_date_img:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_1c
    return-void
.end method

.method public setMsgText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 240
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvMsg:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 241
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public setOkBtnWidth(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_11

    .line 80
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 81
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 82
    iget-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11
    return-void
.end method

.method public setOnEmptyAbnormalListener(Lcom/hozonauto/widget/EmptyAbnormalView$EmptyAbnormalListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 168
    iput-object p1, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->mAbnormalListener:Lcom/hozonauto/widget/EmptyAbnormalView$EmptyAbnormalListener;

    return-void
.end method

.method public setSubmitText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 228
    iget-object v0, p0, Lcom/hozonauto/widget/EmptyAbnormalView;->tvOk:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_7

    .line 229
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    :cond_7
    return-void
.end method
