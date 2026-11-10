.class Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$2;
.super Ljava/lang/Object;
.source "CarLanServiceManager.java"

# interfaces
.implements Lhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)V
    .registers 2

    .line 105
    iput-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$2;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageChanged(Lhozonauto/carlan/CommonMessage;)V
    .registers 4

    if-eqz p1, :cond_38

    .line 109
    invoke-virtual {p1}, Lhozonauto/carlan/CommonMessage;->getMsgType()I

    move-result v0

    const/16 v1, 0x2004

    if-ne v0, v1, :cond_38

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMessageChanged msg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Meter CarLanServiceManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$2;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    iget-object v0, v0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;

    .line 112
    invoke-interface {v1, p1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;->onNaviActionMessage(Lhozonauto/carlan/CommonMessage;)V

    goto :goto_28

    :cond_38
    return-void
.end method
