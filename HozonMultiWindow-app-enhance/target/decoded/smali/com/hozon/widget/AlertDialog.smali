.class public Lcom/hozon/widget/AlertDialog;
.super Landroid/app/AlertDialog;
.source "AlertDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/AlertDialog$Builder;
    }
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private dismissAble:Z

.field private height:I

.field private isFullScreenCenter:Z

.field private isSystemUIOverlay:Z

.field private mAlert:Lcom/hozon/widget/AlertController;

.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field mCancelable:Z

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mHandler:Landroid/os/Handler;

.field private final mMeterSwitchObserver:Landroid/database/ContentObserver;

.field private mMeterSwitchState:I

.field private mOnTouchListener:Landroid/view/View$OnTouchListener;

.field private mWillNotClose:Z

.field private mWindowTitle:Ljava/lang/CharSequence;

.field private mWindowTransparent:Z

.field private outSideTouchable:Z

.field private final updateRunnable:Ljava/lang/Runnable;

.field private width:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ResourceType"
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

    .line 76
    sget v0, Lcom/hozon/R$style;->HozonThemeDialog:I

    invoke-direct {p0, p1, v0}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;I)V

    const-string v0, "AlertDialog--"

    .line 40
    iput-object v0, p0, Lcom/hozon/widget/AlertDialog;->TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 49
    iput-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->outSideTouchable:Z

    .line 51
    iput-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->mCancelable:Z

    const/4 v1, 0x0

    .line 52
    iput-boolean v1, p0, Lcom/hozon/widget/AlertDialog;->isFullScreenCenter:Z

    .line 56
    iput-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->dismissAble:Z

    .line 61
    iput-boolean v1, p0, Lcom/hozon/widget/AlertDialog;->isSystemUIOverlay:Z

    .line 63
    iput-boolean v1, p0, Lcom/hozon/widget/AlertDialog;->mWillNotClose:Z

    .line 64
    iput-boolean v1, p0, Lcom/hozon/widget/AlertDialog;->mWindowTransparent:Z

    .line 89
    new-instance v0, Lcom/hozon/widget/AlertDialog$1;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Lcom/hozon/widget/AlertDialog$1;-><init>(Lcom/hozon/widget/AlertDialog;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/hozon/widget/AlertDialog;->mMeterSwitchObserver:Landroid/database/ContentObserver;

    .line 104
    new-instance v0, Lcom/hozon/widget/AlertDialog$2;

    invoke-direct {v0, p0}, Lcom/hozon/widget/AlertDialog$2;-><init>(Lcom/hozon/widget/AlertDialog;)V

    iput-object v0, p0, Lcom/hozon/widget/AlertDialog;->updateRunnable:Ljava/lang/Runnable;

    .line 785
    new-instance v0, Lcom/hozon/widget/AlertDialog$3;

    invoke-direct {v0, p0}, Lcom/hozon/widget/AlertDialog$3;-><init>(Lcom/hozon/widget/AlertDialog;)V

    iput-object v0, p0, Lcom/hozon/widget/AlertDialog;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 77
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 78
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x40000

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 79
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v0, p0, v1}, Lcom/hozon/widget/AlertController;->create(Landroid/content/Context;Lcom/hozon/widget/AlertDialog;Landroid/view/Window;)Lcom/hozon/widget/AlertController;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    .line 80
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/AlertDialog;->mContentResolver:Landroid/content/ContentResolver;

    .line 81
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/hozon/widget/AlertDialog;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/AlertDialog;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/hozon/widget/AlertDialog;->mMeterSwitchState:I

    return p0
.end method

.method static synthetic access$002(Lcom/hozon/widget/AlertDialog;I)I
    .locals 0

    .line 38
    iput p1, p0, Lcom/hozon/widget/AlertDialog;->mMeterSwitchState:I

    return p1
.end method

.method static synthetic access$100(Lcom/hozon/widget/AlertDialog;)Landroid/content/ContentResolver;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/hozon/widget/AlertDialog;->mContentResolver:Landroid/content/ContentResolver;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/AlertDialog;)Ljava/lang/Runnable;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/hozon/widget/AlertDialog;->updateRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozon/widget/AlertDialog;)Landroid/os/Handler;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/hozon/widget/AlertDialog;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozon/widget/AlertDialog;)Lcom/hozon/widget/AlertController;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    return-object p0
.end method

.method private observeMeterSwitchState()V
    .locals 4

    .line 85
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "hz_switch_meter"

    .line 86
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/hozon/widget/AlertDialog;->mMeterSwitchObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x1

    .line 85
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private privateDismiss(Landroid/app/Activity;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    .line 544
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_0

    .line 545
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0

    :cond_0
    const-string p1, "AlertDialog--"

    const-string v0, "Error status for dismiss dialog and we got it!"

    .line 547
    invoke-static {p1, v0}, Lcom/hozon/utils/FLog;->v(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method canTextInput(Landroid/view/View;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 764
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->onCheckIsTextEditor()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    .line 768
    :cond_1
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-nez v1, :cond_2

    return v0

    .line 772
    :cond_2
    check-cast p1, Landroid/view/ViewGroup;

    .line 773
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    :cond_3
    if-lez v1, :cond_4

    add-int/lit8 v1, v1, -0x1

    .line 776
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 777
    invoke-virtual {p0, v3}, Lcom/hozon/widget/AlertDialog;->canTextInput(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_4
    return v0
.end method

.method public dismiss()V
    .locals 2

    .line 516
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dismiss--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AlertDialog--"

    invoke-static {v1, v0}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 517
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 518
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozon/widget/AlertDialog;->updateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 519
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozon/widget/AlertDialog;->updateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 522
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/hozon/widget/AlertDialog;->mMeterSwitchObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 523
    invoke-virtual {p0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 524
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 528
    :cond_1
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_2

    .line 529
    check-cast v0, Landroid/app/Activity;

    invoke-direct {p0, v0}, Lcom/hozon/widget/AlertDialog;->privateDismiss(Landroid/app/Activity;)V

    goto :goto_0

    .line 530
    :cond_2
    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_4

    .line 531
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    .line 532
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_3

    .line 533
    check-cast v0, Landroid/app/Activity;

    invoke-direct {p0, v0}, Lcom/hozon/widget/AlertDialog;->privateDismiss(Landroid/app/Activity;)V

    goto :goto_0

    .line 535
    :cond_3
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0

    .line 538
    :cond_4
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_5
    :goto_0
    return-void
.end method

.method public getButton(I)Landroid/widget/Button;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "whichButton"
        }
    .end annotation

    .line 813
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x2

    if-ne v0, p1, :cond_1

    .line 817
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {p1}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/hozon/R$id;->button_negative:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    return-object p1

    :cond_1
    const/4 v0, -0x3

    if-ne v0, p1, :cond_2

    .line 819
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {p1}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/hozon/R$id;->button_neutral:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    return-object p1

    .line 821
    :cond_2
    iget-object p1, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {p1}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/hozon/R$id;->button_positive:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    return-object p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getCheckBox()Landroid/widget/CheckBox;
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->getCheckBox()Landroid/widget/CheckBox;

    move-result-object v0

    return-object v0
.end method

.method public getContentView()Landroid/view/View;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->getContentView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getMessageView()Landroid/widget/TextView;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->getMessageView()Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method public getRootView()Landroid/view/View;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getTitleView()Landroid/widget/TextView;
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->getTitleView()Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method public onConfigurationChanged()V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->onConfigurationChanged()V

    return-void
.end method

.method protected onStart()V
    .locals 4

    .line 803
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v1, 0x7d0

    if-lt v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->dismissAble:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->mWillNotClose:Z

    if-nez v0, :cond_1

    .line 804
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozon/widget/AlertDialog;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 806
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "--onStart--package=="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AlertDialog--"

    invoke-static {v1, v0}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    invoke-direct {p0}, Lcom/hozon/widget/AlertDialog;->observeMeterSwitchState()V

    .line 808
    invoke-super {p0}, Landroid/app/AlertDialog;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 834
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v1, 0x7d0

    if-lt v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->dismissAble:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->mWillNotClose:Z

    if-nez v0, :cond_1

    .line 836
    :try_start_0
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozon/widget/AlertDialog;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 838
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 841
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "--onStop--package=="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AlertDialog--"

    invoke-static {v1, v0}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 842
    invoke-super {p0}, Landroid/app/AlertDialog;->onStop()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 553
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onTouchEvent == "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AlertDialog--"

    invoke-static {v1, v0}, Lcom/hozon/utils/FLog;->v(Ljava/lang/String;Ljava/lang/String;)V

    .line 554
    iget-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->outSideTouchable:Z

    if-eqz v0, :cond_1

    .line 555
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 556
    invoke-interface {v0, v1, p1}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 560
    :cond_1
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setBottomText(ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "position",
            "text"
        }
    .end annotation

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 609
    :cond_0
    sget p1, Lcom/hozon/R$id;->button_neutral:I

    goto :goto_0

    .line 606
    :cond_1
    sget p1, Lcom/hozon/R$id;->button_negative:I

    goto :goto_0

    .line 603
    :cond_2
    sget p1, Lcom/hozon/R$id;->button_positive:I

    :goto_0
    if-eqz p1, :cond_3

    .line 616
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_3

    .line 618
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method

.method public setCancelable(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flag"
        }
    .end annotation

    .line 149
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 150
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog;->mCancelable:Z

    return-void
.end method

.method public setCanceledOnTouchOutside(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cancel"
        }
    .end annotation

    .line 155
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 156
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog;->mCancelable:Z

    return-void
.end method

.method public setDefaultDismiss(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "defaultDismiss"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/AlertController;->setDefaultDismiss(Z)V

    return-void
.end method

.method public setDialogView(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutId"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/hozon/widget/AlertController;->setDialogView(Landroid/view/View;)V

    return-void
.end method

.method public setDialogView(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/AlertController;->setDialogView(Landroid/view/View;)V

    return-void
.end method

.method public setDismissAble(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dismissAble"
        }
    .end annotation

    .line 627
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog;->dismissAble:Z

    return-void
.end method

.method setFullScreenCenter(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fullScreenCenter"
        }
    .end annotation

    .line 126
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog;->isFullScreenCenter:Z

    return-void
.end method

.method public setHeight(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 592
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->shadow_surface_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    iput p1, p0, Lcom/hozon/widget/AlertDialog;->height:I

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

    .line 139
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/AlertController;->setMessage(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onTouchListner"
        }
    .end annotation

    .line 565
    iput-object p1, p0, Lcom/hozon/widget/AlertDialog;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public setSize(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    .line 576
    iput p1, p0, Lcom/hozon/widget/AlertDialog;->width:I

    .line 577
    iput p2, p0, Lcom/hozon/widget/AlertDialog;->height:I

    const/4 p1, 0x1

    .line 578
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog;->outSideTouchable:Z

    return-void
.end method

.method public setSystemUIOverlay(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isSystemUIOverlay"
        }
    .end annotation

    .line 634
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog;->isSystemUIOverlay:Z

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

    .line 144
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/AlertController;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setWidth(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 585
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->shadow_surface_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    iput p1, p0, Lcom/hozon/widget/AlertDialog;->width:I

    return-void
.end method

.method public setWillNotClose(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "willNotClose"
        }
    .end annotation

    .line 829
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog;->mWillNotClose:Z

    return-void
.end method

.method public setWindowTitle(Ljava/lang/CharSequence;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "windowTitle"
        }
    .end annotation

    .line 134
    iput-object p1, p0, Lcom/hozon/widget/AlertDialog;->mWindowTitle:Ljava/lang/CharSequence;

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

    .line 130
    iput-boolean p1, p0, Lcom/hozon/widget/AlertDialog;->mWindowTransparent:Z

    return-void
.end method

.method public show()V
    .locals 9

    .line 639
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    .line 640
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mContentResolver:Landroid/content/ContentResolver;

    const/4 v1, 0x0

    const-string v2, "hz_switch_meter"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/AlertDialog;->mMeterSwitchState:I

    .line 641
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "show(): mMeterSwitchState = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozon/widget/AlertDialog;->mMeterSwitchState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "AlertDialog--"

    invoke-static {v2, v0}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 642
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 643
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 644
    iget-object v3, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v3}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v3

    sget v4, Lcom/hozon/R$id;->fl_dialog:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 645
    invoke-virtual {v3, v0, v2}, Landroid/view/View;->measure(II)V

    .line 646
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 647
    iget v2, p0, Lcom/hozon/widget/AlertDialog;->width:I

    if-nez v2, :cond_0

    .line 648
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/hozon/R$dimen;->dialog_default_width:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    goto :goto_0

    .line 650
    :cond_0
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 652
    :goto_0
    iget v2, p0, Lcom/hozon/widget/AlertDialog;->height:I

    if-eqz v2, :cond_1

    .line 653
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 656
    :cond_1
    iget-object v2, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v2}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v2

    sget v4, Lcom/hozon/R$id;->tv_message:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/16 v4, 0x11

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    .line 658
    invoke-virtual {v2}, Landroid/widget/TextView;->getLineCount()I

    move-result v6

    if-ne v6, v5, :cond_2

    .line 660
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 664
    :cond_2
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    .line 665
    iget v6, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v7, 0x2

    if-eq v6, v7, :cond_3

    iget-boolean v6, p0, Lcom/hozon/widget/AlertDialog;->isFullScreenCenter:Z

    if-nez v6, :cond_3

    .line 666
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget v8, Lcom/hozon/R$dimen;->dp_38:I

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v6

    neg-int v6, v6

    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_1

    .line 668
    :cond_3
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 670
    :goto_1
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v6

    const/4 v8, 0x4

    and-int/2addr v6, v8

    if-ne v6, v8, :cond_4

    move v6, v5

    goto :goto_2

    :cond_4
    move v6, v1

    .line 672
    :goto_2
    invoke-virtual {v3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 674
    iget-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->isFullScreenCenter:Z

    if-eqz v0, :cond_5

    .line 675
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 676
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 677
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_3

    .line 679
    :cond_5
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 680
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/hozon/utils/ScreenUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v3

    sub-int/2addr v0, v3

    .line 683
    :goto_3
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_6

    iget-boolean v3, p0, Lcom/hozon/widget/AlertDialog;->isFullScreenCenter:Z

    if-nez v3, :cond_6

    const/16 v0, 0x5a0

    .line 687
    :cond_6
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_7

    iget-boolean v3, p0, Lcom/hozon/widget/AlertDialog;->isFullScreenCenter:Z

    if-nez v3, :cond_7

    const/16 v0, 0x384

    :cond_7
    if-nez v6, :cond_d

    .line 691
    iget-boolean v3, p0, Lcom/hozon/widget/AlertDialog;->isFullScreenCenter:Z

    if-nez v3, :cond_d

    .line 692
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 693
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    .line 694
    iget v2, v2, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$dimen;->dp_12:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    mul-int/2addr v5, v7

    sub-int/2addr v2, v5

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 695
    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 696
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v5, Lcom/hozon/R$dimen;->dp_8:I

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->verticalMargin:F

    .line 697
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    goto/16 :goto_7

    .line 698
    :cond_8
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 699
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 700
    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v6, 0x4c2

    if-eq v3, v5, :cond_b

    if-ne v3, v7, :cond_9

    goto :goto_5

    .line 709
    :cond_9
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 710
    iget v3, p0, Lcom/hozon/widget/AlertDialog;->mMeterSwitchState:I

    if-nez v3, :cond_a

    const/4 v3, 0x0

    .line 711
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    goto :goto_4

    .line 713
    :cond_a
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/hozon/R$dimen;->dp_4:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    int-to-float v3, v3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    .line 715
    :goto_4
    iget-object v3, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v3}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 716
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v7, Lcom/hozon/R$dimen;->dp_4:I

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 717
    iput v6, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    goto :goto_6

    .line 701
    :cond_b
    :goto_5
    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 702
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 703
    iget v3, p0, Lcom/hozon/widget/AlertDialog;->mMeterSwitchState:I

    if-nez v3, :cond_c

    .line 704
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/hozon/R$dimen;->dp_4:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    goto :goto_6

    .line 706
    :cond_c
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/hozon/R$dimen;->dp_2:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    int-to-float v3, v3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    .line 719
    :goto_6
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/hozon/R$dimen;->dp_1:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->verticalMargin:F

    .line 720
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 724
    :cond_d
    :goto_7
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/hozon/utils/ScreenUtils;->isPlatformProduct(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 725
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    sget v3, Lcom/hozon/R$drawable;->bg_dialog_window_transparent:I

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 726
    iget-object v2, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v2}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 727
    iget-boolean v2, p0, Lcom/hozon/widget/AlertDialog;->isFullScreenCenter:Z

    if-eqz v2, :cond_e

    .line 728
    iget-object v2, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v2}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v2

    sget v3, Lcom/hozon/R$drawable;->bg_dialog_window:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_8

    .line 730
    :cond_e
    iget-object v2, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v2}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v2

    sget v3, Lcom/hozon/R$drawable;->bg_dialog_window_corner:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 734
    :cond_f
    :goto_8
    iget-object v2, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v2}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/FrameLayout;

    if-eqz v2, :cond_10

    .line 735
    iget-object v2, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v2}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 736
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 737
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 738
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 739
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_10

    .line 740
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 741
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 742
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 746
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 749
    :cond_10
    iget-boolean v0, p0, Lcom/hozon/widget/AlertDialog;->mWindowTransparent:Z

    if-eqz v0, :cond_11

    .line 750
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mAlert:Lcom/hozon/widget/AlertController;

    invoke-virtual {v0}, Lcom/hozon/widget/AlertController;->getRootView()Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->bg_dialog_window_transparent:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 751
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->bg_dialog_window_transparent:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 753
    :cond_11
    iget-object v0, p0, Lcom/hozon/widget/AlertDialog;->mWindowTitle:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 754
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 755
    iget-object v1, p0, Lcom/hozon/widget/AlertDialog;->mWindowTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 756
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_12
    return-void
.end method
