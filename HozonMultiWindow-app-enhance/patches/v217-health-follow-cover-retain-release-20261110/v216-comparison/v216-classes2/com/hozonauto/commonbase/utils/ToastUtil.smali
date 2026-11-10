.class public Lcom/hozonauto/commonbase/utils/ToastUtil;
.super Ljava/lang/Object;
.source "ToastUtil.java"


# static fields
.field public static toastInstance:Landroid/widget/Toast;


# direct methods
.method public static showToast(Landroid/content/Context;I)V
    .registers 3

    .line 17
    sget-object v0, Lcom/hozonauto/commonbase/utils/ToastUtil;->toastInstance:Landroid/widget/Toast;

    if-eqz v0, :cond_7

    .line 18
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 20
    :cond_7
    sget-object v0, Lcom/hozonauto/commonbase/utils/ToastUtil;->toastInstance:Landroid/widget/Toast;

    if-nez v0, :cond_12

    const/4 v0, 0x0

    .line 21
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/commonbase/utils/ToastUtil;->toastInstance:Landroid/widget/Toast;

    .line 23
    :cond_12
    sget-object p0, Lcom/hozonauto/commonbase/utils/ToastUtil;->toastInstance:Landroid/widget/Toast;

    invoke-virtual {p0, p1}, Landroid/widget/Toast;->setText(I)V

    .line 24
    sget-object p0, Lcom/hozonauto/commonbase/utils/ToastUtil;->toastInstance:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
