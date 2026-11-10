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
    .registers 8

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

    if-eq v0, v1, :cond_2f

    const v1, 0x264968e

    if-eq v0, v1, :cond_25

    const v1, 0x42f3be3f

    if-eq v0, v1, :cond_1b

    goto :goto_39

    :cond_1b
    const-string v0, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    move p1, v3

    goto :goto_3a

    :cond_25
    const-string v0, "android.bluetooth.a2dp-sink.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    move p1, v2

    goto :goto_3a

    :cond_2f
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    move p1, v4

    goto :goto_3a

    :cond_39
    :goto_39
    const/4 p1, -0x1

    :goto_3a
    const-string v0, "DCP_BluetoothManager"

    if-eqz p1, :cond_11b

    if-eq p1, v3, :cond_7f

    if-eq p1, v2, :cond_44

    goto/16 :goto_158

    :cond_44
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

    if-nez p1, :cond_158

    .line 180
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1, v4}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$402(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z

    .line 181
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$500(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_158

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$A2dpListener;

    .line 182
    invoke-interface {p2}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$A2dpListener;->disConnected()V

    goto :goto_6f

    :cond_7f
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

    if-ne p1, v2, :cond_bb

    .line 158
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1, v3}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$202(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z

    .line 159
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$300(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_aa
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_158

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;

    const/4 v0, 0x0

    .line 160
    invoke-interface {p2, v0}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;->connected(Ljava/lang/String;)V

    goto :goto_aa

    :cond_bb
    if-ne p1, v3, :cond_d7

    .line 163
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$300(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_158

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;

    .line 164
    invoke-interface {p2}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;->connecting()V

    goto :goto_c7

    :cond_d7
    if-nez p1, :cond_158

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

    :goto_10b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_158

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;

    .line 171
    invoke-interface {p2}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;->disConnected()V

    goto :goto_10b

    :cond_11b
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

    if-ne p1, p2, :cond_158

    .line 148
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1, v4}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$202(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z

    .line 149
    iget-object p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;->this$0:Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->access$300(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_148
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_158

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;

    .line 150
    invoke-interface {p2}, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;->disConnected()V

    goto :goto_148

    :cond_158
    :goto_158
    return-void
.end method
