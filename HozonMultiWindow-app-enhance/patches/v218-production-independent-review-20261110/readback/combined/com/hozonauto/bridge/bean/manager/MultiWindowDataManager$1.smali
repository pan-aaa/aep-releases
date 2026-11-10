.class Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$1;
.super Landroid/content/BroadcastReceiver;
.source "MultiWindowDataManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->registerBroadcast()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$1;->this$0:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 81
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.action.screen.split"

    .line 82
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3c

    const/4 p1, 0x0

    const-string v0, "split.state"

    .line 83
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "------- ACTION_SPLIT ----isSplit:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiWindowDataManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_37

    .line 86
    iget-object p1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$1;->this$0:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->access$002(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;Z)Z

    .line 87
    iget-object p1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$1;->this$0:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    invoke-virtual {p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->changeUnity()V

    goto :goto_3c

    .line 89
    :cond_37
    iget-object p2, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$1;->this$0:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    invoke-static {p2, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->access$002(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;Z)Z

    :cond_3c
    :goto_3c
    return-void
.end method
