.class public Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BluetoothManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BluetoothMonitorReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .line 142
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 143
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x5b36f014

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v0, v1, :cond_2

    const v1, 0x264968e

    if-eq v0, v1, :cond_1

    const v1, 0x42f3be3f

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    move p1, v3

    goto :goto_1

    :cond_1
    const-string v0, "android.bluetooth.a2dp-sink.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    move p1, v2

    goto :goto_1

    :cond_2
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    move p1, v4

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, -0x1

    :goto_1
    const-string v0, "DCP_BluetoothManager"

    if-eqz p1, :cond_8

    if-eq p1, v3, :cond_5

    if-eq p1, v2, :cond_4

    goto/16 :goto_7

    :cond_4
    const-string p1, "android.bluetooth.profile.extra.STATE"

    .line 177
    invoke-virtual {p2, p1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 178
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "a2dpState:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_9

    .line 180
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1, v4}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$402(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z

    .line 181
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$500(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$A2dpListener;

    .line 182
    invoke-interface {p2}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$A2dpListener;->disConnected()V

    goto :goto_2

    :cond_5
    const-string p1, "android.bluetooth.adapter.extra.CONNECTION_STATE"

    .line 155
    invoke-virtual {p2, p1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 156
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "status:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ne p1, v2, :cond_6

    .line 158
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1, v3}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$202(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z

    .line 159
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$300(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;

    const/4 v0, 0x0

    .line 160
    invoke-interface {p2, v0}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;->connected(Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    if-ne p1, v3, :cond_7

    .line 163
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$300(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;

    .line 164
    invoke-interface {p2}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;->connecting()V

    goto :goto_4

    :cond_7
    if-nez p1, :cond_9

    .line 167
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "status:STATE_DISCONNECTEDfoundDeviceListenerList.size="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p2}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$300(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1, v4}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$202(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z

    .line 169
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1, v4}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$402(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z

    .line 170
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$300(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;

    .line 171
    invoke-interface {p2}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;->disConnected()V

    goto :goto_5

    :cond_8
    const-string p1, "android.bluetooth.adapter.extra.STATE"

    .line 145
    invoke-virtual {p2, p1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 146
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "blueState:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p2, 0xa

    if-ne p1, p2, :cond_9

    .line 148
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1, v4}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$202(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z

    .line 149
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$300(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;

    .line 150
    invoke-interface {p2}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;->disConnected()V

    goto :goto_6

    :cond_9
    :goto_7
    return-void
.end method
