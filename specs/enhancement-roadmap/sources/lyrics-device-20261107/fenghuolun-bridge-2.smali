.method private final registerCommandReceiver()V
    .registers 4

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "com.fenghuolun.audio.player.SHOW_FLOAT"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string v1, "com.fenghuolun.audio.player.HIDE_FLOAT"

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string v1, "com.fenghuolun.audio.player.UPDATE_SONG"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const-string v1, "com.fenghuolun.audio.player.UPDATE_PLAY_STATE"

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const-string v1, "com.fenghuolun.audio.player.UPDATE_PROGRESS"

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const-string v1, "com.fenghuolun.audio.player.UPDATE_LYRIC"

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    const-string v1, "com.fenghuolun.audio.player.UPDATE_LYRIC_FULL"

    .line 37
    .line 38
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    const-string v1, "com.fenghuolun.audio.player.UPDATE_FLOAT_ALPHA"

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    const-string v1, "com.fenghuolun.audio.player.UPDATE_LOVE"

    .line 47
    .line 48
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const-string v1, "com.fenghuolun.audio.player.UPDATE_DUCK_STATE"

    .line 52
    .line 53
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    const-string v1, "com.fenghuolun.audio.player.UPDATE_PLAY_QUEUE"

    .line 57
    .line 58
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    const-string v1, "com.fenghuolun.audio.player.REFRESH_FLOAT_CONFIG"

    .line 62
    .line 63
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    const-string v1, "com.fenghuolun.audio.player.REFRESH_MUVIZ_BAR"

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    const-string v1, "com.fenghuolun.audio.player.SHOW_OVERLAYS"

    .line 72
    .line 73
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    const-string v1, "com.fenghuolun.audio.player.HIDE_OVERLAYS"

    .line 77
    .line 78
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    const-string v1, "com.fenghuolun.audio.player.RAISE_TO_TOP"

    .line 82
    .line 83
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    const-string v1, "com.fenghuolun.audio.player.VOICE_ECHO"

    .line 87
    .line 88
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 92
    .line 93
    const/16 v2, 0x21

    .line 94
    .line 95
    if-lt v1, v2, :cond_67

    .line 96
    .line 97
    iget-object v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->commandReceiver:Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService$commandReceiver$1;

    .line 98
    .line 99
    const/4 v2, 0x4

    .line 100
    invoke-static {p0, v1, v0, v2}, Lcom/fenghuolun/audio/player/floatwindow/b;->a(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 101
    .line 102
    .line 103
    goto :goto_6c

    .line 104
    :cond_67
    iget-object v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->commandReceiver:Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService$commandReceiver$1;

    .line 105
    .line 106
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 107
    .line 108
    .line 109
    :goto_6c
    return-void
.end method
