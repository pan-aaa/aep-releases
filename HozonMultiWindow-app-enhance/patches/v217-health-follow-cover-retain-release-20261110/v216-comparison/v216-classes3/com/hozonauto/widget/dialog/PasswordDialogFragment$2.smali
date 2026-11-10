.class Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;
.super Ljava/lang/Object;
.source "PasswordDialogFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->handlePasswordView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 200
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTextWatcher:Landroid/text/TextWatcher;

    if-eqz v0, :cond_9

    .line 218
    invoke-interface {v0, p1}, Landroid/text/TextWatcher;->afterTextChanged(Landroid/text/Editable;)V

    .line 220
    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_87

    .line 221
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$200(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 223
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "afterTextChanged,mEtPassword.getText().toString()="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",mCheckBoxMask.isChecked()="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$000(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "zzy"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$000(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_91

    .line 225
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u2022"

    .line 226
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_91

    const/16 v0, 0x2022

    const/16 v1, 0x2a

    .line 227
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 228
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_91

    .line 232
    :cond_87
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$200(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_91
    :goto_91
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6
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

    .line 203
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTextWatcher:Landroid/text/TextWatcher;

    if-eqz v0, :cond_9

    .line 204
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/TextWatcher;->beforeTextChanged(Ljava/lang/CharSequence;III)V

    :cond_9
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6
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

    .line 210
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    iget-object v0, v0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTextWatcher:Landroid/text/TextWatcher;

    if-eqz v0, :cond_9

    .line 211
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/TextWatcher;->onTextChanged(Ljava/lang/CharSequence;III)V

    :cond_9
    return-void
.end method
