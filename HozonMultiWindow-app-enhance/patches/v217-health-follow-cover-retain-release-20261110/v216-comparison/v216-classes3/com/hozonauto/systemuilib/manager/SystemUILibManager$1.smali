.class Lcom/hozonauto/systemuilib/manager/SystemUILibManager$1;
.super Landroid/os/Handler;
.source "SystemUILibManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/systemuilib/manager/SystemUILibManager;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Landroid/os/Looper;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "looper"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$1;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1    # Landroid/os/Message;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    .line 59
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 60
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$1;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    const-string v0, "hozon.intent.bind.SYSTEMUILIBSERVICE"

    const-string v1, "com.hozonauto.systemui"

    invoke-static {p1, v0, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$000(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
