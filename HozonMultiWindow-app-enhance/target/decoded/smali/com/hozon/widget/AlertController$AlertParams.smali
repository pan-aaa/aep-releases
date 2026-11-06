.class Lcom/hozon/widget/AlertController$AlertParams;
.super Ljava/lang/Object;
.source "AlertController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/AlertController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AlertParams"
.end annotation


# instance fields
.field checkBoxText:Ljava/lang/CharSequence;

.field contentView:Landroid/view/View;

.field defaultDismiss:Z

.field inflateView:Landroid/view/View;

.field isFullScreenCenter:Z

.field isWindowTransparent:Z

.field linkText:Ljava/lang/CharSequence;

.field mBackgroundRes:I

.field mCancelable:Z

.field final mContext:Landroid/content/Context;

.field final mInflater:Landroid/view/LayoutInflater;

.field mMessage:Ljava/lang/CharSequence;

.field mMessageGravity:I

.field mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field mNegativeButtonText:Ljava/lang/CharSequence;

.field mNeutralButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field mNeutralButtonText:Ljava/lang/CharSequence;

.field mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

.field mOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

.field mOnKeyListener:Landroid/content/DialogInterface$OnKeyListener;

.field mOnOutLinkClickListener:Landroid/view/View$OnClickListener;

.field mOnWindowDismissListener:Lcom/hozon/widget/AlertController$OnWindowDismissListener;

.field mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field mPositiveButtonStyle:I

.field mPositiveButtonText:Ljava/lang/CharSequence;

.field mTitle:Ljava/lang/CharSequence;

.field messageContentView:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 461
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 442
    iput-boolean v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mCancelable:Z

    .line 446
    iput-boolean v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->defaultDismiss:Z

    const/4 v0, 0x0

    .line 447
    iput-boolean v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->isFullScreenCenter:Z

    .line 448
    iput-boolean v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->isWindowTransparent:Z

    .line 449
    iput v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mBackgroundRes:I

    const/16 v1, 0x11

    .line 450
    iput v1, p0, Lcom/hozon/widget/AlertController$AlertParams;->mMessageGravity:I

    .line 458
    iput v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonStyle:I

    .line 462
    iput-object p1, p0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    const-string v0, "layout_inflater"

    .line 463
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/hozon/widget/AlertController$AlertParams;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method apply(Lcom/hozon/widget/AlertController;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dialog"
        }
    .end annotation

    .line 467
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonText:Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$202(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 468
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mNegativeButtonText:Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$302(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 469
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mNeutralButtonText:Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$402(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 470
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$502(Lcom/hozon/widget/AlertController;Landroid/content/DialogInterface$OnClickListener;)Landroid/content/DialogInterface$OnClickListener;

    .line 471
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$602(Lcom/hozon/widget/AlertController;Landroid/content/DialogInterface$OnClickListener;)Landroid/content/DialogInterface$OnClickListener;

    .line 472
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mNeutralButtonListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$702(Lcom/hozon/widget/AlertController;Landroid/content/DialogInterface$OnClickListener;)Landroid/content/DialogInterface$OnClickListener;

    .line 473
    iget v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonStyle:I

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$802(Lcom/hozon/widget/AlertController;I)I

    .line 474
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    .line 475
    iget-object v2, p0, Lcom/hozon/widget/AlertController$AlertParams;->mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v1, v0, v2}, Lcom/hozon/widget/AlertController;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 477
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mNegativeButtonText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    const/4 v1, -0x2

    .line 478
    iget-object v2, p0, Lcom/hozon/widget/AlertController$AlertParams;->mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v1, v0, v2}, Lcom/hozon/widget/AlertController;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 480
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mNeutralButtonText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    const/4 v1, -0x3

    .line 481
    iget-object v2, p0, Lcom/hozon/widget/AlertController$AlertParams;->mNeutralButtonListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v1, v0, v2}, Lcom/hozon/widget/AlertController;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 483
    :cond_2
    iget-boolean v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->isFullScreenCenter:Z

    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setFullScreenCenter(Z)V

    .line 484
    iget-boolean v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->isWindowTransparent:Z

    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setWindowTransparent(Z)V

    .line 485
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mContext:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$900(Lcom/hozon/widget/AlertController;Landroid/content/Context;)V

    .line 486
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mTitle:Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    .line 487
    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setTitle(Ljava/lang/CharSequence;)V

    .line 489
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mMessage:Ljava/lang/CharSequence;

    if-eqz v0, :cond_4

    .line 490
    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setMessage(Ljava/lang/CharSequence;)V

    .line 492
    :cond_4
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->checkBoxText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_5

    .line 493
    iget-object v1, p0, Lcom/hozon/widget/AlertController$AlertParams;->mOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-static {p1, v0, v1}, Lcom/hozon/widget/AlertController;->access$1000(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 495
    :cond_5
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->linkText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_6

    .line 496
    iget-object v1, p0, Lcom/hozon/widget/AlertController$AlertParams;->mOnOutLinkClickListener:Landroid/view/View$OnClickListener;

    invoke-static {p1, v0, v1}, Lcom/hozon/widget/AlertController;->access$1100(Lcom/hozon/widget/AlertController;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    .line 498
    :cond_6
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->messageContentView:Landroid/view/View;

    if-eqz v0, :cond_7

    .line 499
    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setContentView(Landroid/view/View;)V

    .line 501
    :cond_7
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->inflateView:Landroid/view/View;

    if-eqz v0, :cond_8

    .line 502
    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->addView(Landroid/view/View;)V

    .line 504
    :cond_8
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->contentView:Landroid/view/View;

    if-eqz v0, :cond_9

    .line 505
    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setDialogView(Landroid/view/View;)V

    .line 507
    :cond_9
    iget v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mBackgroundRes:I

    if-eqz v0, :cond_a

    .line 508
    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$1200(Lcom/hozon/widget/AlertController;I)V

    .line 510
    :cond_a
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mOnWindowDismissListener:Lcom/hozon/widget/AlertController$OnWindowDismissListener;

    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setOnWindowDismissListener(Lcom/hozon/widget/AlertController$OnWindowDismissListener;)V

    .line 511
    invoke-static {p1}, Lcom/hozon/widget/AlertController;->access$1300(Lcom/hozon/widget/AlertController;)V

    .line 512
    iget v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mMessageGravity:I

    const/16 v1, 0x11

    if-eq v0, v1, :cond_b

    .line 513
    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setMessageGravity(I)V

    .line 515
    :cond_b
    iget-boolean v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mCancelable:Z

    invoke-static {p1, v0}, Lcom/hozon/widget/AlertController;->access$1400(Lcom/hozon/widget/AlertController;Z)V

    .line 516
    iget-boolean v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->defaultDismiss:Z

    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setDefaultDismiss(Z)V

    .line 517
    iget-object v0, p0, Lcom/hozon/widget/AlertController$AlertParams;->mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    invoke-virtual {p1, v0}, Lcom/hozon/widget/AlertController;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    return-void
.end method
