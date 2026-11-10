.class Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;
.super Ljava/lang/Object;
.source "CarServiceHelper.java"

# interfaces
.implements Landroid/content/ServiceConnection;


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
    .registers 2

    .line 92
    iput-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 5

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Car not connected in onBindingDied"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CarServiceHelper"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mConnectBinderStatus:Z

    .line 140
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 141
    invoke-interface {v0}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onDisconnect()V

    goto :goto_23

    .line 143
    :cond_33
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    if-eqz v0, :cond_44

    .line 144
    iget-boolean p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mNeedReConnect:Z

    if-eqz p1, :cond_44

    .line 145
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    invoke-virtual {p1}, Landroid/car/Car;->connect()V

    .line 148
    :cond_44
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-boolean p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mNeedReConnect:Z

    if-eqz p1, :cond_59

    .line 149
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-static {p1}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$300(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->runnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_59
    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .registers 5

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Car not connected in onNullBinding"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CarServiceHelper"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mConnectBinderStatus:Z

    .line 157
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 158
    invoke-interface {v0}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onDisconnect()V

    goto :goto_23

    .line 160
    :cond_33
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    if-eqz v0, :cond_44

    .line 161
    iget-boolean p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mNeedReConnect:Z

    if-eqz p1, :cond_44

    .line 162
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    invoke-virtual {p1}, Landroid/car/Car;->connect()V

    .line 165
    :cond_44
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-boolean p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mNeedReConnect:Z

    if-eqz p1, :cond_59

    .line 166
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-static {p1}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$300(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->runnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_59
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6

    const-string p1, "CarServiceHelper"

    const-string p2, "mCarConnectionCallback:"

    .line 95
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    invoke-static {}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$000()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :try_start_c
    const-string p2, "CarServiceHelper"

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCarConnectionCallback time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_b7

    .line 99
    :try_start_26
    iget-object p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    const/4 v0, 0x1

    iput-boolean v0, p2, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mConnectBinderStatus:Z

    .line 100
    iget-object p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object p2, p2, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    const-string v0, "property"

    invoke-virtual {p2, v0}, Landroid/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/car/hardware/property/CarPropertyManager;

    invoke-static {p2}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$102(Landroid/car/hardware/property/CarPropertyManager;)Landroid/car/hardware/property/CarPropertyManager;

    .line 101
    iget-object p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hozon/HozonCarAudioManager;

    invoke-static {p2, v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$202(Lcom/hozonauto/libs/carmanager/CarServiceHelper;Landroid/car/hozon/HozonCarAudioManager;)Landroid/car/hozon/HozonCarAudioManager;

    .line 104
    iget-object p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-static {p2}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$300(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)Landroid/os/Handler;

    move-result-object p2

    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->runnable:Ljava/lang/Runnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-string p2, "CarServiceHelper"

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Car connected in onServiceConnected mCarPropertyManager: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$100()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    iget-object p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$402(Lcom/hozonauto/libs/carmanager/CarServiceHelper;I)I

    .line 107
    iget-object p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-virtual {p2}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->checkCarPropertyManager()V
    :try_end_7d
    .catch Landroid/car/CarNotConnectedException; {:try_start_26 .. :try_end_7d} :catch_9a
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_7d} :catch_7e
    .catchall {:try_start_26 .. :try_end_7d} :catchall_b7

    goto :goto_b5

    :catch_7e
    move-exception p2

    :try_start_7f
    const-string v0, "CarServiceHelper"

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Car not connected in Exception"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b5

    :catch_9a
    move-exception p2

    const-string v0, "CarServiceHelper"

    .line 110
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Car not connected in CarNotConnectedException"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    :goto_b5
    monitor-exit p1

    return-void

    :catchall_b7
    move-exception p2

    monitor-exit p1
    :try_end_b9
    .catchall {:try_start_7f .. :try_end_b9} :catchall_b7

    throw p2
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 5

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Car not connected in onServiceDisconnected"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CarServiceHelper"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mConnectBinderStatus:Z

    .line 121
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 122
    invoke-interface {v0}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onDisconnect()V

    goto :goto_23

    .line 124
    :cond_33
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    if-eqz v0, :cond_44

    .line 125
    iget-boolean p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mNeedReConnect:Z

    if-eqz p1, :cond_44

    .line 126
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    invoke-virtual {p1}, Landroid/car/Car;->connect()V

    .line 129
    :cond_44
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-boolean p1, p1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mNeedReConnect:Z

    if-eqz p1, :cond_59

    .line 130
    iget-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-static {p1}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$300(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->runnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_59
    return-void
.end method
