.class Lcom/hozonauto/widget/dialog/BaseDialogFragment$3;
.super Ljava/lang/Object;
.source "BaseDialogFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/BaseDialogFragment;->showSoftKeyBoard(Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

.field final synthetic val$editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/dialog/BaseDialogFragment;Landroid/widget/EditText;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$editText"
        }
    .end annotation

    .line 460
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$3;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    iput-object p2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$3;->val$editText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 463
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$3;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 464
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$3;->this$0:Lcom/hozonauto/widget/dialog/BaseDialogFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_23

    .line 466
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$3;->val$editText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 467
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment$3;->val$editText:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_23
    return-void
.end method
