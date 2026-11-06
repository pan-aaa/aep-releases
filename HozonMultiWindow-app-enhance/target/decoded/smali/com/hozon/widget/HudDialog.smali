.class public Lcom/hozon/widget/HudDialog;
.super Ljava/lang/Object;
.source "HudDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/HudDialog$Builder;,
        Lcom/hozon/widget/HudDialog$HUDType;
    }
.end annotation


# instance fields
.field private isFullscreenCenter:Z

.field private isShow:Z

.field private isWarning:Z

.field private mAffectSystemUI:Z

.field private mContentView:Landroid/view/View;

.field private mContext:Landroid/content/Context;

.field private mDialogHeight:I

.field private mDialogWidth:I

.field private mHudView:Landroid/view/View;

.field private mIconDrawable:Landroid/graphics/drawable/Drawable;

.field private mIvIcon:Landroid/widget/ImageView;

.field private mMessage:Ljava/lang/CharSequence;

.field private mOnTouchListener:Landroid/view/View$OnTouchListener;

.field private mOutsideTouchable:Z

.field private mTitle:Ljava/lang/CharSequence;

.field private mTvMessage:Landroid/widget/TextView;

.field private mTvTitle:Landroid/widget/TextView;

.field private mType:I

.field private mWindowManager:Landroid/view/WindowManager;

.field private mWindowTitle:Ljava/lang/CharSequence;

.field private mWindowType:I


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog;->mOutsideTouchable:Z

    .line 34
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog;->mAffectSystemUI:Z

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog;->isShow:Z

    const/4 v1, -0x2

    .line 37
    iput v1, p0, Lcom/hozon/widget/HudDialog;->mDialogWidth:I

    .line 38
    iput v1, p0, Lcom/hozon/widget/HudDialog;->mDialogHeight:I

    .line 45
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog;->isFullscreenCenter:Z

    .line 46
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog;->isWarning:Z

    .line 47
    iput v0, p0, Lcom/hozon/widget/HudDialog;->mType:I

    .line 369
    new-instance v0, Lcom/hozon/widget/HudDialog$1;

    invoke-direct {v0, p0}, Lcom/hozon/widget/HudDialog$1;-><init>(Lcom/hozon/widget/HudDialog;)V

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    .line 69
    iput-object p1, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/hozon/widget/HudDialog$1;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/hozon/widget/HudDialog;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/HudDialog;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/hozon/widget/HudDialog;->mOutsideTouchable:Z

    return p0
.end method

.method static synthetic access$100(Lcom/hozon/widget/HudDialog;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/hozon/widget/HudDialog;->isFullscreenCenter:Z

    return p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/HudDialog;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/hozon/widget/HudDialog;->setHudType(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozon/widget/HudDialog;Landroid/view/View;)Lcom/hozon/widget/HudDialog;
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/hozon/widget/HudDialog;->setHudView(Landroid/view/View;)Lcom/hozon/widget/HudDialog;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozon/widget/HudDialog;Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog;
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/hozon/widget/HudDialog;->setWindowTitle(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozon/widget/HudDialog;I)Lcom/hozon/widget/HudDialog;
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/hozon/widget/HudDialog;->setDialogWidth(I)Lcom/hozon/widget/HudDialog;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozon/widget/HudDialog;I)Lcom/hozon/widget/HudDialog;
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/hozon/widget/HudDialog;->setDialogHeight(I)Lcom/hozon/widget/HudDialog;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/hozon/widget/HudDialog;I)Lcom/hozon/widget/HudDialog;
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/hozon/widget/HudDialog;->setWindowType(I)Lcom/hozon/widget/HudDialog;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozon/widget/HudDialog;Z)Lcom/hozon/widget/HudDialog;
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/hozon/widget/HudDialog;->setFullscreenCenter(Z)Lcom/hozon/widget/HudDialog;

    move-result-object p0

    return-object p0
.end method

.method private createPopupLayoutParams(Landroid/os/IBinder;Landroid/view/View;)Landroid/view/WindowManager$LayoutParams;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "token",
            "view"
        }
    .end annotation

    .line 74
    new-instance p2, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p2}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const v0, 0x1840200

    .line 75
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 76
    iget v0, p0, Lcom/hozon/widget/HudDialog;->mWindowType:I

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 v0, -0x3

    .line 77
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 78
    iget v0, p0, Lcom/hozon/widget/HudDialog;->mDialogWidth:I

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v0, -0x2

    .line 79
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 80
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v0

    const/16 v1, 0x11

    if-eqz v0, :cond_0

    .line 81
    iput v1, p2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    const/16 v0, 0x51

    .line 83
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 84
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 85
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$dimen;->dp_216:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_0

    .line 87
    :cond_1
    iget v0, p0, Lcom/hozon/widget/HudDialog;->mType:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    .line 88
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$dimen;->dp_298:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_0

    .line 90
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$dimen;->dp_316:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 94
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mWindowTitle:Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    .line 95
    invoke-virtual {p2, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 97
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 99
    :goto_1
    iput-object p1, p2, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    .line 100
    sget p1, Lcom/hozon/R$style;->HozonTheme_Widget_HUDDialog:I

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 101
    iget-boolean p1, p0, Lcom/hozon/widget/HudDialog;->mAffectSystemUI:Z

    if-nez p1, :cond_4

    .line 102
    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 104
    :cond_4
    iget-boolean p1, p0, Lcom/hozon/widget/HudDialog;->isFullscreenCenter:Z

    if-eqz p1, :cond_5

    const/4 p1, 0x0

    .line 106
    invoke-virtual {p2, p1}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    .line 107
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mWindowTitle:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, -0x1

    .line 108
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 109
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 110
    iput v1, p2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 111
    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 112
    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    const v0, 0xc000400

    or-int/2addr p1, v0

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    :cond_5
    return-object p2
.end method

.method private setAffectSystemUI(Z)Lcom/hozon/widget/HudDialog;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "affectSystemUI"
        }
    .end annotation

    .line 233
    iput-boolean p1, p0, Lcom/hozon/widget/HudDialog;->mAffectSystemUI:Z

    return-object p0
.end method

.method private setDialogHeight(I)Lcom/hozon/widget/HudDialog;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 249
    iput p1, p0, Lcom/hozon/widget/HudDialog;->mDialogHeight:I

    return-object p0
.end method

.method private setDialogWidth(I)Lcom/hozon/widget/HudDialog;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 241
    iput p1, p0, Lcom/hozon/widget/HudDialog;->mDialogWidth:I

    return-object p0
.end method

.method private setFullscreenCenter(Z)Lcom/hozon/widget/HudDialog;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fullscreenCenter"
        }
    .end annotation

    .line 124
    iput-boolean p1, p0, Lcom/hozon/widget/HudDialog;->isFullscreenCenter:Z

    return-object p0
.end method

.method private setHudType(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hudType"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto/16 :goto_0

    .line 152
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/hozon/R$layout;->view_hud_text:I

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    .line 153
    sget v1, Lcom/hozon/R$id;->fl_hud_base:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mContentView:Landroid/view/View;

    .line 154
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->tv_hud_message:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvMessage:Landroid/widget/TextView;

    .line 155
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->tv_hud_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvTitle:Landroid/widget/TextView;

    .line 156
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvMessage:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mMessage:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->hud_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HudDialog;->mDialogWidth:I

    .line 159
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->hud_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HudDialog;->mDialogHeight:I

    goto/16 :goto_0

    .line 144
    :cond_1
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/hozon/R$layout;->view_hud_loading:I

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    .line 145
    sget v1, Lcom/hozon/R$id;->fl_hud_base:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mContentView:Landroid/view/View;

    .line 146
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->tv_hud_message:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvMessage:Landroid/widget/TextView;

    .line 147
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mMessage:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, -0x2

    .line 148
    iput v0, p0, Lcom/hozon/widget/HudDialog;->mDialogWidth:I

    .line 149
    iput v0, p0, Lcom/hozon/widget/HudDialog;->mDialogHeight:I

    goto :goto_0

    .line 134
    :cond_2
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/hozon/R$layout;->view_hud_normal:I

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    .line 135
    sget v1, Lcom/hozon/R$id;->fl_hud_base:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mContentView:Landroid/view/View;

    .line 136
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->iv_hud_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mIvIcon:Landroid/widget/ImageView;

    .line 137
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mIconDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 138
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->tv_hud_message:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvMessage:Landroid/widget/TextView;

    .line 139
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mMessage:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->hud_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HudDialog;->mDialogWidth:I

    .line 141
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->hud_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HudDialog;->mDialogHeight:I

    .line 162
    :goto_0
    iput p1, p0, Lcom/hozon/widget/HudDialog;->mType:I

    return-void
.end method

.method private setHudView(Landroid/view/View;)Lcom/hozon/widget/HudDialog;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hudView"
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    return-object p0
.end method

.method private setWindowTitle(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 276
    iput-object p1, p0, Lcom/hozon/widget/HudDialog;->mWindowTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method private setWindowType(I)Lcom/hozon/widget/HudDialog;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowType"
        }
    .end annotation

    .line 265
    iput p1, p0, Lcom/hozon/widget/HudDialog;->mWindowType:I

    .line 266
    iget-object p1, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 267
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$string;->method_call_order_exception:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-object p0
.end method


# virtual methods
.method public dismiss()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "dismiss HudDialog"

    .line 358
    invoke-static {v1}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;)V

    .line 359
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 360
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 363
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 365
    :cond_0
    :goto_0
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog;->isShow:Z

    return-void

    :goto_1
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog;->isShow:Z

    .line 366
    throw v1
.end method

.method public getHudView()Landroid/view/View;
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    return-object v0
.end method

.method public getIconView()Landroid/widget/ImageView;
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mIvIcon:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getMessageView()Landroid/widget/TextView;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvMessage:Landroid/widget/TextView;

    return-object v0
.end method

.method public getTitleView()Landroid/widget/TextView;
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method public isShow()Z
    .locals 1

    .line 257
    iget-boolean v0, p0, Lcom/hozon/widget/HudDialog;->isShow:Z

    return v0
.end method

.method public isWarning()Z
    .locals 1

    .line 198
    iget-boolean v0, p0, Lcom/hozon/widget/HudDialog;->isWarning:Z

    return v0
.end method

.method public onConfigurationChanged()V
    .locals 3

    .line 166
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvMessage:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 167
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->text_color_gray_60:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/HudDialog;->isWarning:Z

    invoke-virtual {p0, v0}, Lcom/hozon/widget/HudDialog;->setWarning(Z)V

    .line 170
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 171
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->text_color_gray_100:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 173
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mIvIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    .line 174
    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mIconDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    return-void
.end method

.method public setIcon(I)Lcom/hozon/widget/HudDialog;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 297
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/HudDialog;->setIcon(Landroid/graphics/drawable/Drawable;)Lcom/hozon/widget/HudDialog;

    return-object p0
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)Lcom/hozon/widget/HudDialog;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 285
    iput-object p1, p0, Lcom/hozon/widget/HudDialog;->mIconDrawable:Landroid/graphics/drawable/Drawable;

    .line 286
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mIvIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 287
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-object p0
.end method

.method public setMessage(I)Lcom/hozon/widget/HudDialog;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 339
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/HudDialog;->setMessage(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog;

    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 327
    iput-object p1, p0, Lcom/hozon/widget/HudDialog;->mMessage:Ljava/lang/CharSequence;

    .line 328
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvMessage:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 329
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public setOutSideCancelable(Z)Lcom/hozon/widget/HudDialog;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "outSideCancelable"
        }
    .end annotation

    .line 216
    iput-boolean p1, p0, Lcom/hozon/widget/HudDialog;->mOutsideTouchable:Z

    return-object p0
.end method

.method public setTitle(I)Lcom/hozon/widget/HudDialog;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 318
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/HudDialog;->setTitle(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog;

    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/hozon/widget/HudDialog;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 306
    iput-object p1, p0, Lcom/hozon/widget/HudDialog;->mTitle:Ljava/lang/CharSequence;

    .line 307
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 308
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public setWarning(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "warning"
        }
    .end annotation

    .line 205
    iput-boolean p1, p0, Lcom/hozon/widget/HudDialog;->isWarning:Z

    .line 206
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContentView:Landroid/view/View;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 207
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 208
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContentView:Landroid/view/View;

    if-eqz p1, :cond_0

    sget p1, Lcom/hozon/R$drawable;->bg_hud_warning:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/hozon/R$drawable;->bg_hud:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_1
    return-void
.end method

.method public show()Lcom/hozon/widget/HudDialog;
    .locals 4

    .line 344
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "HudDialog--show--is showing"

    .line 345
    invoke-static {v0}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;)V

    return-object p0

    :cond_0
    const-string v0, "show HudDialog"

    .line 348
    invoke-static {v0}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;)V

    .line 349
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mContext:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/hozon/widget/HudDialog;->mWindowManager:Landroid/view/WindowManager;

    .line 350
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 351
    iget-object v0, p0, Lcom/hozon/widget/HudDialog;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozon/widget/HudDialog;->mHudView:Landroid/view/View;

    invoke-direct {p0, v2, v3}, Lcom/hozon/widget/HudDialog;->createPopupLayoutParams(Landroid/os/IBinder;Landroid/view/View;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 352
    iput-boolean v0, p0, Lcom/hozon/widget/HudDialog;->isShow:Z

    return-object p0
.end method
