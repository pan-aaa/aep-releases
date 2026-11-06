.class Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection$1;
.super Ljava/lang/Object;
.source "CarServiceConnection.java"

# interfaces
.implements Lcom/hozonauto/libs/carmanager/CarServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection$1;->this$0:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 2

    .line 233
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection$1;->this$0:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    iget-object v0, v0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-nez v0, :cond_0

    return-void

    .line 236
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 237
    invoke-interface {v1, p1}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onConnectSuccess()V
    .locals 2

    .line 223
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection$1;->this$0:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    iget-object v0, v0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-nez v0, :cond_0

    return-void

    .line 226
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 227
    invoke-interface {v1}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onConnectSuccess()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onDisconnect()V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection$1;->this$0:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    iget-object v0, v0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-nez v0, :cond_0

    return-void

    .line 256
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 257
    invoke-interface {v1}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onDisconnect()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onErrorEvent(II)V
    .locals 2

    .line 243
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection$1;->this$0:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    iget-object v0, v0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-nez v0, :cond_0

    return-void

    .line 246
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 247
    invoke-interface {v1, p1, p2}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onErrorEvent(II)V

    goto :goto_0

    :cond_1
    return-void
.end method
