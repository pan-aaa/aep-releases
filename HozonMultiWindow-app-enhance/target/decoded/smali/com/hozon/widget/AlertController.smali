.class public Lcom/hozon/widget/AlertController;
.super Ljava/lang/Object;
.source "AlertController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/AlertController$OnWindowCloseListener;,
        Lcom/hozon/widget/AlertController$OnWindowDismissListener;,
        Lcom/hozon/widget/AlertController$BottomButtonCLickListener;,
        Lcom/hozon/widget/AlertController$AlertParams;
    }
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private final TIME_INTERVAL:I

.field private defaultDismiss:Z

.field private isFullScreenCenter:Z

.field private isWindowTransparent:Z

.field private lastClickTime:J

.field private final mAlertDialog:Lcom/hozon/widget/AlertDialog;

.field private mBottomButton:Landroid/widget/LinearLayout;

.field private mButtonNegative:Landroid/widget/Button;

.field private mButtonNegativeText:Ljava/lang/CharSequence;

.field private mButtonNeutral:Landroid/widget/Button;

.field private mButtonNeutralText:Ljava/lang/CharSequence;

.field private mButtonPositive:Landroid/widget/Button;

.field private mButtonPositiveStyle:I

.field private mButtonPositiveText:Ljava/lang/CharSequence;

.field private mCheckBox:Landroid/widget/CheckBox;

.field private mContentView:Landroid/view/View;

.field private final mContext:Landroid/content/Context;

.field private mDialogRootView:Landroid/widget/LinearLayout;

.field private mDialogRootViewBgRes:I

.field private mDialogView:Landroid/widget/FrameLayout;

.field private mFlInclude:Landroid/widget/LinearLayout;

.field private mMessageView:Landroid/widget/TextView;

.field private mNegativeButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private mNeutralButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private mOnWindowDismissListener:Lcom/hozon/widget/AlertController$OnWindowDismissListener;

.field private mPositiveButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private mTitleView:Landroid/widget/TextView;

.field private mTvOutLink:Landroid/widget/TextView;

.field protected final mWindow:Landroid/view/Window;

.field private onDismissListener:Landroid/content/DialogInterface$OnDismissListener;


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/hozon/widget/AlertDialog;Landroid/view/Window;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "di",
            "window"
        }
    .end annotation

    .line 394
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "AlertController--"

    .line 34
    iput-object v0, p0, Lcom/hozon/widget/AlertController;->TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 52
    iput-boolean v0, p0, Lcom/hozon/widget/AlertController;->defaultDismiss:Z

    const/4 v1, 0x0

    .line 53
    iput-boolean v1, p0, Lcom/hozon/widget/AlertController;->isFullScreenCenter:Z

    .line 54
    iput-boolean v1, p0, Lcom/hozon/widget/AlertController;->isWindowTransparent:Z

    const-wide/16 v2, 0x0

    .line 55
    iput-wide v2, p0, Lcom/hozon/widget/AlertController;->lastClickTime:J

    const/16 v2, 0x12c

    .line 56
    iput v2, p0, Lcom/hozon/widget/AlertController;->TIME_INTERVAL:I

    .line 57
    iput v1, p0, Lcom/hozon/widget/AlertController;->mDialogRootViewBgRes:I

    .line 395
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    .line 396
    iput-object p2, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    .line 397
    iput-object p3, p0, Lcom/hozon/widget/AlertController;->mWindow:Landroid/view/Window;

    .line 398
    invoke-virtual {p3, v0}, Landroid/view/Window;->requestFeature(I)Z

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/AlertController;)Lcom/hozon/widget/AlertDialog;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozon/widget/AlertController;)Lcom/hozon/widget/AlertController$OnWindowDismissListener;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/hozon/widget/AlertController;->mOnWindowDismissListener:Lcom/hozon/widget/AlertController$OnWindowDismissListener;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/AlertController;->addCheckBox(Ljava/lang/CharSequence;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/hozon/widget/AlertController;->addOutLinkButton(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/hozon/widget/AlertController;I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/hozon/widget/AlertController;->setBackground(I)V

    return-void
.end method

.method static synthetic access$1300(Lcom/hozon/widget/AlertController;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/hozon/widget/AlertController;->setWindowBackground()V

    return-void
.end method

.method static synthetic access$1400(Lcom/hozon/widget/AlertController;Z)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/hozon/widget/AlertController;->setCancelable(Z)V

    return-void
.end method

.method static synthetic access$202(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->mButtonPositiveText:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic access$302(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->mButtonNegativeText:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic access$402(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->mButtonNeutralText:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static synthetic access$502(Lcom/hozon/widget/AlertController;Landroid/content/DialogInterface$OnClickListener;)Landroid/content/DialogInterface$OnClickListener;
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->mPositiveButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p1
.end method

.method static synthetic access$602(Lcom/hozon/widget/AlertController;Landroid/content/DialogInterface$OnClickListener;)Landroid/content/DialogInterface$OnClickListener;
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->mNegativeButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p1
.end method

.method static synthetic access$702(Lcom/hozon/widget/AlertController;Landroid/content/DialogInterface$OnClickListener;)Landroid/content/DialogInterface$OnClickListener;
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->mNeutralButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p1
.end method

.method static synthetic access$802(Lcom/hozon/widget/AlertController;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/hozon/widget/AlertController;->mButtonPositiveStyle:I

    return p1
.end method

.method static synthetic access$900(Lcom/hozon/widget/AlertController;Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/hozon/widget/AlertController;->initDialogView(Landroid/content/Context;)V

    return-void
.end method

.method private addCheckBox(Ljava/lang/CharSequence;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "checkText",
            "listener"
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->view_checkbox:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 98
    sget v1, Lcom/hozon/R$id;->cb_check:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    iput-object v1, p0, Lcom/hozon/widget/AlertController;->mCheckBox:Landroid/widget/CheckBox;

    .line 99
    invoke-virtual {v1, p1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 100
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 101
    invoke-virtual {p0, v0}, Lcom/hozon/widget/AlertController;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addOutLinkButton(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "linkText",
            "listener"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->view_outlink_button:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 113
    sget v1, Lcom/hozon/R$id;->tv_out_link:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozon/widget/AlertController;->mTvOutLink:Landroid/widget/TextView;

    .line 114
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mTvOutLink:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    invoke-virtual {p0, v0}, Lcom/hozon/widget/AlertController;->addView(Landroid/view/View;)V

    return-void
.end method

.method private centerButton(Landroid/widget/Button;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "button"
        }
    .end annotation

    .line 346
    invoke-virtual {p1}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x1

    .line 347
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v1, 0x3f000000    # 0.5f

    .line 348
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 349
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static create(Landroid/content/Context;Lcom/hozon/widget/AlertDialog;Landroid/view/Window;)Lcom/hozon/widget/AlertController;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "di",
            "window"
        }
    .end annotation

    .line 170
    new-instance v0, Lcom/hozon/widget/AlertController;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozon/widget/AlertController;-><init>(Landroid/content/Context;Lcom/hozon/widget/AlertDialog;Landroid/view/Window;)V

    return-object v0
.end method

.method private initDialogView(Landroid/content/Context;)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 226
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->view_dialog:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    .line 227
    sget v1, Lcom/hozon/R$id;->fl_dialog:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogRootView:Landroid/widget/LinearLayout;

    .line 228
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    sget v1, Lcom/hozon/R$id;->buttonPanel:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozon/widget/AlertController;->mBottomButton:Landroid/widget/LinearLayout;

    .line 229
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    sget v1, Lcom/hozon/R$id;->fl_include:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozon/widget/AlertController;->mFlInclude:Landroid/widget/LinearLayout;

    .line 230
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    sget v1, Lcom/hozon/R$id;->tv_title:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/AlertController;->mTitleView:Landroid/widget/TextView;

    .line 231
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    sget v1, Lcom/hozon/R$id;->tv_message:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/AlertController;->mMessageView:Landroid/widget/TextView;

    .line 232
    invoke-static {}, Landroid/text/method/ScrollingMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 233
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mBottomButton:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/hozon/widget/AlertController;->setupButtons(Landroid/view/ViewGroup;)V

    .line 234
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mWindow:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 235
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mWindow:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    .line 236
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 237
    iget-boolean v1, p0, Lcom/hozon/widget/AlertController;->isFullScreenCenter:Z

    if-eqz v1, :cond_0

    .line 238
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 239
    iget-object v1, p0, Lcom/hozon/widget/AlertController;->mWindow:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 240
    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    goto :goto_0

    .line 242
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 243
    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    :goto_0
    const p1, 0x40020

    .line 245
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 246
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mWindow:Landroid/view/Window;

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 247
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 248
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    new-instance v0, Lcom/hozon/widget/AlertController$1;

    invoke-direct {v0, p0}, Lcom/hozon/widget/AlertController$1;-><init>(Lcom/hozon/widget/AlertController;)V

    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertDialog;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private setBackground(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 402
    iput p1, p0, Lcom/hozon/widget/AlertController;->mDialogRootViewBgRes:I

    .line 403
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogRootView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    return-void
.end method

.method private setCancelable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cancelable"
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/AlertDialog;->setCancelable(Z)V

    return-void
.end method

.method private setWindowBackground()V
    .locals 1

    .line 166
    sget v0, Lcom/hozon/R$drawable;->bg_dialog_window:I

    invoke-direct {p0, v0}, Lcom/hozon/widget/AlertController;->setWindowBackground(I)V

    return-void
.end method

.method private setWindowBackground(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 411
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    return-void
.end method

.method private static shouldCenterSingleButton(Landroid/content/Context;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 353
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 354
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    sget v1, Lcom/hozon/R$attr;->alertDialogCenterButtons:I

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 355
    iget p0, v0, Landroid/util/TypedValue;->data:I

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method private updateButton(Landroid/widget/Button;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "button"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 325
    :cond_0
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x0

    .line 326
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 327
    invoke-virtual {p1}, Landroid/widget/Button;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 329
    iget v0, p0, Lcom/hozon/widget/AlertController;->mButtonPositiveStyle:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 330
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$color;->color_button_text_default:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 331
    sget v0, Lcom/hozon/R$drawable;->bg_button_warning:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_0

    :cond_1
    if-ne v0, v1, :cond_2

    .line 333
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$color;->color_button_text_only:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 334
    sget v0, Lcom/hozon/R$drawable;->bg_button_dark:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_0

    .line 336
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$color;->color_button_text_default:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 337
    sget v0, Lcom/hozon/R$drawable;->bg_button_default:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_0

    .line 340
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$color;->color_button_text_only:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 341
    sget v0, Lcom/hozon/R$drawable;->bg_button_dark:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 65
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mFlInclude:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mFlInclude:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public getCheckBox()Landroid/widget/CheckBox;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mCheckBox:Landroid/widget/CheckBox;

    return-object v0
.end method

.method public getContentView()Landroid/view/View;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mContentView:Landroid/view/View;

    return-object v0
.end method

.method getMessageView()Landroid/widget/TextView;
    .locals 1

    .line 425
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mMessageView:Landroid/widget/TextView;

    return-object v0
.end method

.method getRootView()Landroid/view/View;
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method getTitleView()Landroid/widget/TextView;
    .locals 1

    .line 421
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mTitleView:Landroid/widget/TextView;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 139
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 140
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AlertController--"

    invoke-static {v2, v1}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    sget v1, Lcom/hozon/R$id;->button_positive:I

    if-ne v0, v1, :cond_0

    .line 142
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mPositiveButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_2

    .line 143
    iget-object v1, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    goto :goto_0

    .line 145
    :cond_0
    sget v1, Lcom/hozon/R$id;->button_negative:I

    if-ne v0, v1, :cond_1

    .line 146
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mNegativeButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_2

    .line 147
    iget-object v1, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    goto :goto_0

    .line 149
    :cond_1
    sget v1, Lcom/hozon/R$id;->button_neutral:I

    if-ne v0, v1, :cond_2

    .line 150
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mNeutralButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_2

    .line 151
    iget-object v1, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 154
    :cond_2
    :goto_0
    iget-boolean p1, p0, Lcom/hozon/widget/AlertController;->defaultDismiss:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 155
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->onDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    if-eqz p1, :cond_3

    .line 156
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    invoke-interface {p1, v0}, Landroid/content/DialogInterface$OnDismissListener;->onDismiss(Landroid/content/DialogInterface;)V

    .line 158
    :cond_3
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    invoke-virtual {p1}, Lcom/hozon/widget/AlertDialog;->dismiss()V

    :cond_4
    return-void
.end method

.method onConfigurationChanged()V
    .locals 3

    .line 193
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogRootView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    .line 194
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 195
    iget-boolean v0, p0, Lcom/hozon/widget/AlertController;->isWindowTransparent:Z

    if-nez v0, :cond_2

    .line 196
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPlatformProduct(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 197
    invoke-direct {p0}, Lcom/hozon/widget/AlertController;->setWindowBackground()V

    goto :goto_0

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 200
    iget-boolean v0, p0, Lcom/hozon/widget/AlertController;->isFullScreenCenter:Z

    if-eqz v0, :cond_1

    .line 201
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    sget v1, Lcom/hozon/R$drawable;->bg_dialog_window:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    goto :goto_0

    .line 203
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogView:Landroid/widget/FrameLayout;

    sget v1, Lcom/hozon/R$drawable;->bg_dialog_window_corner:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 207
    :cond_2
    :goto_0
    iget v0, p0, Lcom/hozon/widget/AlertController;->mDialogRootViewBgRes:I

    if-eqz v0, :cond_3

    .line 208
    iget-object v1, p0, Lcom/hozon/widget/AlertController;->mDialogRootView:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_1

    .line 210
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogRootView:Landroid/widget/LinearLayout;

    sget v1, Lcom/hozon/R$drawable;->bg_dialog_background:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 213
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mTitleView:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 214
    iget-object v1, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->text_color_gray_100:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 216
    :cond_5
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mMessageView:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    .line 217
    iget-object v1, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->text_color_gray_100:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 219
    :cond_6
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mBottomButton:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_7

    .line 220
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mBottomButton:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/hozon/widget/AlertController;->setupButtons(Landroid/view/ViewGroup;)V

    :cond_7
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "event"
        }
    .end annotation

    .line 125
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_1

    .line 126
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    .line 127
    iget-wide v0, p0, Lcom/hozon/widget/AlertController;->lastClickTime:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x12c

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 128
    iput-wide p1, p0, Lcom/hozon/widget/AlertController;->lastClickTime:J

    const-string p1, "AlertController--"

    const-string p2, "click--be return"

    .line 129
    invoke-static {p1, p2}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    .line 132
    :cond_0
    iput-wide p1, p0, Lcom/hozon/widget/AlertController;->lastClickTime:J

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "whichButton",
            "text",
            "listener"
        }
    .end annotation

    const/4 v0, -0x3

    if-eq p1, v0, :cond_2

    const/4 v0, -0x2

    if-eq p1, v0, :cond_1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 368
    iput-object p2, p0, Lcom/hozon/widget/AlertController;->mButtonPositiveText:Ljava/lang/CharSequence;

    .line 369
    iput-object p3, p0, Lcom/hozon/widget/AlertController;->mPositiveButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

    goto :goto_0

    .line 380
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Button does not exist"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 372
    :cond_1
    iput-object p2, p0, Lcom/hozon/widget/AlertController;->mButtonNegativeText:Ljava/lang/CharSequence;

    .line 373
    iput-object p3, p0, Lcom/hozon/widget/AlertController;->mNegativeButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

    goto :goto_0

    .line 376
    :cond_2
    iput-object p2, p0, Lcom/hozon/widget/AlertController;->mButtonNeutralText:Ljava/lang/CharSequence;

    .line 377
    iput-object p3, p0, Lcom/hozon/widget/AlertController;->mNeutralButtonClickListener:Landroid/content/DialogInterface$OnClickListener;

    :goto_0
    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->mContentView:Landroid/view/View;

    .line 75
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x11

    .line 76
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 77
    iget-object v1, p0, Lcom/hozon/widget/AlertController;->mFlInclude:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mFlInclude:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 79
    iget-object p1, p0, Lcom/hozon/widget/AlertController;->mMessageView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method setDefaultDismiss(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "defaultDismiss"
        }
    .end annotation

    .line 385
    iput-boolean p1, p0, Lcom/hozon/widget/AlertController;->defaultDismiss:Z

    return-void
.end method

.method protected setDialogView(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 177
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogRootView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 178
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 179
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mDialogRootView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public setFullScreenCenter(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fullScreenCenter"
        }
    .end annotation

    .line 184
    iput-boolean p1, p0, Lcom/hozon/widget/AlertController;->isFullScreenCenter:Z

    .line 185
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mAlertDialog:Lcom/hozon/widget/AlertDialog;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/AlertDialog;->setFullScreenCenter(Z)V

    return-void
.end method

.method public setMessage(Ljava/lang/CharSequence;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 430
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mMessageView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 431
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method setMessageGravity(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 389
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mMessageView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 390
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    :cond_0
    return-void
.end method

.method public setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onDismissListener"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->onDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    return-void
.end method

.method public setOnWindowDismissListener(Lcom/hozon/widget/AlertController$OnWindowDismissListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onWindowDismissListener"
        }
    .end annotation

    .line 407
    iput-object p1, p0, Lcom/hozon/widget/AlertController;->mOnWindowDismissListener:Lcom/hozon/widget/AlertController$OnWindowDismissListener;

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 415
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mTitleView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 416
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setWindowTransparent(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowTransparent"
        }
    .end annotation

    .line 189
    iput-boolean p1, p0, Lcom/hozon/widget/AlertController;->isWindowTransparent:Z

    return-void
.end method

.method protected setupButtons(Landroid/view/ViewGroup;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "buttonPanel"
        }
    .end annotation

    .line 268
    sget v0, Lcom/hozon/R$id;->button_positive:I

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/hozon/widget/AlertController;->mButtonPositive:Landroid/widget/Button;

    const/4 v1, 0x1

    .line 269
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 270
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mButtonPositive:Landroid/widget/Button;

    invoke-direct {p0, v0}, Lcom/hozon/widget/AlertController;->updateButton(Landroid/widget/Button;)V

    .line 271
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mButtonPositiveText:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 272
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mButtonPositive:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    move v0, v3

    goto :goto_0

    .line 274
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mButtonPositive:Landroid/widget/Button;

    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonPositiveText:Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 275
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mButtonPositive:Landroid/widget/Button;

    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonPositiveText:Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 276
    iget-object v0, p0, Lcom/hozon/widget/AlertController;->mButtonPositive:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    move v0, v1

    .line 279
    :goto_0
    sget v4, Lcom/hozon/R$id;->button_negative:I

    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNegative:Landroid/widget/Button;

    const/4 v5, 0x2

    .line 280
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 281
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNegative:Landroid/widget/Button;

    invoke-direct {p0, v4}, Lcom/hozon/widget/AlertController;->updateButton(Landroid/widget/Button;)V

    .line 282
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNegativeText:Ljava/lang/CharSequence;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 283
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNegative:Landroid/widget/Button;

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 285
    :cond_1
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNegative:Landroid/widget/Button;

    iget-object v6, p0, Lcom/hozon/widget/AlertController;->mButtonNegativeText:Ljava/lang/CharSequence;

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 286
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNegative:Landroid/widget/Button;

    iget-object v6, p0, Lcom/hozon/widget/AlertController;->mButtonNegativeText:Ljava/lang/CharSequence;

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 287
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNegative:Landroid/widget/Button;

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setVisibility(I)V

    or-int/lit8 v0, v0, 0x2

    .line 290
    :goto_1
    sget v4, Lcom/hozon/R$id;->button_neutral:I

    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNeutral:Landroid/widget/Button;

    const/4 v6, 0x3

    .line 291
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 292
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNeutral:Landroid/widget/Button;

    invoke-direct {p0, v4}, Lcom/hozon/widget/AlertController;->updateButton(Landroid/widget/Button;)V

    .line 293
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNeutralText:Ljava/lang/CharSequence;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 294
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNeutral:Landroid/widget/Button;

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_2

    .line 296
    :cond_2
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNeutral:Landroid/widget/Button;

    iget-object v7, p0, Lcom/hozon/widget/AlertController;->mButtonNeutralText:Ljava/lang/CharSequence;

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 297
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNeutral:Landroid/widget/Button;

    iget-object v7, p0, Lcom/hozon/widget/AlertController;->mButtonNeutralText:Ljava/lang/CharSequence;

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 298
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNeutral:Landroid/widget/Button;

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setVisibility(I)V

    or-int/lit8 v0, v0, 0x3

    .line 301
    :goto_2
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/hozon/widget/AlertController;->shouldCenterSingleButton(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_5

    if-ne v0, v1, :cond_3

    .line 307
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonPositive:Landroid/widget/Button;

    invoke-direct {p0, v4}, Lcom/hozon/widget/AlertController;->centerButton(Landroid/widget/Button;)V

    goto :goto_3

    :cond_3
    if-ne v0, v5, :cond_4

    .line 309
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNegative:Landroid/widget/Button;

    invoke-direct {p0, v4}, Lcom/hozon/widget/AlertController;->centerButton(Landroid/widget/Button;)V

    goto :goto_3

    :cond_4
    if-ne v0, v6, :cond_5

    .line 311
    iget-object v4, p0, Lcom/hozon/widget/AlertController;->mButtonNeutral:Landroid/widget/Button;

    invoke-direct {p0, v4}, Lcom/hozon/widget/AlertController;->centerButton(Landroid/widget/Button;)V

    :cond_5
    :goto_3
    if-eqz v0, :cond_6

    goto :goto_4

    :cond_6
    move v1, v3

    :goto_4
    if-nez v1, :cond_7

    .line 317
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_7
    return-void
.end method
