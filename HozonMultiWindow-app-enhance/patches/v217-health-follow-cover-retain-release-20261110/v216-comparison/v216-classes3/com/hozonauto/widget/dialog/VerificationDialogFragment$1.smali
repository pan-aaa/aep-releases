.class Lcom/hozonauto/widget/dialog/VerificationDialogFragment$1;
.super Ljava/lang/Object;
.source "VerificationDialogFragment.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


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
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 3

    .line 185
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    invoke-static {v0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->access$000(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 186
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$1;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    iget-boolean v1, v0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mAutoSend:Z

    if-eqz v1, :cond_16

    .line 187
    invoke-virtual {v0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->performVerfiyBtnClick()V

    :cond_16
    return-void
.end method
