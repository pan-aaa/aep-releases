.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.super Ljava/lang/Object;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;
    }
.end annotation


# static fields
.field static final DEADLINE_MS:J = 0x4650L

.field private static final DEFAULT_SERVICE_DELAY_MS:J = 0xea60L

.field private static final LYRIC_BYTES:I = 0x60000

.field private static final ORIGIN:Ljava/lang/String; = "https://music.163.com"

.field private static final SEARCH_BYTES:I = 0x40000

.field private static volatile serviceUntil:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static albumChoice([Lorg/json/JSONObject;[JILjava/lang/String;[I)J
    .registers 22

    .line 311
    move/from16 v0, p2

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    .line 312
    const/4 v3, 0x0

    move v4, v3

    :goto_7
    const-wide/16 v5, 0x0

    if-ge v4, v0, :cond_38

    .line 313
    aget-object v7, p0, v4

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->candidateAlbum(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v4

    .line 314
    aget-object v7, v2, v4

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1c

    return-wide v5

    .line 315
    :cond_1c
    move v7, v3

    :goto_1d
    if-ge v7, v4, :cond_35

    .line 316
    aget-wide v8, p1, v7

    aget-wide v10, p1, v4

    cmp-long v8, v8, v10

    if-nez v8, :cond_32

    aget-object v8, v2, v7

    aget-object v9, v2, v4

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_32

    return-wide v5

    .line 315
    :cond_32
    add-int/lit8 v7, v7, 0x1

    goto :goto_1d

    .line 312
    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 318
    :cond_38
    const/4 v4, 0x2

    const/4 v7, 0x1

    aput v7, p4, v4

    .line 319
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_43

    return-wide v5

    .line 320
    :cond_43
    nop

    .line 321
    nop

    .line 322
    move v4, v3

    move v8, v4

    move-wide v9, v5

    :goto_48
    if-ge v4, v0, :cond_74

    .line 323
    nop

    .line 324
    move v11, v3

    move v12, v11

    :goto_4d
    if-ge v11, v4, :cond_5e

    aget-wide v13, p1, v11

    aget-wide v15, p1, v4

    cmp-long v13, v13, v15

    if-nez v13, :cond_59

    move v13, v7

    goto :goto_5a

    :cond_59
    move v13, v3

    :goto_5a
    or-int/2addr v12, v13

    add-int/lit8 v11, v11, 0x1

    goto :goto_4d

    .line 325
    :cond_5e
    if-nez v12, :cond_6f

    aget-object v11, v2, v4

    move-object/from16 v12, p3

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_71

    add-int/lit8 v8, v8, 0x1

    aget-wide v9, p1, v4

    goto :goto_71

    :cond_6f
    move-object/from16 v12, p3

    .line 322
    :cond_71
    :goto_71
    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 327
    :cond_74
    aput v8, p4, v1

    .line 328
    if-ne v8, v7, :cond_79

    move-wide v5, v9

    :cond_79
    return-wide v5
.end method

.method private static albumField(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 342
    instance-of v0, p0, Lorg/json/JSONObject;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 343
    :cond_7
    check-cast p0, Lorg/json/JSONObject;

    const-string v0, "name"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 344
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_19

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_19
    return-object v1
.end method

.method private static businessFailure(I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    .registers 8

    .line 101
    const/16 v0, 0x1ad

    if-eq p0, v0, :cond_15

    const/16 v0, 0x1f7

    if-ne p0, v0, :cond_a

    move v4, p0

    goto :goto_16

    .line 105
    :cond_a
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x5

    move v4, p0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    return-object v1

    .line 101
    :cond_15
    move v4, p0

    .line 102
    :goto_16
    const-wide/32 v0, 0xea60

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->extendServiceCooldown(J)V

    .line 103
    const/4 p0, 0x0

    invoke-static {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    return-object p0
.end method

.method private static candidateAlbum(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6

    .line 333
    const-string v0, "album"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "al"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    .line 334
    const-string v4, ""

    if-nez v1, :cond_13

    if-nez v3, :cond_13

    return-object v4

    .line 335
    :cond_13
    if-eqz v1, :cond_1e

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumField(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    :cond_1e
    move-object v0, v4

    .line 336
    :goto_1f
    if-eqz v3, :cond_2a

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumField(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2b

    :cond_2a
    move-object p0, v4

    .line 337
    :goto_2b
    if-eqz v1, :cond_33

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_45

    :cond_33
    if-eqz v3, :cond_3b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_45

    :cond_3b
    if-eqz v1, :cond_46

    if-eqz v3, :cond_46

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    :cond_45
    return-object v4

    .line 338
    :cond_46
    if-eqz v1, :cond_49

    goto :goto_4a

    :cond_49
    move-object v0, p0

    :goto_4a
    return-object v0
.end method

.method static eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 5

    .line 223
    if-eqz p0, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    if-eqz v0, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x800

    if-gt v0, v1, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    if-eqz v0, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    .line 224
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-gt v0, v1, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    if-eqz v0, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    .line 225
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, v1, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    if-eqz v0, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    .line 226
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, v1, :cond_69

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_69

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    const-wide/32 v2, 0x7fffffff

    cmp-long p0, v0, v2

    if-gtz p0, :cond_69

    const/4 p0, 0x1

    goto :goto_6a

    :cond_69
    const/4 p0, 0x0

    .line 223
    :goto_6a
    return p0
.end method

.method private static declared-synchronized extendServiceCooldown(J)V
    .registers 9

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    monitor-enter v0

    .line 90
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 91
    const-wide v3, 0x7fffffffffffffffL

    sub-long v5, v3, v1

    cmp-long v5, p0, v5

    if-lez v5, :cond_19

    goto :goto_1b

    :cond_19
    add-long v3, v1, p0

    .line 92
    :goto_1b
    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long p0, v3, p0

    if-lez p0, :cond_23

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_25

    .line 93
    :cond_23
    monitor-exit v0

    return-void

    .line 89
    :catchall_25
    move-exception p0

    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw p0
.end method

.method static failureReason(Ljava/lang/Exception;)I
    .registers 6

    .line 200
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    if-eqz v0, :cond_9

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;->diagnosticReason:I

    return p0

    .line 201
    :cond_9
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v1, 0x16

    const/16 v2, 0x2c

    const/16 v3, 0xe

    if-eqz v0, :cond_26

    .line 202
    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    packed-switch p0, :pswitch_data_80

    .line 208
    return v1

    .line 207
    :pswitch_1b
    const/16 p0, 0x2e

    return p0

    .line 206
    :pswitch_1e
    const/16 p0, 0x2d

    return p0

    .line 205
    :pswitch_21
    return v2

    .line 204
    :pswitch_22
    const/16 p0, 0x2b

    return p0

    .line 203
    :pswitch_25
    return v3

    .line 211
    :cond_26
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    const/4 v4, 0x2

    if-eqz v0, :cond_2c

    return v4

    .line 212
    :cond_2c
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 213
    const-string v0, "candidate_mismatch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7c

    const-string v0, "search_empty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    goto :goto_7c

    .line 214
    :cond_41
    const-string v0, "ambiguous_candidate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    const/16 p0, 0x15

    return p0

    .line 215
    :cond_4c
    const-string v0, "no_lyrics"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    return v3

    .line 216
    :cond_55
    const-string v0, "invalid_lrc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "malformed_json"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_66

    goto :goto_7b

    .line 217
    :cond_66
    const-string v0, "deadline"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6f

    return v4

    .line 218
    :cond_6f
    const-string v0, "cancelled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7a

    const/16 p0, 0x10

    return p0

    .line 219
    :cond_7a
    return v1

    .line 216
    :cond_7b
    :goto_7b
    return v2

    .line 213
    :cond_7c
    :goto_7c
    const/16 p0, 0x14

    return p0

    nop

    :pswitch_data_80
    .packed-switch 0x2
        :pswitch_25
        :pswitch_22
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
    .end packed-switch
.end method

.method private static get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 426
    const/4 v1, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->request(Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isServiceFailure(Ljava/lang/Exception;)Z
    .registers 2

    .line 80
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    if-eqz v0, :cond_d

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    const/4 v0, 0x6

    if-ne p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method static isTransportFailure(Ljava/lang/Exception;)Z
    .registers 3

    .line 85
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    move-object v0, p0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    if-eq v0, v1, :cond_10

    :cond_c
    instance-of p0, p0, Ljava/net/SocketTimeoutException;

    if-eqz p0, :cond_11

    :cond_10
    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    return v1
.end method

.method private static lyric(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 172
    const-string p0, "code"

    const/16 v1, 0xc8

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 173
    if-eqz v5, :cond_17

    if-ne v5, v1, :cond_12

    goto :goto_17

    :cond_12
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->businessFailure(I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    throw p0

    .line 174
    :cond_17
    :goto_17
    const-string p0, "nolyric"

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_7b

    .line 176
    const-string p0, "uncollected"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_70

    .line 178
    const-string p0, "lrc"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lyricField(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 179
    if-nez p0, :cond_32

    const/4 v2, 0x0

    goto :goto_36

    :cond_32
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v2

    .line 180
    :goto_36
    const/4 v3, 0x1

    if-eqz v2, :cond_45

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v4

    if-nez v4, :cond_45

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    invoke-direct {v0, p0, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;-><init>(Ljava/lang/String;Z)V

    return-object v0

    .line 181
    :cond_45
    const-string v4, "yrc"

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lyricField(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->yrcToLrc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 182
    if-eqz v0, :cond_5d

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v4

    if-eqz v4, :cond_5d

    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    invoke-direct {p0, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;-><init>(Ljava/lang/String;Z)V

    return-object p0

    .line 183
    :cond_5d
    if-eqz v2, :cond_65

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;-><init>(Ljava/lang/String;Z)V

    return-object v0

    .line 184
    :cond_65
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v4, 0xc8

    const-wide/16 v6, 0x0

    const/4 v3, 0x4

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2

    .line 177
    :cond_70
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v4, 0xc8

    const-wide/16 v6, 0x0

    const/4 v3, 0x3

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2

    .line 175
    :cond_7b
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v4, 0xc8

    const-wide/16 v6, 0x0

    const/4 v3, 0x2

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2
    :try_end_86
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_86} :catch_86

    .line 185
    :catch_86
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/16 v2, 0xc8

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0
.end method

.method private static lyricField(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 189
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 190
    const/4 p1, 0x0

    if-nez p0, :cond_9

    move-object p0, p1

    goto :goto_f

    :cond_9
    const-string v0, "lyric"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 191
    :goto_f
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_1e

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/high16 v1, 0x10000

    if-gt v0, v1, :cond_1e

    move-object p1, p0

    :cond_1e
    return-object p1
.end method

.method private static match(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;[ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)J
    .registers 43
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const-string v0, "name"

    const-string v3, ""

    new-instance v4, Lorg/json/JSONObject;

    move-object/from16 v5, p0

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 232
    const-string v5, "code"

    const/16 v6, 0xc8

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 233
    if-ne v5, v6, :cond_2c4

    .line 234
    const-string v5, "result"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 235
    if-nez v4, :cond_23

    const/4 v4, 0x0

    goto :goto_29

    :cond_23
    const-string v5, "songs"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 236
    :goto_29
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 237
    const/4 v6, 0x5

    new-array v6, v6, [I

    const/4 v7, 0x0

    aput v7, v6, v7

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    const/4 v9, 0x1

    xor-int/2addr v8, v9

    aput v8, v6, v9

    const/4 v8, 0x2

    aput v7, v6, v8

    const/4 v10, 0x3

    aput v7, v6, v10

    const/4 v11, 0x4

    aput v7, v6, v11

    .line 239
    if-nez v4, :cond_4a

    move v13, v7

    goto :goto_52

    :cond_4a
    :try_start_4a
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v13

    invoke-static {v11, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    :goto_52
    const/16 v14, 0xc

    aput v13, p2, v14

    .line 240
    if-eqz v4, :cond_29f

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-eqz v13, :cond_29f

    .line 244
    nop

    .line 245
    new-array v13, v10, [J

    .line 246
    new-array v14, v10, [Lorg/json/JSONObject;

    .line 247
    nop

    .line 248
    nop

    .line 249
    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v15}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 p0, v7

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_73
    .catchall {:try_start_4a .. :try_end_73} :catchall_2b1

    .line 250
    move/from16 v16, v11

    const/16 v17, 0x12

    const-wide v18, 0x7fffffffffffffffL

    move/from16 v24, p0

    move/from16 v25, v24

    move/from16 v26, v25

    move/from16 v20, v8

    move/from16 v21, v9

    const-wide/16 v22, 0x0

    move/from16 v8, v26

    move v9, v8

    :goto_8b
    :try_start_8b
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v11

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v11
    :try_end_93
    .catchall {:try_start_8b .. :try_end_93} :catchall_2af

    if-ge v8, v11, :cond_1ec

    .line 251
    const/16 v11, 0xd

    :try_start_97
    aget v12, p2, v11

    add-int/lit8 v12, v12, 0x1

    aput v12, p2, v11

    .line 252
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 253
    if-eqz v11, :cond_1c7

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_c1

    move-object/from16 v37, v0

    move-object/from16 v38, v3

    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    goto/16 :goto_1d5

    .line 254
    :cond_c1
    const/16 v12, 0xe

    aget v24, p2, v12

    add-int/lit8 v24, v24, 0x1

    aput v24, p2, v12

    .line 255
    const-string v12, "id"
    :try_end_cb
    .catchall {:try_start_97 .. :try_end_cb} :catchall_1e7

    move-object/from16 v29, v4

    move-object/from16 v30, v5

    const-wide/16 v4, 0x0

    :try_start_d1
    invoke-virtual {v11, v12, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v31

    const-string v12, "duration"

    move/from16 v33, v10

    const-string v10, "dt"

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    invoke-virtual {v11, v10, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    invoke-virtual {v11, v12, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 256
    const-string v10, "artists"

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 257
    if-nez v10, :cond_f5

    const-string v10, "ar"

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 258
    :cond_f5
    const-wide/16 v27, 0x0

    cmp-long v12, v31, v27

    if-lez v12, :cond_1c0

    cmp-long v12, v4, v27

    if-lez v12, :cond_1c0

    const-wide/32 v12, 0x7fffffff

    cmp-long v12, v4, v12

    if-gtz v12, :cond_1c0

    if-eqz v10, :cond_1c0

    .line 259
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-eqz v12, :cond_1bb

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v12

    const/16 v13, 0x10

    if-le v12, v13, :cond_11c

    move-object/from16 v37, v0

    move-object/from16 v38, v3

    goto/16 :goto_1c4

    .line 260
    :cond_11c
    const/16 v12, 0xf

    aget v14, p2, v12

    add-int/lit8 v14, v14, 0x1

    aput v14, p2, v12

    .line 261
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 262
    nop

    .line 263
    move/from16 v14, p0

    move/from16 v24, v14

    :goto_12e
    move/from16 v36, v13

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v14, v13, :cond_16c

    .line 264
    invoke-virtual {v10, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 265
    if-nez v13, :cond_13e

    move-object v13, v3

    goto :goto_142

    :cond_13e
    invoke-virtual {v13, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 266
    :goto_142
    move-object/from16 v37, v0

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v0

    move-object/from16 v38, v3

    const/16 v3, 0x200

    if-gt v0, v3, :cond_164

    .line 267
    invoke-static {v13}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 268
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int v24, v24, v3

    .line 269
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    add-int/lit8 v14, v14, 0x1

    move/from16 v13, v36

    move-object/from16 v0, v37

    move-object/from16 v3, v38

    goto :goto_12e

    .line 266
    :cond_164
    new-instance v0, Ljava/io/IOException;

    const-string v3, "artist_bound"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 271
    :cond_16c
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    invoke-virtual {v7, v12}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    or-int v0, v24, v0

    .line 272
    iget-wide v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    .line 273
    if-nez v0, :cond_184

    move/from16 v24, v21

    move/from16 v25, v24

    goto :goto_1d5

    .line 274
    :cond_184
    aget v0, p2, v36

    add-int/lit8 v0, v0, 0x1

    aput v0, p2, v36

    .line 275
    const-wide/16 v12, 0x1f40

    cmp-long v0, v3, v12

    if-lez v0, :cond_197

    move/from16 v24, v21

    move/from16 v25, v24

    move/from16 v26, v25

    goto :goto_1d5

    .line 276
    :cond_197
    const/16 v0, 0x11

    aget v5, p2, v0

    add-int/lit8 v5, v5, 0x1

    aput v5, p2, v0

    .line 277
    cmp-long v0, v3, v18

    if-gez v0, :cond_1a9

    move/from16 v9, p0

    move-wide/from16 v18, v3

    move-wide/from16 v22, v31

    .line 278
    :cond_1a9
    cmp-long v0, v3, v18

    if-nez v0, :cond_1b4

    aput-wide v31, v34, v9

    add-int/lit8 v0, v9, 0x1

    aput-object v11, v35, v9

    move v9, v0

    :cond_1b4
    move/from16 v24, v21

    move/from16 v25, v24

    move/from16 v26, v25

    goto :goto_1d5

    .line 259
    :cond_1bb
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    goto :goto_1c4

    .line 258
    :cond_1c0
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    .line 250
    :goto_1c4
    move/from16 v24, v21

    goto :goto_1d5

    .line 253
    :cond_1c7
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    .line 250
    :goto_1d5
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v29

    move-object/from16 v5, v30

    move/from16 v10, v33

    move-object/from16 v13, v34

    move-object/from16 v14, v35

    move-object/from16 v0, v37

    move-object/from16 v3, v38

    goto/16 :goto_8b

    .line 302
    :catchall_1e7
    move-exception v0

    move-object/from16 v29, v4

    goto/16 :goto_2b4

    .line 280
    :cond_1ec
    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    .line 281
    move/from16 v0, p0

    move v3, v0

    :goto_1f9
    if-ge v0, v9, :cond_21f

    .line 282
    nop

    .line 283
    move/from16 v4, p0

    move v5, v4

    :goto_1ff
    if-ge v4, v0, :cond_218

    aget-wide v7, v34, v4

    aget-wide v10, v34, v0
    :try_end_205
    .catchall {:try_start_d1 .. :try_end_205} :catchall_212

    cmp-long v7, v7, v10

    if-nez v7, :cond_20c

    move/from16 v7, v21

    goto :goto_20e

    :cond_20c
    move/from16 v7, p0

    :goto_20e
    or-int/2addr v5, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_1ff

    .line 302
    :catchall_212
    move-exception v0

    move-object v3, v0

    move-object/from16 v4, v29

    goto/16 :goto_2b5

    .line 284
    :cond_218
    if-nez v5, :cond_21c

    add-int/lit8 v3, v3, 0x1

    .line 281
    :cond_21c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f9

    .line 286
    :cond_21f
    :try_start_21f
    aput v3, v6, p0
    :try_end_221
    .catchall {:try_start_21f .. :try_end_221} :catchall_29b

    .line 287
    move/from16 v0, v21

    if-le v3, v0, :cond_227

    const/4 v0, 0x1

    goto :goto_229

    :cond_227
    move/from16 v0, p0

    .line 288
    :goto_229
    if-eqz v0, :cond_247

    .line 289
    :try_start_22b
    aput v33, v6, v16

    .line 290
    move-object/from16 v3, v30

    move-object/from16 v4, v34

    move-object/from16 v5, v35

    invoke-static {v5, v4, v9, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumChoice([Lorg/json/JSONObject;[JILjava/lang/String;[I)J

    move-result-wide v3

    .line 291
    const-wide/16 v27, 0x0

    cmp-long v5, v3, v27

    if-lez v5, :cond_244

    aput v20, v6, v16

    move/from16 v7, p0

    move-wide/from16 v22, v3

    goto :goto_245

    :cond_244
    move v7, v0

    .line 292
    :goto_245
    move v0, v7

    goto :goto_251

    :cond_247
    const-wide/16 v27, 0x0

    cmp-long v3, v22, v27

    if-lez v3, :cond_251

    const/16 v21, 0x1

    aput v21, v6, v16
    :try_end_251
    .catchall {:try_start_22b .. :try_end_251} :catchall_212

    .line 293
    :cond_251
    :goto_251
    const-wide/16 v27, 0x0

    cmp-long v3, v22, v27

    if-nez v3, :cond_259

    const/4 v9, 0x1

    goto :goto_260

    :cond_259
    if-eqz v0, :cond_25e

    move/from16 v9, v20

    goto :goto_260

    :cond_25e
    move/from16 v9, v33

    :goto_260
    :try_start_260
    aput v9, p2, v17
    :try_end_262
    .catchall {:try_start_260 .. :try_end_262} :catchall_29b

    .line 294
    if-nez v3, :cond_27d

    :try_start_264
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "candidate_mismatch"

    .line 295
    if-eqz v24, :cond_277

    .line 296
    if-eqz v25, :cond_274

    .line 297
    if-nez v26, :cond_271

    const/16 v4, 0x20

    goto :goto_279

    .line 298
    :cond_271
    const/16 v4, 0x21

    goto :goto_279

    .line 296
    :cond_274
    const/16 v4, 0x1f

    goto :goto_279

    .line 295
    :cond_277
    const/16 v4, 0x1e

    .line 298
    :goto_279
    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_27d
    .catchall {:try_start_264 .. :try_end_27d} :catchall_212

    .line 299
    :cond_27d
    if-nez v0, :cond_291

    .line 300
    nop

    .line 302
    :try_start_280
    aget v0, p2, v17

    move-object/from16 v4, v29

    invoke-static {v2, v4, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lorg/json/JSONArray;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    :try_end_287
    .catchall {:try_start_280 .. :try_end_287} :catchall_288

    goto :goto_289

    .line 303
    :catchall_288
    move-exception v0

    :goto_289
    nop

    .line 304
    :try_start_28a
    invoke-static {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->albumTie(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    :try_end_28d
    .catchall {:try_start_28a .. :try_end_28d} :catchall_28e

    .line 305
    :goto_28d
    goto :goto_290

    :catchall_28e
    move-exception v0

    goto :goto_28d

    .line 300
    :goto_290
    return-wide v22

    .line 299
    :cond_291
    move-object/from16 v4, v29

    :try_start_293
    new-instance v0, Ljava/io/IOException;

    const-string v3, "ambiguous_candidate"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 302
    :catchall_29b
    move-exception v0

    move-object/from16 v4, v29

    goto :goto_2b4

    .line 240
    :cond_29f
    const/16 v17, 0x12

    .line 241
    const/16 v21, 0x1

    aput v21, p2, v17

    .line 242
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "search_empty"

    const/16 v5, 0x1d

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_2af
    .catchall {:try_start_293 .. :try_end_2af} :catchall_2af

    .line 302
    :catchall_2af
    move-exception v0

    goto :goto_2b4

    :catchall_2b1
    move-exception v0

    const/16 v17, 0x12

    :goto_2b4
    move-object v3, v0

    :goto_2b5
    :try_start_2b5
    aget v0, p2, v17

    invoke-static {v2, v4, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lorg/json/JSONArray;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    :try_end_2ba
    .catchall {:try_start_2b5 .. :try_end_2ba} :catchall_2bb

    goto :goto_2bc

    .line 303
    :catchall_2bb
    move-exception v0

    :goto_2bc
    nop

    .line 304
    :try_start_2bd
    invoke-static {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->albumTie(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    :try_end_2c0
    .catchall {:try_start_2bd .. :try_end_2c0} :catchall_2c1

    .line 305
    :goto_2c0
    goto :goto_2c3

    :catchall_2c1
    move-exception v0

    goto :goto_2c0

    .line 306
    :goto_2c3
    throw v3

    .line 233
    :cond_2c4
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->businessFailure(I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object v0

    throw v0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 374
    const-string v0, ""

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-le v1, v2, :cond_d

    goto :goto_20

    .line 375
    :cond_d
    sget-object v1, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 376
    const-string v1, "[\\p{Z}\\s\\p{Punct}\u3001\uff0c\uff1b]+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 375
    return-object p0

    .line 374
    :cond_20
    :goto_20
    return-object v0
.end method

.method private static normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 349
    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-le v0, v1, :cond_11

    goto :goto_2a

    .line 350
    :cond_11
    sget-object v0, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 351
    const-string v0, "[\\p{Z}\\s]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 350
    return-object p0

    .line 349
    :cond_2a
    :goto_2a
    const-string p0, ""

    return-object p0
.end method

.method private static plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 6

    .line 159
    const/4 v0, 0x7

    const/16 v1, 0x2f

    invoke-static {v0, v1, p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 160
    new-instance p3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    invoke-direct {p3, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V

    return-object p3
.end method

.method private static postLyric(JLcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 430
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 431
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_2f

    .line 433
    :try_start_d
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->form(J)Ljava/lang/String;

    move-result-object p0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_11} :catch_23

    .line 434
    nop

    .line 435
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const/high16 v2, 0x60000

    const-string v0, "/weapi/song/lyric"

    move-object v3, p2

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->request(Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 434
    :catch_23
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 431
    :cond_2f
    const/4 p0, 0x0

    invoke-static {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    throw p0
.end method

.method private static request(Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 439
    const-string v0, ""

    invoke-virtual {p3, p4, p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 440
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v1, v1, v3

    const/4 v2, 0x0

    if-ltz v1, :cond_1cf

    .line 441
    new-instance v1, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://music.163.com"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 442
    const-string p0, "https"

    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c7

    const-string p0, "music.163.com"

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c7

    .line 443
    invoke-virtual {v1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1c7

    .line 444
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 445
    invoke-virtual {p3, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attach(Ljava/net/HttpURLConnection;)Z

    move-result v1

    if-eqz v1, :cond_1bc

    .line 446
    nop

    .line 448
    const/16 v1, 0xbb8

    :try_start_55
    invoke-static {p4, p5, v1, p3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 449
    const/16 v1, 0xfa0

    invoke-static {p4, p5, v1, p3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 450
    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 451
    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 452
    if-nez p1, :cond_70

    const-string v3, "GET"

    goto :goto_72

    :cond_70
    const-string v3, "POST"

    :goto_72
    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 453
    const-string v3, "Referer"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    const-string v3, "Accept-Encoding"

    const-string v4, "identity"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 456
    const-string v3, "Cookie"

    invoke-virtual {p0, v3, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    const-string v3, "Authorization"

    invoke-virtual {p0, v3, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    const/4 v0, 0x1

    if-eqz p1, :cond_c4

    .line 459
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 460
    array-length v3, p1

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 461
    const-string v3, "Content-Type"

    const-string v4, "application/x-www-form-urlencoded; charset=UTF-8"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 462
    invoke-virtual {p3, p4, p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 463
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3
    :try_end_aa
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_aa} :catch_196
    .catchall {:try_start_55 .. :try_end_aa} :catchall_193

    .line 464
    :try_start_aa
    invoke-virtual {p3, p4, p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    invoke-virtual {v3, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_b0
    .catchall {:try_start_aa .. :try_end_b0} :catchall_b6

    .line 465
    if-eqz v3, :cond_c4

    :try_start_b2
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_b5
    .catch Ljava/io/IOException; {:try_start_b2 .. :try_end_b5} :catch_196
    .catchall {:try_start_b2 .. :try_end_b5} :catchall_193

    goto :goto_c4

    .line 463
    :catchall_b6
    move-exception v0

    move-object p1, v0

    if-eqz v3, :cond_c3

    :try_start_ba
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_bd
    .catchall {:try_start_ba .. :try_end_bd} :catchall_be

    goto :goto_c3

    :catchall_be
    move-exception v0

    move-object p2, v0

    :try_start_c0
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c3
    :goto_c3
    throw p1

    .line 467
    :cond_c4
    :goto_c4
    invoke-virtual {p3, p4, p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 468
    invoke-static {p4, p5, v1, p3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 469
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5
    :try_end_d2
    .catch Ljava/io/IOException; {:try_start_c0 .. :try_end_d2} :catch_196
    .catchall {:try_start_c0 .. :try_end_d2} :catchall_193

    .line 470
    :try_start_d2
    const-string p1, "Retry-After"

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryDelay(Ljava/lang/String;)J

    move-result-wide v3

    .line 471
    const/16 p1, 0x1ad

    const-wide/16 v6, 0x0

    if-eq v5, p1, :cond_ec

    const/16 p1, 0x1f7

    if-eq v5, p1, :cond_ec

    cmp-long p1, v3, v6

    if-lez p1, :cond_eb

    goto :goto_ec

    :cond_eb
    move v0, v2

    .line 473
    :cond_ec
    :goto_ec
    if-eqz v0, :cond_f9

    cmp-long p1, v3, v6

    if-lez p1, :cond_f3

    goto :goto_f6

    :cond_f3
    const-wide/32 v3, 0xea60

    :goto_f6
    invoke-static {v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->extendServiceCooldown(J)V

    .line 474
    :cond_f9
    const/16 p1, 0xc8

    if-eq v5, p1, :cond_10e

    .line 475
    if-eqz v0, :cond_104

    invoke-static {v5, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p1

    throw p1

    .line 476
    :cond_104
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v4, 0x1

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v3

    .line 478
    :cond_10e
    invoke-virtual {p3, p4, p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 479
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v3

    .line 480
    int-to-long v6, p2

    cmp-long p1, v3, v6

    if-gtz p1, :cond_185

    .line 481
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_11e
    .catch Ljava/io/IOException; {:try_start_d2 .. :try_end_11e} :catch_18f
    .catchall {:try_start_d2 .. :try_end_11e} :catchall_193

    .line 482
    :try_start_11e
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    const/16 v0, 0x2000

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {v9, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_129
    .catchall {:try_start_11e .. :try_end_129} :catchall_177

    .line 483
    const/16 v0, 0x1000

    :try_start_12b
    new-array v0, v0, [B

    .line 484
    move v3, v2

    .line 486
    :goto_12e
    invoke-static {p4, p5, v1, p3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v4

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 487
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .line 488
    if-gez v4, :cond_158

    .line 494
    invoke-virtual {p3, p4, p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 495
    new-instance p2, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_149
    .catchall {:try_start_12b .. :try_end_149} :catchall_16c

    .line 496
    :try_start_149
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_14c
    .catchall {:try_start_149 .. :try_end_14c} :catchall_177

    if-eqz p1, :cond_151

    :try_start_14e
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_151
    .catch Ljava/io/IOException; {:try_start_14e .. :try_end_151} :catch_18f
    .catchall {:try_start_14e .. :try_end_151} :catchall_193

    .line 502
    :cond_151
    invoke-virtual {p3, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 495
    return-object p2

    .line 489
    :cond_158
    if-nez v4, :cond_15b

    goto :goto_12e

    .line 490
    :cond_15b
    add-int/2addr v3, v4

    .line 491
    if-gt v3, p2, :cond_162

    .line 492
    :try_start_15e
    invoke-virtual {v9, v0, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 493
    goto :goto_12e

    .line 491
    :cond_162
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v4, 0x4

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v3
    :try_end_16c
    .catchall {:try_start_15e .. :try_end_16c} :catchall_16c

    .line 481
    :catchall_16c
    move-exception v0

    move-object p2, v0

    :try_start_16e
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_171
    .catchall {:try_start_16e .. :try_end_171} :catchall_172

    goto :goto_176

    :catchall_172
    move-exception v0

    :try_start_173
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_176
    throw p2
    :try_end_177
    .catchall {:try_start_173 .. :try_end_177} :catchall_177

    :catchall_177
    move-exception v0

    move-object p2, v0

    if-eqz p1, :cond_184

    :try_start_17b
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_17e
    .catchall {:try_start_17b .. :try_end_17e} :catchall_17f

    goto :goto_184

    :catchall_17f
    move-exception v0

    move-object p1, v0

    :try_start_181
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_184
    :goto_184
    throw p2

    .line 480
    :cond_185
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v4, 0x4

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v3
    :try_end_18f
    .catch Ljava/io/IOException; {:try_start_181 .. :try_end_18f} :catch_18f
    .catchall {:try_start_181 .. :try_end_18f} :catchall_193

    .line 497
    :catch_18f
    move-exception v0

    move-object p1, v0

    move v2, v5

    goto :goto_198

    .line 502
    :catchall_193
    move-exception v0

    move-object p1, v0

    goto :goto_1b5

    .line 497
    :catch_196
    move-exception v0

    move-object p1, v0

    .line 498
    :goto_198
    :try_start_198
    instance-of p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    if-nez p2, :cond_1b4

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->terminal(Ljava/io/IOException;)Z

    move-result p2

    if-nez p2, :cond_1b4

    .line 499
    invoke-virtual {p3, p4, p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 500
    instance-of p2, p1, Ljava/net/SocketTimeoutException;

    if-eqz p2, :cond_1aa

    throw p1

    .line 501
    :cond_1aa
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 498
    :cond_1b4
    throw p1
    :try_end_1b5
    .catchall {:try_start_198 .. :try_end_1b5} :catchall_193

    .line 502
    :goto_1b5
    invoke-virtual {p3, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1

    .line 445
    :cond_1bc
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "cancelled"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 443
    :cond_1c7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "endpoint"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 440
    :cond_1cf
    invoke-static {v2, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    throw p0
.end method

.method private static retryDelay(Ljava/lang/String;)J
    .registers 19

    .line 381
    const-wide/16 v0, -0x1

    if-eqz p0, :cond_e7

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x80

    if-le v2, v3, :cond_e

    goto/16 :goto_e7

    .line 382
    :cond_e
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 383
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_19

    return-wide v0

    .line 384
    :cond_19
    nop

    .line 385
    const/4 v3, 0x0

    move v4, v3

    :goto_1c
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x30

    const/4 v7, 0x1

    if-ge v4, v5, :cond_35

    .line 386
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 387
    if-lt v5, v6, :cond_33

    const/16 v8, 0x39

    if-le v5, v8, :cond_30

    goto :goto_33

    .line 385
    :cond_30
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 387
    :cond_33
    :goto_33
    move v4, v3

    goto :goto_36

    .line 385
    :cond_35
    move v4, v7

    .line 389
    :goto_36
    const-wide/16 v8, 0x0

    const-wide v10, 0x7fffffffffffffffL

    if-eqz v4, :cond_72

    .line 390
    nop

    .line 391
    move-wide v4, v8

    :goto_41
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v3, v7, :cond_5e

    .line 392
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sub-int/2addr v7, v6

    .line 393
    int-to-long v12, v7

    sub-long v14, v10, v12

    const-wide/16 v16, 0xa

    div-long v14, v14, v16

    cmp-long v7, v4, v14

    if-lez v7, :cond_58

    return-wide v10

    .line 394
    :cond_58
    mul-long v4, v4, v16

    add-long/2addr v4, v12

    .line 391
    add-int/lit8 v3, v3, 0x1

    goto :goto_41

    .line 396
    :cond_5e
    cmp-long v2, v4, v8

    if-gtz v2, :cond_63

    return-wide v0

    .line 397
    :cond_63
    const-wide v0, 0x20c49ba5e353f7L

    cmp-long v0, v4, v0

    if-lez v0, :cond_6d

    goto :goto_71

    :cond_6d
    const-wide/16 v0, 0x3e8

    mul-long v10, v4, v0

    :goto_71
    return-wide v10

    .line 399
    :cond_72
    const-string v4, "EEEE, dd-MMM-yy HH:mm:ss \'GMT\'"

    const-string v5, "EEE MMM d HH:mm:ss yyyy"

    const-string v6, "EEE, dd MMM yyyy HH:mm:ss \'GMT\'"

    filled-new-array {v6, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 401
    move v5, v3

    :goto_7d
    const/4 v6, 0x3

    if-ge v5, v6, :cond_e6

    aget-object v6, v4, v5

    .line 402
    new-instance v12, Ljava/text/SimpleDateFormat;

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v12, v6, v13}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 403
    const-string v13, "GMT"

    invoke-static {v13}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-virtual {v12, v3}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 404
    const-string v14, "-yy "

    invoke-virtual {v6, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_b3

    .line 406
    invoke-static {v13}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v6

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v6, v13}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v6

    .line 407
    const/16 v13, -0x32

    invoke-virtual {v6, v7, v13}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v6}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v12, v6}, Ljava/text/SimpleDateFormat;->set2DigitYearStart(Ljava/util/Date;)V

    .line 409
    :cond_b3
    new-instance v6, Ljava/text/ParsePosition;

    invoke-direct {v6, v3}, Ljava/text/ParsePosition;-><init>(I)V

    .line 410
    invoke-virtual {v12, v2, v6}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;

    move-result-object v12

    .line 411
    if-eqz v12, :cond_e3

    invoke-virtual {v6}, Ljava/text/ParsePosition;->getIndex()I

    move-result v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v13

    if-ne v6, v13, :cond_e3

    .line 412
    invoke-virtual {v12}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 413
    cmp-long v6, v2, v4

    if-gtz v6, :cond_d5

    return-wide v0

    .line 414
    :cond_d5
    cmp-long v0, v4, v8

    if-gez v0, :cond_e0

    add-long v0, v4, v10

    cmp-long v0, v2, v0

    if-lez v0, :cond_e0

    goto :goto_e2

    :cond_e0
    sub-long v10, v2, v4

    :goto_e2
    return-wide v10

    .line 401
    :cond_e3
    add-int/lit8 v5, v5, 0x1

    goto :goto_7d

    .line 417
    :cond_e6
    return-wide v0

    .line 381
    :cond_e7
    :goto_e7
    return-wide v0
.end method

.method private static searchShape(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)[I
    .registers 9

    .line 356
    const/16 v0, 0x13

    new-array v0, v0, [I

    const/16 v1, 0xc

    const/4 v2, -0x1

    aput v2, v0, v1

    .line 357
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    filled-new-array {v1, v2, p0}, [Ljava/lang/String;

    move-result-object p0

    .line 358
    const/4 v1, 0x0

    move v2, v1

    :goto_15
    const/4 v3, 0x3

    if-ge v2, v3, :cond_7b

    .line 359
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    aput v4, v0, v2

    .line 360
    move v4, v1

    :goto_21
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_4f

    .line 361
    invoke-virtual {v3, v4}, Ljava/lang/String;->codePointAt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v4, v6

    .line 362
    invoke-static {v5}, Ljava/lang/Character;->getType(I)I

    move-result v6

    const/16 v7, 0x10

    if-ne v6, v7, :cond_40

    add-int/lit8 v6, v2, 0x3

    aget v7, v0, v6

    add-int/lit8 v7, v7, 0x1

    aput v7, v0, v6

    .line 363
    :cond_40
    invoke-static {v5}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v5

    if-eqz v5, :cond_4e

    add-int/lit8 v5, v2, 0x6

    aget v6, v0, v5

    add-int/lit8 v6, v6, 0x1

    aput v6, v0, v5

    .line 364
    :cond_4e
    goto :goto_21

    .line 365
    :cond_4f
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    move v5, v1

    .line 366
    :goto_54
    const/16 v6, 0x200b

    if-ge v5, v4, :cond_61

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_61

    add-int/lit8 v5, v5, 0x1

    goto :goto_54

    .line 367
    :cond_61
    :goto_61
    if-le v4, v5, :cond_6e

    add-int/lit8 v7, v4, -0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_6e

    add-int/lit8 v4, v4, -0x1

    goto :goto_61

    .line 368
    :cond_6e
    add-int/lit8 v6, v2, 0x9

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v5, v3

    sub-int/2addr v5, v4

    aput v5, v0, v6

    .line 358
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 370
    :cond_7b
    return-object v0
.end method

.method private static serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    .registers 12

    .line 96
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 97
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v5, 0x6

    move v6, p0

    move v7, p1

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    return-object v4
.end method

.method static serviceRetryAt()J
    .registers 2

    .line 77
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    return-wide v0
.end method

.method private static terminal(Ljava/io/IOException;)Z
    .registers 3

    .line 195
    const-string v0, "cancelled"

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "deadline"

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method private static timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 421
    invoke-virtual {p3, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 422
    int-to-long p2, p2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr p0, v0

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    const-wide/16 p2, 0x1

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method


# virtual methods
.method fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v3

    if-eqz v3, :cond_121

    .line 110
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->searchShape(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)[I

    move-result-object v3

    .line 112
    :try_start_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/16 v6, 0x4650

    add-long/2addr v4, v6

    .line 113
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "UTF-8"

    invoke-static {v6, v7}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 114
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "/api/search/get?type=1&offset=0&limit=3&s="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x40000

    invoke-static {v6, v7, v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v6
    :try_end_51
    .catchall {:try_start_10 .. :try_end_51} :catchall_11c

    .line 117
    :try_start_51
    invoke-static {v6, v0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->match(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;[ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)J

    move-result-wide v6
    :try_end_55
    .catch Lorg/json/JSONException; {:try_start_51 .. :try_end_55} :catch_10f
    .catchall {:try_start_51 .. :try_end_55} :catchall_11c

    .line 118
    nop

    .line 119
    nop

    .line 120
    nop

    .line 121
    const/4 v8, 0x0

    const/4 v0, 0x0

    move-object v9, v0

    move-object v10, v9

    move v11, v8

    :goto_5d
    const/4 v12, 0x2

    if-ge v11, v12, :cond_f0

    .line 122
    :try_start_60
    invoke-virtual {v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_11c

    .line 124
    if-nez v11, :cond_85

    .line 125
    :try_start_65
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "/api/song/lyric?id="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "&lv=-1&kv=-1&tv=-1&rv=-1&yv=-1"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/high16 v13, 0x60000

    invoke-static {v12, v13, v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v12

    goto :goto_89

    .line 127
    :cond_85
    invoke-static {v6, v7, v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->postLyric(JLcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v12

    .line 128
    :goto_89
    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lyric(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    move-result-object v12

    .line 129
    invoke-virtual {v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 130
    iget-boolean v13, v12, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->timed:Z

    if-eqz v13, :cond_9f

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v12, v12, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->text:Ljava/lang/String;

    invoke-direct {v0, v12, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V
    :try_end_9b
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_9b} :catch_af
    .catchall {:try_start_65 .. :try_end_9b} :catchall_11c

    .line 155
    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 130
    return-object v0

    .line 131
    :cond_9f
    if-nez v9, :cond_a3

    :try_start_a1
    iget-object v9, v12, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->text:Ljava/lang/String;

    .line 132
    :cond_a3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    sget-wide v14, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J
    :try_end_a9
    .catch Ljava/io/IOException; {:try_start_a1 .. :try_end_a9} :catch_af
    .catchall {:try_start_a1 .. :try_end_a9} :catchall_11c

    cmp-long v12, v12, v14

    if-gez v12, :cond_ae

    goto :goto_f0

    .line 147
    :cond_ae
    goto :goto_eb

    .line 133
    :catch_af
    move-exception v0

    .line 135
    :try_start_b0
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->terminal(Ljava/io/IOException;)Z

    move-result v12

    if-nez v12, :cond_ef

    .line 136
    invoke-virtual {v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 137
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v12

    if-eqz v12, :cond_ca

    .line 138
    if-eqz v9, :cond_c9

    invoke-static {v9, v6, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_c5
    .catchall {:try_start_b0 .. :try_end_c5} :catchall_11c

    .line 155
    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 138
    return-object v0

    .line 139
    :cond_c9
    :try_start_c9
    throw v0

    .line 141
    :cond_ca
    nop

    .line 142
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isTransportFailure(Ljava/lang/Exception;)Z

    move-result v12

    if-eqz v12, :cond_d2

    move-object v10, v0

    .line 143
    :cond_d2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    sget-wide v14, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v12, v12, v14

    if-gez v12, :cond_eb

    .line 144
    if-eqz v9, :cond_e6

    invoke-static {v9, v6, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_e2
    .catchall {:try_start_c9 .. :try_end_e2} :catchall_11c

    .line 155
    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 144
    return-object v0

    .line 145
    :cond_e6
    :try_start_e6
    invoke-static {v8, v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object v0

    throw v0

    .line 121
    :cond_eb
    :goto_eb
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_5d

    .line 135
    :cond_ef
    throw v0

    .line 149
    :cond_f0
    :goto_f0
    invoke-virtual {v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 150
    if-eqz v9, :cond_fd

    invoke-static {v9, v6, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_f9
    .catchall {:try_start_e6 .. :try_end_f9} :catchall_11c

    .line 155
    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 150
    return-object v0

    .line 152
    :cond_fd
    if-nez v10, :cond_10e

    .line 153
    if-eqz v0, :cond_102

    :try_start_101
    throw v0

    .line 154
    :cond_102
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v5, 0x4

    const/16 v6, 0xc8

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v4

    .line 152
    :cond_10e
    throw v10

    .line 118
    :catch_10f
    move-exception v0

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v5, 0x4

    const/16 v6, 0xc8

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v4
    :try_end_11c
    .catchall {:try_start_101 .. :try_end_11c} :catchall_11c

    .line 155
    :catchall_11c
    move-exception v0

    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    throw v0

    .line 109
    :cond_121
    new-instance v0, Ljava/io/IOException;

    const-string v1, "metadata_unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
