.class Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$3;
.super Ljava/lang/Object;
.source "CarLanServiceManager.java"

# interfaces
.implements Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->sendMsgAsync(Lhozonauto/carlan/CommonMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

.field final synthetic val$commonMessage:Lhozonauto/carlan/CommonMessage;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Lhozonauto/carlan/CommonMessage;)V
    .registers 3

    .line 122
    iput-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$3;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    iput-object p2, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$3;->val$commonMessage:Lhozonauto/carlan/CommonMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .registers 3

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMsgAsync onConnected ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Meter CarLanServiceManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$3;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    iget-object v1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$3;->val$commonMessage:Lhozonauto/carlan/CommonMessage;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->access$800(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Lhozonauto/carlan/CommonMessage;)V

    return-void
.end method

.method public onDisconnected()V
    .registers 1

    return-void
.end method
