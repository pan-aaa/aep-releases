.class Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;
.super Ljava/lang/Object;
.source "SystemUILibManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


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

    .line 63
    iput-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "componentName",
            "iBinder"
        }
    .end annotation

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServiceConnected: componentName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SystemUILibManager"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    :try_start_1a
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-static {p1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$100(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)Landroid/os/IBinder$DeathRecipient;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p2, p1, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 69
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    iget-object v1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-virtual {v1, p2}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getISystemUIInterface(Landroid/os/IBinder;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$202(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    .line 70
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    sget-object p2, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->CONNECTED:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    invoke-static {p1, p2}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$300(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Lcom/hozonauto/systemuilib/manager/ConnectStatus;)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_36} :catch_37

    goto :goto_40

    :catch_37
    move-exception p1

    .line 72
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const-string p1, "onServiceConnected: linkToDeath failed."

    .line 73
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_40
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "componentName"
        }
    .end annotation

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServiceDisconnected: componentName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SystemUILibManager"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    sget-object v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->DISCONNECT:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    invoke-static {p1, v0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$300(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Lcom/hozonauto/systemuilib/manager/ConnectStatus;)V

    .line 81
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;->this$0:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->access$202(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    return-void
.end method
