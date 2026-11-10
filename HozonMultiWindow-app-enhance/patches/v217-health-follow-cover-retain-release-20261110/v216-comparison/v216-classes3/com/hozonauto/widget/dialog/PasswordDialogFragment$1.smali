.class Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;
.super Ljava/lang/Object;
.source "PasswordDialogFragment.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

    .line 183
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "buttonView",
            "isChecked"
        }
    .end annotation

    .line 188
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$000(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 190
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$000(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/CheckBox;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    sget v0, Lcom/hozon/R$string;->showPassword:I

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 191
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/EditText;

    move-result-object p1

    invoke-static {}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->getInstance()Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto :goto_49

    .line 193
    :cond_2b
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$000(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/CheckBox;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    sget v0, Lcom/hozon/R$string;->hidenPassword:I

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 194
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/EditText;

    move-result-object p1

    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 196
    :goto_49
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p1}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/EditText;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p2}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    if-nez p2, :cond_5d

    const/4 p2, 0x0

    goto :goto_6b

    :cond_5d
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/PasswordDialogFragment;

    invoke-static {p2}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->access$100(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    :goto_6b
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method
