.class public Lcom/hozon/widget/AlertDialog$Builder;
.super Landroid/app/AlertDialog$Builder;
.source "AlertDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final P:Lcom/hozon/widget/AlertController$AlertParams;

.field private mAffectSystemUI:Z

.field private windowTitle:Ljava/lang/CharSequence;

.field private windowTransparent:Z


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

    .line 203
    invoke-static {p1}, Lcom/hozon/widget/AlertDialog$Builder;->resolveDialogTheme(Landroid/content/Context;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "themeResId"
        }
    .end annotation

    .line 207
    invoke-direct {p0, p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const/4 p2, 0x1

    .line 198
    iput-boolean p2, p0, Lcom/hozon/widget/AlertDialog$Builder;->mAffectSystemUI:Z

    const/4 p2, 0x0

    .line 199
    iput-boolean p2, p0, Lcom/hozon/widget/AlertDialog$Builder;->windowTransparent:Z

    .line 208
    new-instance p2, Lcom/hozon/widget/AlertController$AlertParams;

    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-static {p1}, Lcom/hozon/widget/AlertDialog$Builder;->resolveDialogTheme(Landroid/content/Context;)I

    move-result v1

    invoke-direct {v0, p1, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {p2, v0}, Lcom/hozon/widget/AlertController$AlertParams;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    return-void
.end method

.method private static resolveDialogTheme(Landroid/content/Context;)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 385
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 386
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const v1, 0x1010309

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 387
    iget p0, v0, Landroid/util/TypedValue;->resourceId:I

    return p0
.end method


# virtual methods
.method public bridge synthetic create()Landroid/app/AlertDialog;
    .locals 1

    .line 196
    invoke-virtual {p0}, Lcom/hozon/widget/AlertDialog$Builder;->create()Lcom/hozon/widget/AlertDialog;

    move-result-object v0

    return-object v0
.end method

.method public create()Lcom/hozon/widget/AlertDialog;
    .locals 5

    .line 479
    new-instance v0, Lcom/hozon/widget/AlertDialog;

    iget-object v1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v1, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozon/widget/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 480
    iget-object v1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    invoke-static {v0}, Lcom/hozon/widget/AlertDialog;->access$400(Lcom/hozon/widget/AlertDialog;)Lcom/hozon/widget/AlertController;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/hozon/widget/AlertController$AlertParams;->apply(Lcom/hozon/widget/AlertController;)V

    .line 481
    iget-object v1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-boolean v1, v1, Lcom/hozon/widget/AlertController$AlertParams;->mCancelable:Z

    invoke-virtual {v0, v1}, Lcom/hozon/widget/AlertDialog;->setCancelable(Z)V

    .line 482
    iget-object v1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-boolean v1, v1, Lcom/hozon/widget/AlertController$AlertParams;->mCancelable:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 483
    invoke-virtual {v0, v2}, Lcom/hozon/widget/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 485
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v1, Lcom/hozon/widget/AlertController$AlertParams;->mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 486
    iget-object v1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v1, Lcom/hozon/widget/AlertController$AlertParams;->mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 487
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 488
    iget-boolean v3, p0, Lcom/hozon/widget/AlertDialog$Builder;->mAffectSystemUI:Z

    if-nez v3, :cond_1

    .line 489
    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v3, v3, 0x8

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 491
    :cond_1
    iget-object v3, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-boolean v3, v3, Lcom/hozon/widget/AlertController$AlertParams;->isFullScreenCenter:Z

    if-eqz v3, :cond_2

    const/4 v3, -0x1

    .line 492
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v3, 0x11

    .line 493
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v3, 0x0

    .line 494
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 495
    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const v4, 0xc000400

    or-int/2addr v3, v4

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 497
    :cond_2
    iget-object v3, p0, Lcom/hozon/widget/AlertDialog$Builder;->windowTitle:Ljava/lang/CharSequence;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 498
    iget-object v3, p0, Lcom/hozon/widget/AlertDialog$Builder;->windowTitle:Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 500
    :cond_3
    iget-object v3, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v3, v3, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 502
    :goto_0
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 503
    iget-object v1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v1, Lcom/hozon/widget/AlertController$AlertParams;->mOnKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    if-eqz v1, :cond_4

    .line 504
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 506
    :cond_4
    iget-boolean v1, p0, Lcom/hozon/widget/AlertDialog$Builder;->windowTransparent:Z

    if-eqz v1, :cond_5

    .line 507
    invoke-virtual {v0, v2}, Lcom/hozon/widget/AlertDialog;->setWindowTransparent(Z)V

    :cond_5
    return-object v0
.end method

.method public setAffectSystemUI(Z)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "affect"
        }
    .end annotation

    .line 448
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog$Builder;->mAffectSystemUI:Z

    return-object p0
.end method

.method public setBackground(I)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 435
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mBackgroundRes:I

    return-object p0
.end method

.method public bridge synthetic setCancelable(Z)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "cancelable"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setCancelable(Z)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setCancelable(Z)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cancelable"
        }
    .end annotation

    .line 216
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-boolean p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mCancelable:Z

    return-object p0
.end method

.method public setContentView(I)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutResId"
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->messageContentView:Landroid/view/View;

    return-object p0
.end method

.method public setContentView(Landroid/view/View;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 224
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->messageContentView:Landroid/view/View;

    return-object p0
.end method

.method public setDefaultDismiss(Z)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "defaultDismiss"
        }
    .end annotation

    .line 263
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-boolean p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->defaultDismiss:Z

    return-object p0
.end method

.method public setDialogView(I)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutResId"
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->contentView:Landroid/view/View;

    return-object p0
.end method

.method public setDialogView(Landroid/view/View;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 240
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->contentView:Landroid/view/View;

    return-object p0
.end method

.method public setFullScreenCenter(Z)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fullScreenCenter"
        }
    .end annotation

    .line 443
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-boolean p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->isFullScreenCenter:Z

    return-object p0
.end method

.method public bridge synthetic setMessage(I)Landroid/app/AlertDialog$Builder;
    .locals 0
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "messageId"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setMessage(I)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "message"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setMessage(I)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 2
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "messageId"
        }
    .end annotation

    .line 416
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mMessage:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 426
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mMessage:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setMessageGravity(I)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 453
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mMessageGravity:I

    return-object p0
.end method

.method public bridge synthetic setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010
        }
        names = {
            "textId",
            "listener"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010
        }
        names = {
            "text",
            "listener"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 2
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "textId",
            "listener"
        }
    .end annotation

    .line 316
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mNegativeButtonText:Ljava/lang/CharSequence;

    .line 317
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p2, p1, Lcom/hozon/widget/AlertController$AlertParams;->mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "text",
            "listener"
        }
    .end annotation

    .line 329
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mNegativeButtonText:Ljava/lang/CharSequence;

    .line 330
    iput-object p2, v0, Lcom/hozon/widget/AlertController$AlertParams;->mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public bridge synthetic setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010
        }
        names = {
            "textId",
            "listener"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010
        }
        names = {
            "text",
            "listener"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 2
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "textId",
            "listener"
        }
    .end annotation

    .line 342
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mNeutralButtonText:Ljava/lang/CharSequence;

    .line 343
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p2, p1, Lcom/hozon/widget/AlertController$AlertParams;->mNeutralButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "text",
            "listener"
        }
    .end annotation

    .line 355
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mNeutralButtonText:Ljava/lang/CharSequence;

    .line 356
    iput-object p2, v0, Lcom/hozon/widget/AlertController$AlertParams;->mNeutralButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public bridge synthetic setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "onCancelListener"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onCancelListener"
        }
    .end annotation

    .line 365
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    return-object p0
.end method

.method public bridge synthetic setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "onDismissListener"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onDismissListener"
        }
    .end annotation

    .line 374
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    return-object p0
.end method

.method public bridge synthetic setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "onKeyListener"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onKeyListener"
        }
    .end annotation

    .line 380
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mOnKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    return-object p0
.end method

.method public bridge synthetic setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010
        }
        names = {
            "textId",
            "listener"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010
        }
        names = {
            "text",
            "listener"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1, p2}, Lcom/hozon/widget/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 2
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "textId",
            "listener"
        }
    .end annotation

    .line 280
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonText:Ljava/lang/CharSequence;

    .line 281
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p2, p1, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "text",
            "listener"
        }
    .end annotation

    .line 293
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonText:Ljava/lang/CharSequence;

    .line 294
    iput-object p2, v0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setPositiveButtonStyle(I)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "style"
        }
    .end annotation

    .line 304
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonStyle:I

    return-object p0
.end method

.method public bridge synthetic setTitle(I)Landroid/app/AlertDialog$Builder;
    .locals 0
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "titleId"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setTitle(I)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "title"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setTitle(I)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 2
    .param p1    # I
        .annotation build Landroidx/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "titleId"
        }
    .end annotation

    .line 396
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 406
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public bridge synthetic setView(I)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "layoutResId"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setView(I)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "view"
        }
    .end annotation

    .line 196
    invoke-virtual {p0, p1}, Lcom/hozon/widget/AlertDialog$Builder;->setView(Landroid/view/View;)Lcom/hozon/widget/AlertDialog$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setView(I)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutResId"
        }
    .end annotation

    .line 258
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iget-object v1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->contentView:Landroid/view/View;

    return-object p0
.end method

.method public setView(Landroid/view/View;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->contentView:Landroid/view/View;

    return-object p0
.end method

.method public setWindowDismissListener(Lcom/hozon/widget/AlertController$OnWindowDismissListener;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "defaultDismissListener"
        }
    .end annotation

    .line 268
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-object p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->mOnWindowDismissListener:Lcom/hozon/widget/AlertController$OnWindowDismissListener;

    return-object p0
.end method

.method public setWindowTitle(Ljava/lang/CharSequence;)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowTitle"
        }
    .end annotation

    .line 470
    iput-object p1, p0, Lcom/hozon/widget/AlertDialog$Builder;->windowTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setWindowTransparent(Z)Lcom/hozon/widget/AlertDialog$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowTransparent"
        }
    .end annotation

    .line 461
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog$Builder;->windowTransparent:Z

    .line 462
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog$Builder;->P:Lcom/hozon/widget/AlertController$AlertParams;

    iput-boolean p1, v0, Lcom/hozon/widget/AlertController$AlertParams;->isWindowTransparent:Z

    return-object p0
.end method
