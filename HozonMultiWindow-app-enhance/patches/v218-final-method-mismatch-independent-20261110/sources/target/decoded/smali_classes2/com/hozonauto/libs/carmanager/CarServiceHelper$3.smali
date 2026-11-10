.class Lcom/hozonauto/libs/carmanager/CarServiceHelper$3;
.super Ljava/lang/Object;
.source "CarServiceHelper.java"

# interfaces
.implements Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/libs/carmanager/CarServiceHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)V
    .locals 0

    .line 545
    iput-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$3;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 2
    # turn_diag_begin
    const/16 v1, -0x1
    const/16 v0, 0x9
    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V
    # turn_diag_end

    .line 548
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    .line 550
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$3;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mListenerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    if-eqz v1, :cond_0

    .line 552
    invoke-interface {v1, p1}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onErrorEvent(II)V
    .locals 2

    .line 559
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onErrorEvent propertyId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  zone:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CarServiceHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$3;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mListenerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 561
    invoke-interface {v1, p1, p2}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onErrorEvent(II)V

    goto :goto_0

    :cond_0
    return-void
.end method
