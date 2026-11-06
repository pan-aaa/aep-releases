.class Lcom/hozonauto/widget/dialog/VerificationDialogFragment$2;
.super Ljava/lang/Object;
.source "VerificationDialogFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->initVerifyCodeView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 192
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTextWatcher:Landroid/text/TextWatcher;

    if-eqz v0, :cond_0

    .line 215
    invoke-interface {v0, p1}, Landroid/text/TextWatcher;->afterTextChanged(Landroid/text/Editable;)V

    .line 217
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 218
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 220
    :cond_1
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "count",
            "after"
        }
    .end annotation

    .line 195
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTextWatcher:Landroid/text/TextWatcher;

    if-eqz v0, :cond_0

    .line 196
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/TextWatcher;->beforeTextChanged(Ljava/lang/CharSequence;III)V

    :cond_0
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "s",
            "start",
            "before",
            "count"
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTextWatcher:Landroid/text/TextWatcher;

    if-eqz v0, :cond_0

    .line 205
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/TextWatcher;->onTextChanged(Ljava/lang/CharSequence;III)V

    :cond_0
    return-void
.end method
