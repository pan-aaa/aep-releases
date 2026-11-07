.method public final U()V
    .registers 6

    .line 1
    sget-object v0, Lvc/g;->t:Ljava/lang/Integer;

    .line 2
    .line 3
    if-eqz v0, :cond_6f

    .line 4
    .line 5
    sget-object v0, Lvc/g;->u:Ljava/lang/String;

    .line 6
    .line 7
    if-nez v0, :cond_9

    .line 8
    .line 9
    goto :goto_6f

    .line 10
    :cond_9
    const/4 v0, 0x3

    .line 11
    new-array v0, v0, [Lkotlin/Pair;

    .line 12
    .line 13
    sget-object v1, Lvc/g;->h:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 14
    .line 15
    if-eqz v1, :cond_16

    .line 16
    .line 17
    invoke-interface {v1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    if-nez v1, :cond_1c

    .line 22
    .line 23
    :cond_16
    sget-object v1, Lvc/g;->s:Ljava/lang/String;

    .line 24
    .line 25
    if-nez v1, :cond_1c

    .line 26
    .line 27
    const-string v1, ""

    .line 28
    .line 29
    :cond_1c
    const-string v2, "android.media.metadata.MEDIA_ID"

    .line 30
    .line 31
    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const/4 v2, 0x0

    .line 36
    aput-object v1, v0, v2

    .line 37
    .line 38
    const-string v1, "wt_music_lyric_obj"

    .line 39
    .line 40
    sget-object v2, Lvc/g;->u:Ljava/lang/String;

    .line 41
    .line 42
    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    const/4 v2, 0x1

    .line 47
    aput-object v1, v0, v2

    .line 48
    .line 49
    const-string v1, "wt_music_lyric_state"

    .line 50
    .line 51
    sget-object v3, Lvc/g;->t:Ljava/lang/Integer;

    .line 52
    .line 53
    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    const/4 v3, 0x2

    .line 58
    aput-object v1, v0, v3

    .line 59
    .line 60
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    sget-object v1, Lvc/g;->t:Ljava/lang/Integer;

    .line 65
    .line 66
    if-nez v1, :cond_44

    .line 67
    .line 68
    goto :goto_4a

    .line 69
    :cond_44
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    if-eq v1, v2, :cond_51

    .line 74
    .line 75
    :goto_4a
    const-string v1, "wt_music_lyric_state_msg"

    .line 76
    .line 77
    sget-object v2, Lvc/g;->u:Ljava/lang/String;

    .line 78
    .line 79
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    :cond_51
    sget-object v1, Lve/i;->a:Lve/i;

    .line 83
    .line 84
    sget-object v2, Lvc/g;->b:Ljava/lang/String;

    .line 85
    .line 86
    new-instance v3, Ljava/lang/StringBuilder;

    .line 87
    .line 88
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 89
    .line 90
    .line 91
    const-string v4, "updateLyricNotifyMediaSdk() sendMediaSessionEvent with:  map = "

    .line 92
    .line 93
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v3

    .line 103
    invoke-virtual {v1, v2, v3}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    const-string v1, "wt_music_lyric"

    .line 107
    .line 108
    invoke-direct {p0, v1, v0}, Lvc/g;->I(Ljava/lang/String;Ljava/util/Map;)V

    .line 109
    .line 110
    .line 111
    return-void

    .line 112
    :cond_6f
    :goto_6f
    sget-object v0, Lve/i;->a:Lve/i;

    .line 113
    .line 114
    sget-object v1, Lvc/g;->b:Ljava/lang/String;

    .line 115
    .line 116
    const-string v2, "updateLyricNotifyMediaSdk params is null"

    .line 117
    .line 118
    invoke-virtual {v0, v1, v2}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    return-void
.end method
