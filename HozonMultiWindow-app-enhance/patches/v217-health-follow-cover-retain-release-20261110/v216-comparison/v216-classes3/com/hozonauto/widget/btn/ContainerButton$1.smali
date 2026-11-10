.class Lcom/hozonauto/widget/btn/ContainerButton$1;
.super Landroid/os/CountDownTimer;
.source "ContainerButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/widget/btn/ContainerButton;->startCountDown()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/btn/ContainerButton;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/btn/ContainerButton;JJ)V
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

    .line 1246
    iput-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton$1;->this$0:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .registers 3

    .line 1250
    sget-object v0, Lcom/hozonauto/widget/btn/ContainerButton;->TAG:Ljava/lang/String;

    const-string v1, "onFinish: iscall"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1251
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton$1;->this$0:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-static {v0}, Lcom/hozonauto/widget/btn/ContainerButton;->access$000(Lcom/hozonauto/widget/btn/ContainerButton;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1252
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton$1;->this$0:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 1253
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton$1;->this$0:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-static {v0}, Lcom/hozonauto/widget/btn/ContainerButton;->access$100(Lcom/hozonauto/widget/btn/ContainerButton;)V

    .line 1254
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton$1;->this$0:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-static {v0}, Lcom/hozonauto/widget/btn/ContainerButton;->access$200(Lcom/hozonauto/widget/btn/ContainerButton;)Lcom/hozonauto/widget/btn/ContainerButton$ICountDownCallBack;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 1255
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton$1;->this$0:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-static {v0}, Lcom/hozonauto/widget/btn/ContainerButton;->access$200(Lcom/hozonauto/widget/btn/ContainerButton;)Lcom/hozonauto/widget/btn/ContainerButton$ICountDownCallBack;

    move-result-object v0

    invoke-interface {v0}, Lcom/hozonauto/widget/btn/ContainerButton$ICountDownCallBack;->finish()V

    .line 1257
    :cond_2e
    invoke-virtual {p0}, Landroid/os/CountDownTimer;->cancel()V

    return-void
.end method

.method public onTick(J)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "millisUntilFinished"
        }
    .end annotation

    const-wide/16 v0, 0x3e8

    .line 1263
    div-long/2addr p1, v0

    .line 1265
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton$1;->this$0:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-static {v0}, Lcom/hozonauto/widget/btn/ContainerButton;->access$000(Lcom/hozonauto/widget/btn/ContainerButton;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton$1;->this$0:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-static {v1}, Lcom/hozonauto/widget/btn/ContainerButton;->access$300(Lcom/hozonauto/widget/btn/ContainerButton;)Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$string;->container_btn_count_down:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v2, p2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
