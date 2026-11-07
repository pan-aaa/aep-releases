.method private final L(Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 8

    .line 1
    if-eqz p1, :cond_6c

    .line 2
    .line 3
    if-nez p2, :cond_5

    .line 4
    .line 5
    goto :goto_6c

    .line 6
    :cond_5
    const/4 v0, 0x3

    .line 7
    new-array v0, v0, [Lkotlin/Pair;

    .line 8
    .line 9
    sget-object v1, Lvc/g;->h:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 10
    .line 11
    if-eqz v1, :cond_12

    .line 12
    .line 13
    invoke-interface {v1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    if-nez v1, :cond_18

    .line 18
    .line 19
    :cond_12
    sget-object v1, Lvc/g;->s:Ljava/lang/String;

    .line 20
    .line 21
    if-nez v1, :cond_18

    .line 22
    .line 23
    const-string v1, ""

    .line 24
    .line 25
    :cond_18
    const-string v2, "android.media.metadata.MEDIA_ID"

    .line 26
    .line 27
    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    const/4 v2, 0x0

    .line 32
    aput-object v1, v0, v2

    .line 33
    .line 34
    const-string v1, "wt_music_lyric_obj"

    .line 35
    .line 36
    invoke-static {v1, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    const/4 v2, 0x1

    .line 41
    aput-object v1, v0, v2

    .line 42
    .line 43
    const-string v1, "wt_music_lyric_state"

    .line 44
    .line 45
    invoke-static {v1, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    const/4 v3, 0x2

    .line 50
    aput-object v1, v0, v3

    .line 51
    .line 52
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    if-eq v1, v2, :cond_42

    .line 61
    .line 62
    const-string v1, "wt_music_lyric_state_msg"

    .line 63
    .line 64
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    :cond_42
    sget-object v1, Lve/i;->a:Lve/i;

    .line 68
    .line 69
    sget-object v2, Lvc/g;->b:Ljava/lang/String;

    .line 70
    .line 71
    new-instance v3, Ljava/lang/StringBuilder;

    .line 72
    .line 73
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 74
    .line 75
    .line 76
    const-string v4, "setLyricNotifyMediaSdk() sendMediaSessionEvent with:  map = "

    .line 77
    .line 78
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    invoke-virtual {v1, v2, v3}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    sput-object p1, Lvc/g;->t:Ljava/lang/Integer;

    .line 92
    .line 93
    sget-object p1, Lvc/g;->u:Ljava/lang/String;

    .line 94
    .line 95
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result p1

    .line 99
    if-nez p1, :cond_66

    .line 100
    .line 101
    sput-object p2, Lvc/g;->u:Ljava/lang/String;

    .line 102
    .line 103
    :cond_66
    const-string p1, "wt_music_lyric"

    .line 104
    .line 105
    invoke-direct {p0, p1, v0}, Lvc/g;->I(Ljava/lang/String;Ljava/util/Map;)V

    .line 106
    .line 107
    .line 108
    return-void

    .line 109
    :cond_6c
    :goto_6c
    sget-object p1, Lve/i;->a:Lve/i;

    .line 110
    .line 111
    sget-object p2, Lvc/g;->b:Ljava/lang/String;

    .line 112
    .line 113
    const-string v0, "setLyricNotifyMediaSdk params is null"

    .line 114
    .line 115
    invoke-virtual {p1, p2, v0}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    return-void
.end method
