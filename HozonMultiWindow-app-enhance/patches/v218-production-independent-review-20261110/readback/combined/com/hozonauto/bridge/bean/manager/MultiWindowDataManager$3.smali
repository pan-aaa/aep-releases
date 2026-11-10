.class Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;
.super Ljava/lang/Object;
.source "MultiWindowDataManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Client(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

.field final synthetic val$data:Ljava/lang/String;

.field final synthetic val$source:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 157
    iput-object p1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->this$0:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    iput-object p2, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->val$source:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->val$data:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 160
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->this$0:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    invoke-static {v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->access$300(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->val$source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "MultiWindowDataManager"

    if-eqz v0, :cond_40

    .line 162
    :try_start_10
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->this$0:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    invoke-static {v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->access$300(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->val$source:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/bridge/MultiWindowCallback;

    iget-object v2, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->val$source:Ljava/lang/String;

    iget-object v3, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->val$data:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Lcom/hozonauto/bridge/MultiWindowCallback;->sendInitData(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_25} :catch_26

    goto :goto_56

    :catch_26
    move-exception v0

    .line 164
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception msg = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_56

    .line 167
    :cond_40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callbackHashMap is not have  source: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;->val$source:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_56
    return-void
.end method
