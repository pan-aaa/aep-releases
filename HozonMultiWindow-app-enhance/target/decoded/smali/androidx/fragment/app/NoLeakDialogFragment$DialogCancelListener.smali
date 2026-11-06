.class public Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;
.super Ljava/lang/Object;
.source "NoLeakDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/fragment/app/NoLeakDialogFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DialogCancelListener"
.end annotation


# instance fields
.field private leakDialogFragmentWeakReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/fragment/app/NoLeakDialogFragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/fragment/app/NoLeakDialogFragment;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "leakDialogFragment"
        }
    .end annotation

    .line 577
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 578
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;->leakDialogFragmentWeakReference:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 582
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;->leakDialogFragmentWeakReference:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 583
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    :cond_0
    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dialog"
        }
    .end annotation

    .line 589
    iget-object v0, p0, Landroidx/fragment/app/NoLeakDialogFragment$DialogCancelListener;->leakDialogFragmentWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/NoLeakDialogFragment;

    if-eqz v0, :cond_0

    .line 591
    invoke-virtual {v0, p1}, Landroidx/fragment/app/NoLeakDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    :cond_0
    return-void
.end method
