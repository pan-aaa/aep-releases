.class public Lcom/hozonauto/widget/list/SeekbarListItemView;
.super Lcom/hozonauto/widget/list/BaseListItemView;
.source "SeekbarListItemView.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation


# static fields
.field protected static final TAG:Ljava/lang/String; = "SeekbarListItemView"


# instance fields
.field public final INDEX_LEFT_ICON:I

.field public final INDEX_RIGHT_ICON:I

.field private final configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private itemClickListener:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;

.field private mContentDescription:Ljava/lang/String;

.field private mIvLeftIcon:Landroid/widget/ImageView;

.field private mIvRightIcon:Landroid/widget/ImageView;

.field private mLabelContainer:Landroid/widget/LinearLayout;

.field private mLeftIcon:I

.field private mMultiIconClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

.field private mRightIcon:I

.field private mSeekBarContainer:Landroid/widget/LinearLayout;

.field private mTitle:Ljava/lang/String;

.field private mView:Landroid/view/View;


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

    .line 48
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/SeekbarListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 52
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/SeekbarListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6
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

    .line 56
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/list/BaseListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 38
    iput p3, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->INDEX_LEFT_ICON:I

    const/4 v0, 0x1

    .line 39
    iput v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->INDEX_RIGHT_ICON:I

    const-string v0, ""

    .line 41
    iput-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mContentDescription:Ljava/lang/String;

    .line 57
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 58
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 59
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/widget/list/SeekbarListItemView;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 60
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/hozon/R$layout;->double_line_progressbar_item:I

    invoke-virtual {p1, p2, p0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mView:Landroid/view/View;

    .line 61
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/SeekbarListItemView;->bindUI(Landroid/view/View;)V

    .line 62
    iget-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    invoke-super {p0, p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/list/SeekbarListItemView;)Landroid/widget/ImageView;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvLeftIcon:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/list/SeekbarListItemView;)Landroid/widget/ImageView;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvRightIcon:Landroid/widget/ImageView;

    return-object p0
.end method


# virtual methods
.method public addInnerView(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    const-string v0, "SeekbarListItemView"

    const-string v1, "addInnerView: is called"

    .line 112
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_28

    .line 114
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_19

    .line 116
    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const-string v1, "addInnerView: parent.removeView"

    .line 117
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    :cond_19
    iget-object v1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mSeekBarContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 120
    iget-object v1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mSeekBarContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p1, "addInnerView:  mSeekBarContainer.addView success"

    .line 121
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    return-void
.end method

.method public addView(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "child"
        }
    .end annotation

    const-string v0, "SeekbarListItemView"

    const-string v1, "addView: iscalled"

    .line 83
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    .line 84
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/SeekbarListItemView;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public addView(Landroid/view/View;I)V
    .registers 5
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

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addView(View child, int index) is called index ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "SeekbarListItemView"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, -0x1

    .line 90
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

    .line 101
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "addView(View child, int index, ViewGroup.LayoutParams params) is called index ="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "SeekbarListItemView"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/SeekbarListItemView;->addInnerView(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 5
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

    const-string v0, "SeekbarListItemView"

    const-string v1, "addView(View child, ViewGroup.LayoutParams params) is called "

    .line 95
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    .line 96
    invoke-virtual {p0, p1, v0, p2}, Lcom/hozonauto/widget/list/SeekbarListItemView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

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

    .line 136
    :cond_3
    sget v0, Lcom/hozon/R$id;->tv_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    .line 137
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/BaseListItemView;->setTitle(Ljava/lang/String;)V

    .line 138
    sget v0, Lcom/hozon/R$id;->seekBar_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mSeekBarContainer:Landroid/widget/LinearLayout;

    .line 139
    sget v0, Lcom/hozon/R$id;->iv_left:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvLeftIcon:Landroid/widget/ImageView;

    .line 140
    iget v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mLeftIcon:I

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/SeekbarListItemView;->setLeftIconResId(I)V

    .line 141
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mMultiIconClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

    if-eqz v0, :cond_39

    .line 142
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvLeftIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$tghkK_xmfhdRw53NppioNNWnVXA;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$tghkK_xmfhdRw53NppioNNWnVXA;-><init>(Lcom/hozonauto/widget/list/SeekbarListItemView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    :cond_39
    sget v0, Lcom/hozon/R$id;->iv_right:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvRightIcon:Landroid/widget/ImageView;

    .line 148
    iget p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mRightIcon:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/SeekbarListItemView;->setRightIconResId(I)V

    .line 149
    iget-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mMultiIconClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

    if-eqz p1, :cond_56

    .line 150
    iget-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvRightIcon:Landroid/widget/ImageView;

    new-instance v0, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$OLO0T3FA2ZUs4cY_pGxhWnPMtvY;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$OLO0T3FA2ZUs4cY_pGxhWnPMtvY;-><init>(Lcom/hozonauto/widget/list/SeekbarListItemView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_56
    return-void
.end method

.method protected initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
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

    .line 266
    sget-object v0, Lcom/hozon/R$styleable;->SeekbarItemViewStyle:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 267
    sget p2, Lcom/hozon/R$styleable;->SeekbarItemViewStyle_hz_title:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mTitle:Ljava/lang/String;

    .line 268
    sget p2, Lcom/hozon/R$styleable;->SeekbarItemViewStyle_hz_leftIcon:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mLeftIcon:I

    .line 269
    sget p2, Lcom/hozon/R$styleable;->SeekbarItemViewStyle_hz_rightIcon:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mRightIcon:I

    .line 270
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 271
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_32

    .line 272
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mContentDescription:Ljava/lang/String;

    .line 274
    :cond_32
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "$HozonWidget_SeekbarListItemView"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public synthetic lambda$bindUI$0$SeekbarListItemView(Landroid/view/View;)V
    .registers 4

    .line 143
    iget-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mMultiIconClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvLeftIcon:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;->onClick(ILandroid/view/View;)V

    return-void
.end method

.method public synthetic lambda$bindUI$1$SeekbarListItemView(Landroid/view/View;)V
    .registers 4

    .line 151
    iget-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mMultiIconClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvRightIcon:Landroid/widget/ImageView;

    const/4 v1, 0x1

    invoke-interface {p1, v1, v0}, Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;->onClick(ILandroid/view/View;)V

    return-void
.end method

.method public synthetic lambda$setOnItemClickListener$2$SeekbarListItemView(Lcom/hozonauto/widget/interfaces/IOnItemClickListener;Landroid/view/View;)V
    .registers 3

    if-eqz p1, :cond_7

    .line 286
    iget-object p2, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mView:Landroid/view/View;

    invoke-interface {p1, p2}, Lcom/hozonauto/widget/interfaces/IOnItemClickListener;->itemClick(Landroid/view/View;)V

    :cond_7
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 67
    invoke-super {p0}, Lcom/hozonauto/widget/list/BaseListItemView;->onAttachedToWindow()V

    .line 68
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/SeekbarListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 73
    invoke-super {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " title:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SeekbarListItemView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_35

    .line 76
    iget p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mLeftIcon:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/SeekbarListItemView;->setLeftIconResId(I)V

    .line 77
    iget p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mRightIcon:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/SeekbarListItemView;->setRightIconResId(I)V

    :cond_35
    return-void
.end method

.method public registerMultiIconClickListener(Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 223
    iput-object p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mMultiIconClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

    return-void
.end method

.method public setLeftIconClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-eqz p1, :cond_c

    .line 233
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvLeftIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/widget/list/SeekbarListItemView$1;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/widget/list/SeekbarListItemView$1;-><init>(Lcom/hozonauto/widget/list/SeekbarListItemView;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    return-void
.end method

.method public setLeftIconClickable(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickable"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvLeftIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 183
    :cond_5
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method

.method public setLeftIconResId(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 162
    iput p1, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mLeftIcon:I

    .line 163
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvLeftIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_7

    return-void

    :cond_7
    if-eqz p1, :cond_1b

    const/4 v1, 0x0

    .line 167
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 168
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvLeftIcon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_20

    :cond_1b
    const/16 p1, 0x8

    .line 170
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_20
    return-void
.end method

.method public setOnItemClickListener(Lcom/hozonauto/widget/interfaces/IOnItemClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemClickListener"
        }
    .end annotation

    .line 283
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mView:Landroid/view/View;

    if-eqz v0, :cond_c

    .line 284
    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$bRGWccdYbobtxD75j9kO-4MOAPw;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/widget/list/-$$Lambda$SeekbarListItemView$bRGWccdYbobtxD75j9kO-4MOAPw;-><init>(Lcom/hozonauto/widget/list/SeekbarListItemView;Lcom/hozonauto/widget/interfaces/IOnItemClickListener;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    return-void
.end method

.method public setRightIconClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-eqz p1, :cond_c

    .line 249
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvRightIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/widget/list/SeekbarListItemView$2;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/widget/list/SeekbarListItemView$2;-><init>(Lcom/hozonauto/widget/list/SeekbarListItemView;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    return-void
.end method

.method public setRightIconClickable(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickable"
        }
    .end annotation

    .line 192
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvRightIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 195
    :cond_5
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method

.method public setRightIconResId(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvRightIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_19

    const/4 v1, 0x0

    .line 209
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 210
    iget-object v0, p0, Lcom/hozonauto/widget/list/SeekbarListItemView;->mIvRightIcon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1d

    :cond_19
    const/4 p1, 0x4

    .line 212
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1d
    return-void
.end method
