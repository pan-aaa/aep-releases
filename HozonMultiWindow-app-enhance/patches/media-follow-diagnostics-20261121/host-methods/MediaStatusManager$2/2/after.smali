.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    # D1_BEGIN register_disconnect
    :d1_register_disconnect_start
    const/4 v0, 0x0
    const/4 v1, 0x3
    invoke-static {p0, v0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registration(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :d1_register_disconnect_end
    .catch Ljava/lang/Throwable; {:d1_register_disconnect_start .. :d1_register_disconnect_end} :d1_register_disconnect_catch
    goto :d1_register_disconnect_done
    :d1_register_disconnect_catch
    move-exception v1
    :d1_register_disconnect_done
    # D1_END register_disconnect

    .line 343
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$502(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z

    const-string p1, "MediaStatusManager"

    const-string v1, "mAudioServiceConnection onServiceDisconnected:"

    .line 344
    invoke-static {p1, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1402(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/IAudioSourceInfoInterface;)Lof/mediaserver/hz/IAudioSourceInfoInterface;

    .line 346
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1602(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/MediaServicelInterface;)Lof/mediaserver/hz/MediaServicelInterface;

    .line 347
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$302(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z

    return-void
.end method
