.class public Landroidx/fragment/app/NoLeakDialogFragment;
.super Landroidx/fragment/app/Fragment;
.source "NoLeakDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;,
        Landroidx/fragment/app/NoLeakDialogFragment$DialogDismissListener;
    }
.end annotation


# static fields
.field private static final SAVED_BACK_STACK_ID:Ljava/lang/String; = "android:backStackId"

.field private static final SAVED_CANCELABLE:Ljava/lang/String; = "android:cancelable"

.field private static final SAVED_DIALOG_STATE_TAG:Ljava/lang/String; = "android:savedDialogState"

.field private static final SAVED_SHOWS_DIALOG:Ljava/lang/String; = "android:showsDialog"

.field private static final SAVED_STYLE:Ljava/lang/String; = "android:style"

.field private static final SAVED_THEME:Ljava/lang/String; = "android:theme"

.field public static final STYLE_NORMAL:I = 0x0

.field public static final STYLE_NO_FRAME:I = 0x2

.field public static final STYLE_NO_INPUT:I = 0x3

.field public static final STYLE_NO_TITLE:I = 0x1


# instance fields
.field mBackStackId:I

.field mCancelable:Z

.field mDialog:Landroid/app/Dialog;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field

.field private mDialogCancelListener:Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;

.field private mDialogDissmissLitener:Landroidx/fragment/app/NoLeakDialogFragment$DialogDismissListener;

.field private mDismissRunnable:Ljava/lang/Runnable;

.field mDismissed:Z

.field private mHandler:Landroid/os/Handler;

.field mShownByMe:Z

.field mShowsDialog:Z

.field mStyle:I

.field mTheme:I

.field mViewDestroyed:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 93
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 73
    new-instance v0, Landroidx/fragment/app/NoLeakDialogFragment$1;

    invoke-direct {v0, p0}, Landroidx/fragment/app/NoLeakDialogFragment$1;-><init>(Landroidx/fragment/app/NoLeakDialogFragment;)V

    iput-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissRunnable:Ljava/lang/Runnable;

    const/4 v0, 0x0

    .line 81
    iput v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mStyle:I

    .line 82
    iput v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mTheme:I

    const/4 v0, 0x1

    .line 83
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mCancelable:Z

    .line 84
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShowsDialog:Z

    const/4 v0, -0x1

    .line 85
    iput v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mBackStackId:I

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    const/4 v0, 0x0

    .line 186
    invoke-virtual {p0, v0, v0}, Landroidx/fragment/app/NoLeakDialogFragment;->dismissInternal(ZZ)V

    return-void
.end method

.method public dismissAllowingStateLoss()V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 196
    invoke-virtual {p0, v0, v1}, Landroidx/fragment/app/NoLeakDialogFragment;->dismissInternal(ZZ)V

    return-void
.end method

.method dismissInternal(ZZ)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "allowStateLoss",
            "fromOnDismiss"
        }
    .end annotation

    .line 200
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 203
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissed:Z

    const/4 v1, 0x0

    .line 204
    iput-boolean v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShownByMe:Z

    .line 205
    iget-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    .line 209
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 210
    iget-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    if-nez p2, :cond_2

    .line 216
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    iget-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p2, v1, :cond_1

    .line 217
    iget-object p2, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p0, p2}, Landroidx/fragment/app/NoLeakDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    goto :goto_0

    .line 219
    :cond_1
    iget-object p2, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissRunnable:Ljava/lang/Runnable;

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 223
    :cond_2
    :goto_0
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mViewDestroyed:Z

    .line 224
    iget p2, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mBackStackId:I

    if-ltz p2, :cond_3

    .line 225
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    iget p2, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mBackStackId:I

    invoke-virtual {p1, p2, v0}, Landroidx/fragment/app/FragmentManager;->popBackStack(II)V

    const/4 p1, -0x1

    .line 227
    iput p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mBackStackId:I

    goto :goto_1

    .line 229
    :cond_3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    .line 230
    invoke-virtual {p2, p0}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    if-eqz p1, :cond_4

    .line 232
    invoke-virtual {p2}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    goto :goto_1

    .line 234
    :cond_4
    invoke-virtual {p2}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    :goto_1
    return-void
.end method

.method public getDialog()Landroid/app/Dialog;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 246
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    return-object v0
.end method

.method public getShowsDialog()Z
    .locals 1

    .line 316
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShowsDialog:Z

    return v0
.end method

.method public getTheme()I
    .locals 1
    .annotation build Landroidx/annotation/StyleRes;
    .end annotation

    .line 267
    iget v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mTheme:I

    return v0
.end method

.method public isCancelable()Z
    .locals 1

    .line 288
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mCancelable:Z

    return v0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "savedInstanceState"
        }
    .end annotation

    .line 439
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 441
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShowsDialog:Z

    if-nez v0, :cond_0

    return-void

    .line 445
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 447
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_1

    .line 451
    iget-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    goto :goto_0

    .line 448
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "DialogFragment can not be attached to a container view"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 453
    :cond_2
    :goto_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 455
    iget-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOwnerActivity(Landroid/app/Activity;)V

    .line 457
    :cond_3
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    iget-boolean v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mCancelable:Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 461
    new-instance v0, Landroidx/fragment/app/NoLeakDialogFragment$DialogDismissListener;

    invoke-direct {v0, p0}, Landroidx/fragment/app/NoLeakDialogFragment$DialogDismissListener;-><init>(Landroidx/fragment/app/NoLeakDialogFragment;)V

    iput-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialogDissmissLitener:Landroidx/fragment/app/NoLeakDialogFragment$DialogDismissListener;

    .line 462
    iget-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 463
    new-instance v0, Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;

    invoke-direct {v0, p0}, Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;-><init>(Landroidx/fragment/app/NoLeakDialogFragment;)V

    iput-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialogCancelListener:Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;

    .line 464
    iget-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    if-eqz p1, :cond_4

    const-string v0, "android:savedDialogState"

    .line 467
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 469
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->onRestoreInstanceState(Landroid/os/Bundle;)V

    :cond_4
    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 321
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 322
    iget-boolean p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShownByMe:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 325
    iput-boolean p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissed:Z

    :cond_0
    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0
    .param p1    # Landroid/content/DialogInterface;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dialog"
        }
    .end annotation

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "savedInstanceState"
        }
    .end annotation

    .line 342
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 344
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mHandler:Landroid/os/Handler;

    .line 346
    iget v0, p0, Landroidx/fragment/app/Fragment;->mContainerId:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShowsDialog:Z

    if-eqz p1, :cond_1

    const-string v0, "android:style"

    .line 349
    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mStyle:I

    const-string v0, "android:theme"

    .line 350
    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mTheme:I

    const-string v0, "android:cancelable"

    .line 351
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mCancelable:Z

    .line 352
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShowsDialog:Z

    const-string v1, "android:showsDialog"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShowsDialog:Z

    const/4 v0, -0x1

    const-string v1, "android:backStackId"

    .line 353
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mBackStackId:I

    :cond_1
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "savedInstanceState"
        }
    .end annotation

    .line 416
    new-instance p1, Landroid/app/Dialog;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/NoLeakDialogFragment;->getTheme()I

    move-result v1

    invoke-direct {p1, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 2

    .line 523
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 524
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    .line 528
    iput-boolean v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mViewDestroyed:Z

    const/4 v1, 0x0

    .line 532
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 533
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialogDissmissLitener:Landroidx/fragment/app/NoLeakDialogFragment$DialogDismissListener;

    if-eqz v0, :cond_0

    .line 534
    invoke-virtual {v0}, Landroidx/fragment/app/NoLeakDialogFragment$DialogDismissListener;->clear()V

    .line 535
    iput-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialogDissmissLitener:Landroidx/fragment/app/NoLeakDialogFragment$DialogDismissListener;

    .line 537
    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialogCancelListener:Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;

    if-eqz v0, :cond_1

    .line 538
    invoke-virtual {v0}, Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;->clear()V

    .line 539
    iput-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialogCancelListener:Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;

    .line 541
    :cond_1
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 542
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissed:Z

    if-nez v0, :cond_2

    .line 545
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Landroidx/fragment/app/NoLeakDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    .line 547
    :cond_2
    iput-object v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    :cond_3
    return-void
.end method

.method public onDetach()V
    .locals 1

    .line 331
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    .line 332
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShownByMe:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 336
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissed:Z

    :cond_0
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0
    .param p1    # Landroid/content/DialogInterface;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dialog"
        }
    .end annotation

    .line 425
    iget-boolean p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mViewDestroyed:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 430
    invoke-virtual {p0, p1, p1}, Landroidx/fragment/app/NoLeakDialogFragment;->dismissInternal(ZZ)V

    :cond_0
    return-void
.end method

.method public onGetLayoutInflater(Landroid/os/Bundle;)Landroid/view/LayoutInflater;
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "savedInstanceState"
        }
    .end annotation

    .line 360
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShowsDialog:Z

    if-nez v0, :cond_0

    .line 361
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onGetLayoutInflater(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object p1

    return-object p1

    .line 364
    :cond_0
    invoke-virtual {p0, p1}, Landroidx/fragment/app/NoLeakDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    const-string v0, "layout_inflater"

    if-eqz p1, :cond_1

    .line 367
    iget v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mStyle:I

    invoke-virtual {p0, p1, v1}, Landroidx/fragment/app/NoLeakDialogFragment;->setupDialog(Landroid/app/Dialog;I)V

    .line 369
    iget-object p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    return-object p1

    .line 372
    :cond_1
    iget-object p1, p0, Landroidx/fragment/app/Fragment;->mHost:Landroidx/fragment/app/FragmentHostCallback;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentHostCallback;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    return-object p1
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "outState"
        }
    .end annotation

    .line 486
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 487
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 488
    invoke-virtual {v0}, Landroid/app/Dialog;->onSaveInstanceState()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "android:savedDialogState"

    .line 490
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 493
    :cond_0
    iget v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mStyle:I

    if-eqz v0, :cond_1

    const-string v1, "android:style"

    .line 494
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 496
    :cond_1
    iget v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mTheme:I

    if-eqz v0, :cond_2

    const-string v1, "android:theme"

    .line 497
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 499
    :cond_2
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mCancelable:Z

    if-nez v0, :cond_3

    const-string v1, "android:cancelable"

    .line 500
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 502
    :cond_3
    iget-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShowsDialog:Z

    if-nez v0, :cond_4

    const-string v1, "android:showsDialog"

    .line 503
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 505
    :cond_4
    iget v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mBackStackId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5

    const-string v1, "android:backStackId"

    .line 506
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :cond_5
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 476
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    .line 478
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 479
    iput-boolean v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mViewDestroyed:Z

    .line 480
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 512
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    .line 513
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 514
    invoke-virtual {v0}, Landroid/app/Dialog;->hide()V

    :cond_0
    return-void
.end method

.method public final requireDialog()Landroid/app/Dialog;
    .locals 3
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 258
    invoke-virtual {p0}, Landroidx/fragment/app/NoLeakDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 260
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DialogFragment "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " does not have a Dialog."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setCancelable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cancelable"
        }
    .end annotation

    .line 280
    iput-boolean p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mCancelable:Z

    .line 281
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setCancelable(Z)V

    :cond_0
    return-void
.end method

.method public setShowsDialog(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "showsDialog"
        }
    .end annotation

    .line 309
    iput-boolean p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShowsDialog:Z

    return-void
.end method

.method public setStyle(II)V
    .locals 1
    .param p2    # I
        .annotation build Landroidx/annotation/StyleRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "style",
            "theme"
        }
    .end annotation

    .line 111
    iput p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mStyle:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    :cond_0
    const p1, 0x1030059

    .line 113
    iput p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mTheme:I

    :cond_1
    if-eqz p2, :cond_2

    .line 116
    iput p2, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mTheme:I

    :cond_2
    return-void
.end method

.method public setupDialog(Landroid/app/Dialog;I)V
    .locals 2
    .param p1    # Landroid/app/Dialog;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RestrictTo;
        value = {
            .enum Landroidx/annotation/RestrictTo$Scope;->LIBRARY_GROUP_PREFIX:Landroidx/annotation/RestrictTo$Scope;
        }
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dialog",
            "style"
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v1, 0x2

    if-eq p2, v1, :cond_1

    const/4 v1, 0x3

    if-eq p2, v1, :cond_0

    goto :goto_0

    .line 383
    :cond_0
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v1, 0x18

    invoke-virtual {p2, v1}, Landroid/view/Window;->addFlags(I)V

    .line 389
    :cond_1
    invoke-virtual {p1, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    :goto_0
    return-void
.end method

.method public show(Landroidx/fragment/app/FragmentTransaction;Ljava/lang/String;)I
    .locals 2
    .param p1    # Landroidx/fragment/app/FragmentTransaction;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "transaction",
            "tag"
        }
    .end annotation

    const/4 v0, 0x0

    .line 151
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissed:Z

    const/4 v1, 0x1

    .line 152
    iput-boolean v1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShownByMe:Z

    .line 153
    invoke-virtual {p1, p0, p2}, Landroidx/fragment/app/FragmentTransaction;->add(Landroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 154
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mViewDestroyed:Z

    .line 155
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    move-result p1

    iput p1, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mBackStackId:I

    return p1
.end method

.method public show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    .locals 1
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "manager",
            "tag"
        }
    .end annotation

    const/4 v0, 0x0

    .line 133
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissed:Z

    const/4 v0, 0x1

    .line 134
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShownByMe:Z

    .line 135
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 136
    invoke-virtual {p1, p0, p2}, Landroidx/fragment/app/FragmentTransaction;->add(Landroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 137
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method public showNow(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    .locals 1
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "manager",
            "tag"
        }
    .end annotation

    const/4 v0, 0x0

    .line 172
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mDismissed:Z

    const/4 v0, 0x1

    .line 173
    iput-boolean v0, p0, Landroidx/fragment/app/NoLeakDialogFragment;->mShownByMe:Z

    .line 174
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 175
    invoke-virtual {p1, p0, p2}, Landroidx/fragment/app/FragmentTransaction;->add(Landroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 176
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commitNow()V

    return-void
.end method
