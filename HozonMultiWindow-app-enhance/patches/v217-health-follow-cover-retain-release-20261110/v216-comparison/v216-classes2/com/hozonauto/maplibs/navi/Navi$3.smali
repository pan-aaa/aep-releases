.class Lcom/hozonauto/maplibs/navi/Navi$3;
.super Ljava/lang/Object;
.source "Navi.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navi/Navi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/maplibs/navi/Navi;


# direct methods
.method constructor <init>(Lcom/hozonauto/maplibs/navi/Navi;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 8

    .line 75
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    monitor-enter v0

    :try_start_3
    const-string v1, "NaVI.L"

    const-string v2, "onServiceConnected"

    .line 76
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {p2}, Lcom/hozonauto/maplibs/INavi$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/INavi;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/hozonauto/maplibs/navi/Navi;->access$302(Lcom/hozonauto/maplibs/navi/Navi;Lcom/hozonauto/maplibs/INavi;)Lcom/hozonauto/maplibs/INavi;

    .line 78
    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/hozonauto/maplibs/navi/Navi;->access$402(Lcom/hozonauto/maplibs/navi/Navi;I)I

    .line 79
    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v1}, Lcom/hozonauto/maplibs/navi/Navi;->access$500(Lcom/hozonauto/maplibs/navi/Navi;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_27
    :goto_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/maplibs/navi/NavManagerBase;
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_66

    .line 81
    :try_start_33
    iget-object v3, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v3}, Lcom/hozonauto/maplibs/navi/Navi;->access$300(Lcom/hozonauto/maplibs/navi/Navi;)Lcom/hozonauto/maplibs/INavi;

    move-result-object v3

    invoke-virtual {v2}, Lcom/hozonauto/maplibs/navi/NavManagerBase;->getServiceName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/hozonauto/maplibs/INavi;->getNaviService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v3

    if-eqz v3, :cond_27

    .line 83
    invoke-virtual {v2, v3}, Lcom/hozonauto/maplibs/navi/NavManagerBase;->init(Landroid/os/IBinder;)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_46} :catch_47
    .catchall {:try_start_33 .. :try_end_46} :catchall_66

    goto :goto_27

    :catch_47
    move-exception v2

    .line 86
    :try_start_48
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_27

    .line 89
    :cond_4c
    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/hozonauto/maplibs/navi/Navi;->access$602(Lcom/hozonauto/maplibs/navi/Navi;Z)Z

    .line 90
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_48 .. :try_end_53} :catchall_66

    .line 91
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/Navi;->access$700(Lcom/hozonauto/maplibs/navi/Navi;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 92
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/Navi;->access$800(Lcom/hozonauto/maplibs/navi/Navi;)Landroid/content/ServiceConnection;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/ServiceConnection;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    return-void

    :catchall_66
    move-exception p1

    .line 90
    :try_start_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    throw p1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServiceDisconnected mConnectionState\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v1}, Lcom/hozonauto/maplibs/navi/Navi;->access$400(Lcom/hozonauto/maplibs/navi/Navi;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NaVI.L"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    monitor-enter v0

    .line 99
    :try_start_1f
    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v1}, Lcom/hozonauto/maplibs/navi/Navi;->access$400(Lcom/hozonauto/maplibs/navi/Navi;)I

    move-result v1

    if-nez v1, :cond_29

    .line 100
    monitor-exit v0

    return-void

    .line 102
    :cond_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_1f .. :try_end_2a} :catchall_46

    .line 103
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/maplibs/navi/Navi;->access$602(Lcom/hozonauto/maplibs/navi/Navi;Z)Z

    .line 104
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/Navi;->disconnect()V

    .line 105
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {v0, p1}, Lcom/hozonauto/maplibs/navi/Navi;->access$902(Lcom/hozonauto/maplibs/navi/Navi;Landroid/content/ComponentName;)Landroid/content/ComponentName;

    .line 106
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi$3;->this$0:Lcom/hozonauto/maplibs/navi/Navi;

    invoke-static {p1}, Lcom/hozonauto/maplibs/navi/Navi;->access$700(Lcom/hozonauto/maplibs/navi/Navi;)Ljava/lang/Runnable;

    move-result-object p1

    const-wide/16 v0, 0x7d0

    invoke-static {p1, v0, v1}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;J)V

    return-void

    :catchall_46
    move-exception p1

    .line 102
    :try_start_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw p1
.end method
