.class Lcom/hozonauto/widget/dialog/VerificationDialogFragment$3;
.super Landroid/os/CountDownTimer;
.source "VerificationDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->startCountDown()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;JJ)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "millisInFuture",
            "countDownInterval"
        }
    .end annotation

    .line 288
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$3;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .registers 2

    .line 292
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$3;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    invoke-virtual {v0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->stopCountDown()V

    return-void
.end method

.method public onTick(J)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "millisUntilFinished"
        }
    .end annotation

    .line 298
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$3;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_54

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "millisUntilFinished = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v1, 0x3e8

    div-long/2addr p1, v1

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VerificationDialogFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$3;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    sget v2, Lcom/hozon/R$string;->count_down_send_again:I

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 302
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "time="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$3;->this$0:Lcom/hozonauto/widget/dialog/VerificationDialogFragment;

    invoke-static {p2}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->access$000(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_54
    return-void
.end method
