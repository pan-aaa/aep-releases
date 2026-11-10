.class Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;
.super Ljava/lang/Object;
.source "SystemUILibManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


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
.method constructor <init>(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    const-string v0, "SystemUILibManager"

    const-string v1, "binderDied: "

    .line 86
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    sget-object v1, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->BIND_DIED:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    invoke-static {v0, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$300(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Lcom/hozonauto/systemuilib/manager/ConnectStatus;)V

    .line 88
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-static {v0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$200(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 89
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-static {v0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$200(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    move-result-object v0

    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-static {v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$100(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)Landroid/os/IBinder$DeathRecipient;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 90
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$202(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    .line 93
    :cond_30
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-static {v0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$400(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)V

    return-void
.end method
