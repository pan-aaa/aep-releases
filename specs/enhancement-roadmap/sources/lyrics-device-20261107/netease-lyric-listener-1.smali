.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 8

    .line 1
    const-string v0, "musicId"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    if-eqz p2, :cond_a2

    .line 7
    .line 8
    const/4 v0, 0x2

    .line 9
    if-nez p3, :cond_b

    .line 10
    .line 11
    goto :goto_23

    .line 12
    :cond_b
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-ne v1, v0, :cond_23

    .line 17
    .line 18
    sget-object v1, Lvc/g;->a:Lvc/g;

    .line 19
    .line 20
    const-string v2, "lyric_message"

    .line 21
    .line 22
    invoke-static {v2, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    const-string v3, "lyric_message_action"

    .line 31
    .line 32
    invoke-static {v1, v3, v2}, Lvc/g;->g(Lvc/g;Ljava/lang/String;Ljava/util/Map;)V

    .line 33
    .line 34
    .line 35
    goto :goto_38

    .line 36
    :cond_23
    :goto_23
    if-nez p3, :cond_26

    .line 37
    .line 38
    goto :goto_38

    .line 39
    :cond_26
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    const/4 v2, 0x5

    .line 44
    if-ne v1, v2, :cond_38

    .line 45
    .line 46
    sget-object v1, Lvc/g;->a:Lvc/g;

    .line 47
    .line 48
    const-string v2, "lyric_loading_action"

    .line 49
    .line 50
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    invoke-static {v1, v2, v3}, Lvc/g;->g(Lvc/g;Ljava/lang/String;Ljava/util/Map;)V

    .line 55
    .line 56
    .line 57
    :cond_38
    :goto_38
    invoke-static {}, Luc/b;->e()Lcom/netease/cloudmusic/iot/common/config/meta/IotCarConfigAbilityInfo;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-virtual {v1}, Lcom/netease/cloudmusic/iot/common/config/meta/IotCarConfigAbilityInfo;->getPlayer()Lcom/netease/cloudmusic/iot/common/config/meta/PlayerConfig;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    if-eqz v1, :cond_47

    .line 66
    .line 67
    invoke-virtual {v1}, Lcom/netease/cloudmusic/iot/common/config/meta/PlayerConfig;->getNotifyLyricManner()Ljava/lang/Integer;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    goto :goto_48

    .line 72
    :cond_47
    const/4 v1, 0x0

    .line 73
    :goto_48
    const/4 v2, 0x1

    .line 74
    if-nez v1, :cond_4c

    .line 75
    .line 76
    goto :goto_58

    .line 77
    :cond_4c
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 78
    .line 79
    .line 80
    move-result v3

    .line 81
    if-ne v3, v2, :cond_58

    .line 82
    .line 83
    sget-object p3, Lvc/g;->a:Lvc/g;

    .line 84
    .line 85
    invoke-static {p3, p2}, Lvc/g;->m(Lvc/g;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    goto :goto_7e

    .line 89
    :cond_58
    :goto_58
    if-nez v1, :cond_5b

    .line 90
    .line 91
    goto :goto_67

    .line 92
    :cond_5b
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 93
    .line 94
    .line 95
    move-result v3

    .line 96
    if-ne v3, v0, :cond_67

    .line 97
    .line 98
    sget-object v1, Lvc/g;->a:Lvc/g;

    .line 99
    .line 100
    invoke-static {v1, p3, p2}, Lvc/g;->i(Lvc/g;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    goto :goto_7e

    .line 104
    :cond_67
    :goto_67
    if-nez v1, :cond_6a

    .line 105
    .line 106
    goto :goto_79

    .line 107
    :cond_6a
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 108
    .line 109
    .line 110
    move-result v1

    .line 111
    if-nez v1, :cond_79

    .line 112
    .line 113
    sget-object v1, Lvc/g;->a:Lvc/g;

    .line 114
    .line 115
    invoke-static {v1, p2}, Lvc/g;->m(Lvc/g;Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    invoke-static {v1, p3, p2}, Lvc/g;->i(Lvc/g;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    goto :goto_7e

    .line 122
    :cond_79
    :goto_79
    sget-object p3, Lvc/g;->a:Lvc/g;

    .line 123
    .line 124
    invoke-static {p3, p2}, Lvc/g;->m(Lvc/g;Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    :goto_7e
    sget-object p3, Lcom/netease/cloudmusic/utils/s0;->a:Lcom/netease/cloudmusic/utils/s0;

    .line 128
    .line 129
    invoke-virtual {p3}, Lcom/netease/cloudmusic/utils/s0;->c()Lcom/netease/appservice/service/IIotServer;

    .line 130
    .line 131
    .line 132
    move-result-object p3

    .line 133
    if-eqz p3, :cond_a2

    .line 134
    .line 135
    new-array v0, v0, [Lkotlin/Pair;

    .line 136
    .line 137
    const-string v1, "id"

    .line 138
    .line 139
    invoke-static {v1, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    const/4 v1, 0x0

    .line 144
    aput-object p1, v0, v1

    .line 145
    .line 146
    const-string p1, "lyric"

    .line 147
    .line 148
    invoke-static {p1, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    aput-object p1, v0, v2

    .line 153
    .line 154
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    .line 155
    .line 156
    .line 157
    move-result-object p1

    .line 158
    const-string p2, "onLyric"

    .line 159
    .line 160
    invoke-interface {p3, p2, p1}, Lcom/netease/appservice/service/IIotServer;->sendDirective(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    :cond_a2
    return-void
.end method
