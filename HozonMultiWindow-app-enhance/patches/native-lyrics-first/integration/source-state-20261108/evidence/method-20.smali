.method public onAudioPlayerEvent(IIILjava/lang/Object;)V
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$1;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$000(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_66

    .line 8
    .line 9
    const/16 v0, 0x7d0

    .line 10
    .line 11
    if-eq p1, v0, :cond_53

    .line 12
    .line 13
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iget-object v1, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$1;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 18
    .line 19
    invoke-static {v1}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    const/16 v3, 0x8

    .line 28
    .line 29
    new-array v3, v3, [Ljava/lang/Object;

    .line 30
    .line 31
    const/4 v4, 0x0

    .line 32
    const-string v5, "msg.what"

    .line 33
    .line 34
    aput-object v5, v3, v4

    .line 35
    .line 36
    const/4 v4, 0x1

    .line 37
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 38
    .line 39
    .line 40
    move-result-object v5

    .line 41
    aput-object v5, v3, v4

    .line 42
    .line 43
    const/4 v4, 0x2

    .line 44
    const-string v5, "msg.arg1"

    .line 45
    .line 46
    aput-object v5, v3, v4

    .line 47
    .line 48
    const/4 v4, 0x3

    .line 49
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 50
    .line 51
    .line 52
    move-result-object v5

    .line 53
    aput-object v5, v3, v4

    .line 54
    .line 55
    const/4 v4, 0x4

    .line 56
    const-string v5, "msg.arg2"

    .line 57
    .line 58
    aput-object v5, v3, v4

    .line 59
    .line 60
    const/4 v4, 0x5

    .line 61
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 62
    .line 63
    .line 64
    move-result-object v5

    .line 65
    aput-object v5, v3, v4

    .line 66
    .line 67
    const/4 v4, 0x6

    .line 68
    const-string v5, "msg.obj"

    .line 69
    .line 70
    aput-object v5, v3, v4

    .line 71
    .line 72
    const/4 v4, 0x7

    .line 73
    aput-object p4, v3, v4

    .line 74
    .line 75
    invoke-interface {v2, v3}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    const-string v3, "onAudioPlayerEvent"

    .line 80
    .line 81
    invoke-interface {v0, v1, v3, v2}, Ldf/d;->d(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 82
    .line 83
    .line 84
    :cond_53
    iget-object v0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$1;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 85
    .line 86
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$000(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    iget-object p2, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$1;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 95
    .line 96
    invoke-static {p2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$000(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;

    .line 97
    .line 98
    .line 99
    move-result-object p2

    .line 100
    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 101
    .line 102
    .line 103
    :cond_66
    return-void
.end method
