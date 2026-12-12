.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.super Ljava/lang/Object;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;
    }
.end annotation


# static fields
.field static final DEADLINE_MS:J = 0x4650L

.field private static final DEFAULT_SERVICE_DELAY_MS:J = 0xea60L

.field private static final LRCLIB_BYTES:I = 0x100000

.field private static final LRCLIB_DEFAULT_OVERLOAD_DELAY_MS:J = 0x3e8L

.field private static final LRCLIB_INTERVAL_MS:J = 0x1f4L

.field private static final LRCLIB_ORIGIN:Ljava/lang/String; = "https://lrclib.net"

.field private static final LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

.field private static final LRCLIB_USER_AGENT:Ljava/lang/String; = "HozonMultiWindow/1.3.1 (Android; https://gitee.com/cat-fishing-fish/zq-muwin)"

.field private static final LYRIC_BYTES:I = 0x60000

.field private static final NETEASE_BUDGET_MS:J = 0x2904L

.field private static final ORIGIN:Ljava/lang/String; = "https://music.163.com"

.field private static final SEARCH_BYTES:I = 0x40000

.field private static lrclibNextRequestAt:J

.field private static lrclibRequestActive:Z

.field private static volatile lrclibServiceUntil:J

.field private static volatile serviceUntil:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static albumChoice([Lorg/json/JSONObject;[JILjava/lang/String;[I)J
    .registers 22

    .line 559
    move/from16 v0, p2

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    .line 560
    const/4 v3, 0x0

    move v4, v3

    :goto_7
    const-wide/16 v5, 0x0

    if-ge v4, v0, :cond_38

    .line 561
    aget-object v7, p0, v4

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->candidateAlbum(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v4

    .line 562
    aget-object v7, v2, v4

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1c

    return-wide v5

    .line 563
    :cond_1c
    move v7, v3

    :goto_1d
    if-ge v7, v4, :cond_35

    .line 564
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

    .line 563
    :cond_32
    add-int/lit8 v7, v7, 0x1

    goto :goto_1d

    .line 560
    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 566
    :cond_38
    const/4 v4, 0x2

    const/4 v7, 0x1

    aput v7, p4, v4

    .line 567
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_43

    return-wide v5

    .line 568
    :cond_43
    nop

    .line 569
    nop

    .line 570
    move v4, v3

    move v8, v4

    move-wide v9, v5

    :goto_48
    if-ge v4, v0, :cond_74

    .line 571
    nop

    .line 572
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

    .line 573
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

    .line 570
    :cond_71
    :goto_71
    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 575
    :cond_74
    aput v8, p4, v1

    .line 576
    if-ne v8, v7, :cond_79

    move-wide v5, v9

    :cond_79
    return-wide v5
.end method

.method private static albumField(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 590
    instance-of v0, p0, Lorg/json/JSONObject;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 591
    :cond_7
    check-cast p0, Lorg/json/JSONObject;

    const-string v0, "name"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 592
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_19

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_19
    return-object v1
.end method

.method private static boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 398
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 399
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_11

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-gt p1, p2, :cond_11

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    return-object p0
.end method

.method private static businessFailure(I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    .registers 8

    .line 133
    const/16 v0, 0x1ad

    if-eq p0, v0, :cond_15

    const/16 v0, 0x1f7

    if-ne p0, v0, :cond_a

    move v4, p0

    goto :goto_16

    .line 137
    :cond_a
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x5

    move v4, p0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    return-object v1

    .line 133
    :cond_15
    move v4, p0

    .line 134
    :goto_16
    const-wide/32 v0, 0xea60

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->extendServiceCooldown(J)V

    .line 135
    const/4 p0, 0x0

    invoke-static {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    return-object p0
.end method

.method private static candidateAlbum(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6

    .line 581
    const-string v0, "album"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "al"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    .line 582
    const-string v4, ""

    if-nez v1, :cond_13

    if-nez v3, :cond_13

    return-object v4

    .line 583
    :cond_13
    if-eqz v1, :cond_1e

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumField(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    :cond_1e
    move-object v0, v4

    .line 584
    :goto_1f
    if-eqz v3, :cond_2a

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumField(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2b

    :cond_2a
    move-object p0, v4

    .line 585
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

    .line 586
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

    .line 471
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

    .line 472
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

    .line 473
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

    .line 474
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

    .line 471
    :goto_6a
    return p0
.end method

.method private static declared-synchronized extendLrclibCooldown(J)V
    .registers 9

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    monitor-enter v0

    .line 110
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 111
    const-wide v3, 0x7fffffffffffffffL

    sub-long v5, v3, v1

    cmp-long v5, p0, v5

    if-lez v5, :cond_19

    goto :goto_1b

    :cond_19
    add-long v3, v1, p0

    .line 112
    :goto_1b
    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    cmp-long p0, v3, p0

    if-lez p0, :cond_23

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_25

    .line 113
    :cond_23
    monitor-exit v0

    return-void

    .line 109
    :catchall_25
    move-exception p0

    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw p0
.end method

.method private static declared-synchronized extendServiceCooldown(J)V
    .registers 9

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    monitor-enter v0

    .line 104
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 105
    const-wide v3, 0x7fffffffffffffffL

    sub-long v5, v3, v1

    cmp-long v5, p0, v5

    if-lez v5, :cond_19

    goto :goto_1b

    :cond_19
    add-long v3, v1, p0

    .line 106
    :goto_1b
    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long p0, v3, p0

    if-lez p0, :cond_23

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_25

    .line 107
    :cond_23
    monitor-exit v0

    return-void

    .line 103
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

    .line 448
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    if-eqz v0, :cond_9

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;->diagnosticReason:I

    return p0

    .line 449
    :cond_9
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v1, 0x16

    const/16 v2, 0x2c

    const/16 v3, 0xe

    if-eqz v0, :cond_26

    .line 450
    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    packed-switch p0, :pswitch_data_80

    .line 456
    return v1

    .line 455
    :pswitch_1b
    const/16 p0, 0x2e

    return p0

    .line 454
    :pswitch_1e
    const/16 p0, 0x2d

    return p0

    .line 453
    :pswitch_21
    return v2

    .line 452
    :pswitch_22
    const/16 p0, 0x2b

    return p0

    .line 451
    :pswitch_25
    return v3

    .line 459
    :cond_26
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    const/4 v4, 0x2

    if-eqz v0, :cond_2c

    return v4

    .line 460
    :cond_2c
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 461
    const-string v0, "candidate_mismatch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7c

    const-string v0, "search_empty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    goto :goto_7c

    .line 462
    :cond_41
    const-string v0, "ambiguous_candidate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    const/16 p0, 0x15

    return p0

    .line 463
    :cond_4c
    const-string v0, "no_lyrics"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    return v3

    .line 464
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

    .line 465
    :cond_66
    const-string v0, "deadline"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6f

    return v4

    .line 466
    :cond_6f
    const-string v0, "cancelled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7a

    const/16 p0, 0x10

    return p0

    .line 467
    :cond_7a
    return v1

    .line 464
    :cond_7b
    :goto_7b
    return v2

    .line 461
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

.method private fetchLrclib(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 229
    const-string v0, "UTF-8"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 230
    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_72

    .line 233
    :try_start_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/api/search?track_name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&artist_name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    .line 234
    invoke-static {v2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_35
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_c .. :try_end_35} :catch_66

    .line 235
    nop

    .line 236
    move-wide/from16 v9, p4

    invoke-static {p2, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->waitForLrclibSlot(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)V

    .line 239
    :try_start_3b
    const-string v1, "https://lrclib.net"

    const-string v2, "lrclib.net"

    const-string v4, "HozonMultiWindow/1.3.1 (Android; https://gitee.com/cat-fishing-fish/zq-muwin)"

    const/high16 v7, 0x100000

    const/4 v11, 0x1

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v8, p2

    invoke-static/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JZ)Ljava/lang/String;

    move-result-object p2
    :try_end_4b
    .catchall {:try_start_3b .. :try_end_4b} :catchall_60

    .line 241
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->releaseLrclibSlot()V

    .line 242
    :try_start_4e
    invoke-static {p2, p1, p3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->matchLrclib(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object p1
    :try_end_52
    .catch Lorg/json/JSONException; {:try_start_4e .. :try_end_52} :catch_53

    return-object p1

    .line 243
    :catch_53
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/16 v2, 0xc8

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 241
    :catchall_60
    move-exception v0

    move-object p1, v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->releaseLrclibSlot()V

    throw p1

    .line 235
    :catch_66
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 230
    :cond_72
    const/4 p1, 0x0

    invoke-static {p1, p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p1

    throw p1
.end method

.method private fetchNetease(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-wide/from16 v3, p4

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->searchShape(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)[I

    move-result-object v5

    .line 182
    :try_start_c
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

    .line 183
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

    invoke-static {v6, v7, v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v6
    :try_end_46
    .catchall {:try_start_c .. :try_end_46} :catchall_111

    .line 186
    :try_start_46
    invoke-static {v6, v0, v5, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->match(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;[ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)J

    move-result-wide v6
    :try_end_4a
    .catch Lorg/json/JSONException; {:try_start_46 .. :try_end_4a} :catch_104
    .catchall {:try_start_46 .. :try_end_4a} :catchall_111

    .line 187
    nop

    .line 188
    nop

    .line 189
    nop

    .line 190
    const/4 v8, 0x0

    const/4 v0, 0x0

    move-object v9, v0

    move-object v10, v9

    move v11, v8

    :goto_52
    const/4 v12, 0x2

    if-ge v11, v12, :cond_e5

    .line 191
    :try_start_55
    invoke-virtual {v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_111

    .line 193
    if-nez v11, :cond_7a

    .line 194
    :try_start_5a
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

    invoke-static {v12, v13, v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v12

    goto :goto_7e

    .line 196
    :cond_7a
    invoke-static {v6, v7, v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->postLyric(JLcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v12

    .line 197
    :goto_7e
    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lyric(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    move-result-object v12

    .line 198
    invoke-virtual {v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 199
    iget-boolean v13, v12, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->timed:Z

    if-eqz v13, :cond_94

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v12, v12, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->text:Ljava/lang/String;

    invoke-direct {v0, v12, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_90} :catch_a4
    .catchall {:try_start_5a .. :try_end_90} :catchall_111

    .line 224
    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 199
    return-object v0

    .line 200
    :cond_94
    if-nez v9, :cond_98

    :try_start_96
    iget-object v9, v12, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->text:Ljava/lang/String;

    .line 201
    :cond_98
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    sget-wide v14, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J
    :try_end_9e
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_9e} :catch_a4
    .catchall {:try_start_96 .. :try_end_9e} :catchall_111

    cmp-long v12, v12, v14

    if-gez v12, :cond_a3

    goto :goto_e5

    .line 216
    :cond_a3
    goto :goto_e0

    .line 202
    :catch_a4
    move-exception v0

    .line 204
    :try_start_a5
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->terminal(Ljava/io/IOException;)Z

    move-result v12

    if-nez v12, :cond_e4

    .line 205
    invoke-virtual {v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 206
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v12

    if-eqz v12, :cond_bf

    .line 207
    if-eqz v9, :cond_be

    invoke-static {v9, v6, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_ba
    .catchall {:try_start_a5 .. :try_end_ba} :catchall_111

    .line 224
    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 207
    return-object v0

    .line 208
    :cond_be
    :try_start_be
    throw v0

    .line 210
    :cond_bf
    nop

    .line 211
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isTransportFailure(Ljava/lang/Exception;)Z

    move-result v12

    if-eqz v12, :cond_c7

    move-object v10, v0

    .line 212
    :cond_c7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    sget-wide v14, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v12, v12, v14

    if-gez v12, :cond_e0

    .line 213
    if-eqz v9, :cond_db

    invoke-static {v9, v6, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_d7
    .catchall {:try_start_be .. :try_end_d7} :catchall_111

    .line 224
    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 213
    return-object v0

    .line 214
    :cond_db
    :try_start_db
    invoke-static {v8, v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object v0

    throw v0

    .line 190
    :cond_e0
    :goto_e0
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_52

    .line 204
    :cond_e4
    throw v0

    .line 218
    :cond_e5
    :goto_e5
    invoke-virtual {v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 219
    if-eqz v9, :cond_f2

    invoke-static {v9, v6, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_ee
    .catchall {:try_start_db .. :try_end_ee} :catchall_111

    .line 224
    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 219
    return-object v0

    .line 221
    :cond_f2
    if-nez v10, :cond_103

    .line 222
    if-eqz v0, :cond_f7

    :try_start_f6
    throw v0

    .line 223
    :cond_f7
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v7, 0x4

    const/16 v8, 0xc8

    invoke-direct/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v6

    .line 221
    :cond_103
    throw v10

    .line 187
    :catch_104
    move-exception v0

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v7, 0x4

    const/16 v8, 0xc8

    invoke-direct/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v6
    :try_end_111
    .catchall {:try_start_f6 .. :try_end_111} :catchall_111

    .line 224
    :catchall_111
    move-exception v0

    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    throw v0
.end method

.method private static get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 674
    const/4 v5, 0x0

    const/4 v10, 0x0

    const-string v0, "https://music.163.com"

    const-string v1, "music.163.com"

    const-string v2, "https://music.163.com"

    const-string v3, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36"

    move-object v4, p0

    move v6, p1

    move-object v7, p2

    move-wide v8, p3

    invoke-static/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isServiceFailure(Ljava/lang/Exception;)Z
    .registers 2

    .line 94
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

    .line 99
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

.method private static jitteredRetryDelay(J)J
    .registers 8

    .line 116
    const-wide/16 v0, 0x3

    div-long v0, p0, v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 117
    cmp-long v2, v0, v2

    if-nez v2, :cond_f

    return-wide p0

    .line 118
    :cond_f
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    long-to-double v0, v0

    mul-double/2addr v2, v0

    double-to-long v0, v2

    .line 119
    const-wide v2, 0x7fffffffffffffffL

    sub-long v4, v2, v0

    cmp-long v4, p0, v4

    if-lez v4, :cond_25

    goto :goto_27

    :cond_25
    add-long v2, p0, v0

    :goto_27
    return-wide v2
.end method

.method private static lrclibServiceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    .registers 12

    .line 128
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 129
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v5, 0x6

    move v6, p0

    move v7, p1

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    return-object v4
.end method

.method private static lyric(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 419
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 420
    const-string p0, "code"

    const/16 v1, 0xc8

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 421
    if-eqz v5, :cond_17

    if-ne v5, v1, :cond_12

    goto :goto_17

    :cond_12
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->businessFailure(I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    throw p0

    .line 422
    :cond_17
    :goto_17
    const-string p0, "nolyric"

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_7b

    .line 424
    const-string p0, "uncollected"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_70

    .line 426
    const-string p0, "lrc"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lyricField(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 427
    if-nez p0, :cond_32

    const/4 v2, 0x0

    goto :goto_36

    :cond_32
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v2

    .line 428
    :goto_36
    const/4 v3, 0x1

    if-eqz v2, :cond_45

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v4

    if-nez v4, :cond_45

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    invoke-direct {v0, p0, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;-><init>(Ljava/lang/String;Z)V

    return-object v0

    .line 429
    :cond_45
    const-string v4, "yrc"

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lyricField(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->yrcToLrc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 430
    if-eqz v0, :cond_5d

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v4

    if-eqz v4, :cond_5d

    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    invoke-direct {p0, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;-><init>(Ljava/lang/String;Z)V

    return-object p0

    .line 431
    :cond_5d
    if-eqz v2, :cond_65

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;-><init>(Ljava/lang/String;Z)V

    return-object v0

    .line 432
    :cond_65
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v4, 0xc8

    const-wide/16 v6, 0x0

    const/4 v3, 0x4

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2

    .line 425
    :cond_70
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v4, 0xc8

    const-wide/16 v6, 0x0

    const/4 v3, 0x3

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2

    .line 423
    :cond_7b
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v4, 0xc8

    const-wide/16 v6, 0x0

    const/4 v3, 0x2

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2
    :try_end_86
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_86} :catch_86

    .line 433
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

    .line 437
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 438
    const/4 p1, 0x0

    if-nez p0, :cond_9

    move-object p0, p1

    goto :goto_f

    :cond_9
    const-string v0, "lyric"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 439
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

    .line 479
    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const-string v0, "name"

    const-string v3, ""

    new-instance v4, Lorg/json/JSONObject;

    move-object/from16 v5, p0

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 480
    const-string v5, "code"

    const/16 v6, 0xc8

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 481
    if-ne v5, v6, :cond_2c4

    .line 482
    const-string v5, "result"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 483
    if-nez v4, :cond_23

    const/4 v4, 0x0

    goto :goto_29

    :cond_23
    const-string v5, "songs"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 484
    :goto_29
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 485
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

    .line 487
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

    .line 488
    if-eqz v4, :cond_29f

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-eqz v13, :cond_29f

    .line 492
    nop

    .line 493
    new-array v13, v10, [J

    .line 494
    new-array v14, v10, [Lorg/json/JSONObject;

    .line 495
    nop

    .line 496
    nop

    .line 497
    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v15}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 p0, v7

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_73
    .catchall {:try_start_4a .. :try_end_73} :catchall_2b1

    .line 498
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

    .line 499
    const/16 v11, 0xd

    :try_start_97
    aget v12, p2, v11

    add-int/lit8 v12, v12, 0x1

    aput v12, p2, v11

    .line 500
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 501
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

    .line 502
    :cond_c1
    const/16 v12, 0xe

    aget v24, p2, v12

    add-int/lit8 v24, v24, 0x1

    aput v24, p2, v12

    .line 503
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

    .line 504
    const-string v10, "artists"

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 505
    if-nez v10, :cond_f5

    const-string v10, "ar"

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 506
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

    .line 507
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

    .line 508
    :cond_11c
    const/16 v12, 0xf

    aget v14, p2, v12

    add-int/lit8 v14, v14, 0x1

    aput v14, p2, v12

    .line 509
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 510
    nop

    .line 511
    move/from16 v14, p0

    move/from16 v24, v14

    :goto_12e
    move/from16 v36, v13

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v14, v13, :cond_16c

    .line 512
    invoke-virtual {v10, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 513
    if-nez v13, :cond_13e

    move-object v13, v3

    goto :goto_142

    :cond_13e
    invoke-virtual {v13, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 514
    :goto_142
    move-object/from16 v37, v0

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v0

    move-object/from16 v38, v3

    const/16 v3, 0x200

    if-gt v0, v3, :cond_164

    .line 515
    invoke-static {v13}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 516
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int v24, v24, v3

    .line 517
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 511
    add-int/lit8 v14, v14, 0x1

    move/from16 v13, v36

    move-object/from16 v0, v37

    move-object/from16 v3, v38

    goto :goto_12e

    .line 514
    :cond_164
    new-instance v0, Ljava/io/IOException;

    const-string v3, "artist_bound"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 519
    :cond_16c
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    invoke-virtual {v7, v12}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    or-int v0, v24, v0

    .line 520
    iget-wide v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    .line 521
    if-nez v0, :cond_184

    move/from16 v24, v21

    move/from16 v25, v24

    goto :goto_1d5

    .line 522
    :cond_184
    aget v0, p2, v36

    add-int/lit8 v0, v0, 0x1

    aput v0, p2, v36

    .line 523
    const-wide/16 v12, 0x1f40

    cmp-long v0, v3, v12

    if-lez v0, :cond_197

    move/from16 v24, v21

    move/from16 v25, v24

    move/from16 v26, v25

    goto :goto_1d5

    .line 524
    :cond_197
    const/16 v0, 0x11

    aget v5, p2, v0

    add-int/lit8 v5, v5, 0x1

    aput v5, p2, v0

    .line 525
    cmp-long v0, v3, v18

    if-gez v0, :cond_1a9

    move/from16 v9, p0

    move-wide/from16 v18, v3

    move-wide/from16 v22, v31

    .line 526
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

    .line 507
    :cond_1bb
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    goto :goto_1c4

    .line 506
    :cond_1c0
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    .line 498
    :goto_1c4
    move/from16 v24, v21

    goto :goto_1d5

    .line 501
    :cond_1c7
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    .line 498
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

    .line 550
    :catchall_1e7
    move-exception v0

    move-object/from16 v29, v4

    goto/16 :goto_2b4

    .line 528
    :cond_1ec
    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    .line 529
    move/from16 v0, p0

    move v3, v0

    :goto_1f9
    if-ge v0, v9, :cond_21f

    .line 530
    nop

    .line 531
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

    .line 550
    :catchall_212
    move-exception v0

    move-object v3, v0

    move-object/from16 v4, v29

    goto/16 :goto_2b5

    .line 532
    :cond_218
    if-nez v5, :cond_21c

    add-int/lit8 v3, v3, 0x1

    .line 529
    :cond_21c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f9

    .line 534
    :cond_21f
    :try_start_21f
    aput v3, v6, p0
    :try_end_221
    .catchall {:try_start_21f .. :try_end_221} :catchall_29b

    .line 535
    move/from16 v0, v21

    if-le v3, v0, :cond_227

    const/4 v0, 0x1

    goto :goto_229

    :cond_227
    move/from16 v0, p0

    .line 536
    :goto_229
    if-eqz v0, :cond_247

    .line 537
    :try_start_22b
    aput v33, v6, v16

    .line 538
    move-object/from16 v3, v30

    move-object/from16 v4, v34

    move-object/from16 v5, v35

    invoke-static {v5, v4, v9, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumChoice([Lorg/json/JSONObject;[JILjava/lang/String;[I)J

    move-result-wide v3

    .line 539
    const-wide/16 v27, 0x0

    cmp-long v5, v3, v27

    if-lez v5, :cond_244

    aput v20, v6, v16

    move/from16 v7, p0

    move-wide/from16 v22, v3

    goto :goto_245

    :cond_244
    move v7, v0

    .line 540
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

    .line 541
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

    .line 542
    if-nez v3, :cond_27d

    :try_start_264
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "candidate_mismatch"

    .line 543
    if-eqz v24, :cond_277

    .line 544
    if-eqz v25, :cond_274

    .line 545
    if-nez v26, :cond_271

    const/16 v4, 0x20

    goto :goto_279

    .line 546
    :cond_271
    const/16 v4, 0x21

    goto :goto_279

    .line 544
    :cond_274
    const/16 v4, 0x1f

    goto :goto_279

    .line 543
    :cond_277
    const/16 v4, 0x1e

    .line 546
    :goto_279
    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_27d
    .catchall {:try_start_264 .. :try_end_27d} :catchall_212

    .line 547
    :cond_27d
    if-nez v0, :cond_291

    .line 548
    nop

    .line 550
    :try_start_280
    aget v0, p2, v17

    move-object/from16 v4, v29

    invoke-static {v2, v4, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lorg/json/JSONArray;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    :try_end_287
    .catchall {:try_start_280 .. :try_end_287} :catchall_288

    goto :goto_289

    .line 551
    :catchall_288
    move-exception v0

    :goto_289
    nop

    .line 552
    :try_start_28a
    invoke-static {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->albumTie(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    :try_end_28d
    .catchall {:try_start_28a .. :try_end_28d} :catchall_28e

    .line 553
    :goto_28d
    goto :goto_290

    :catchall_28e
    move-exception v0

    goto :goto_28d

    .line 548
    :goto_290
    return-wide v22

    .line 547
    :cond_291
    move-object/from16 v4, v29

    :try_start_293
    new-instance v0, Ljava/io/IOException;

    const-string v3, "ambiguous_candidate"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 550
    :catchall_29b
    move-exception v0

    move-object/from16 v4, v29

    goto :goto_2b4

    .line 488
    :cond_29f
    const/16 v17, 0x12

    .line 489
    const/16 v21, 0x1

    aput v21, p2, v17

    .line 490
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "search_empty"

    const/16 v5, 0x1d

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_2af
    .catchall {:try_start_293 .. :try_end_2af} :catchall_2af

    .line 550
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

    .line 551
    :catchall_2bb
    move-exception v0

    :goto_2bc
    nop

    .line 552
    :try_start_2bd
    invoke-static {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->albumTie(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    :try_end_2c0
    .catchall {:try_start_2bd .. :try_end_2c0} :catchall_2c1

    .line 553
    :goto_2c0
    goto :goto_2c3

    :catchall_2c1
    move-exception v0

    goto :goto_2c0

    .line 554
    :goto_2c3
    throw v3

    .line 481
    :cond_2c4
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->businessFailure(I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object v0

    throw v0
.end method

.method private static matchLrclib(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 310
    move-object/from16 v0, p1

    new-instance v1, Lorg/json/JSONArray;

    move-object/from16 v2, p0

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 311
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-eqz v2, :cond_273

    .line 312
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 313
    iget-object v4, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 314
    const/16 v5, 0x14

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 315
    new-array v6, v5, [Lorg/json/JSONObject;

    .line 316
    new-array v7, v5, [J

    .line 317
    nop

    .line 318
    nop

    .line 319
    nop

    .line 320
    nop

    .line 321
    const-wide v9, 0x7fffffffffffffffL

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_41
    const/16 v18, 0x0

    const-string v8, "plainLyrics"

    move-object/from16 v19, v6

    const-string v6, "syncedLyrics"

    move-wide/from16 v20, v9

    const/16 v9, 0x200

    if-ge v11, v5, :cond_154

    .line 322
    invoke-virtual {v1, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 323
    if-nez v10, :cond_5b

    move-object/from16 v26, v1

    move-object/from16 v27, v2

    goto/16 :goto_148

    .line 324
    :cond_5b
    move-object/from16 v26, v1

    const-string v1, "trackName"

    invoke-static {v10, v1, v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 325
    if-eqz v1, :cond_146

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_73

    move-object/from16 v27, v2

    goto/16 :goto_148

    .line 326
    :cond_73
    nop

    .line 327
    const-string v1, "artistName"

    invoke-static {v10, v1, v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 328
    if-nez v1, :cond_83

    move-object/from16 v27, v2

    move-wide/from16 v9, v20

    const/4 v13, 0x1

    goto/16 :goto_14a

    .line 329
    :cond_83
    nop

    .line 330
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_97

    move-object/from16 v27, v2

    move-wide/from16 v9, v20

    const/4 v13, 0x1

    const/16 v17, 0x1

    goto/16 :goto_14a

    .line 331
    :cond_97
    nop

    .line 332
    const-string v1, "id"

    const-wide/16 v13, 0x0

    invoke-virtual {v10, v1, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v22

    .line 333
    const-string v1, "duration"

    move-wide/from16 v27, v13

    const-wide/high16 v13, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v10, v1, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    .line 334
    cmp-long v1, v22, v27

    if-lez v1, :cond_13d

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_13d

    invoke-static {v13, v14}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v1

    if-nez v1, :cond_13d

    const-wide/16 v27, 0x0

    cmpg-double v1, v13, v27

    if-lez v1, :cond_13d

    const-wide v27, 0x4140624dd2d0e560L    # 2147483.647

    cmpl-double v1, v13, v27

    if-lez v1, :cond_cd

    .line 335
    move-object/from16 v27, v2

    goto/16 :goto_13f

    .line 336
    :cond_cd
    const-wide v27, 0x408f400000000000L    # 1000.0

    mul-double v13, v13, v27

    invoke-static {v13, v14}, Ljava/lang/Math;->round(D)J

    move-result-wide v13

    .line 337
    move-object/from16 v27, v2

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long v1, v13, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    const-wide/16 v28, 0x1f40

    cmp-long v1, v1, v28

    if-lez v1, :cond_e9

    goto :goto_13f

    .line 338
    :cond_e9
    nop

    .line 339
    const/high16 v1, 0x10000

    invoke-static {v10, v6, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 340
    invoke-static {v10, v8, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 341
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->usableLyrics(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_fd

    move-object/from16 v18, v2

    goto :goto_105

    :cond_fd
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->usableLyrics(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_105

    move-object/from16 v18, v1

    .line 342
    :cond_105
    :goto_105
    if-nez v18, :cond_10f

    move-wide/from16 v9, v20

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v17, 0x1

    goto :goto_14a

    .line 343
    :cond_10f
    nop

    .line 344
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v13, v1

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    .line 345
    cmp-long v6, v1, v20

    if-gez v6, :cond_11e

    move-wide/from16 v20, v1

    const/4 v12, 0x0

    .line 346
    :cond_11e
    cmp-long v1, v1, v20

    if-nez v1, :cond_135

    if-ge v12, v5, :cond_135

    .line 347
    aput-object v10, v19, v12

    add-int/lit8 v1, v12, 0x1

    aput-wide v22, v7, v12

    move v12, v1

    move-wide/from16 v9, v20

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x1

    const/16 v17, 0x1

    goto :goto_14a

    .line 321
    :cond_135
    move-wide/from16 v9, v20

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x1

    goto :goto_143

    .line 334
    :cond_13d
    move-object/from16 v27, v2

    .line 321
    :goto_13f
    move-wide/from16 v9, v20

    const/4 v13, 0x1

    const/4 v14, 0x1

    :goto_143
    const/16 v17, 0x1

    goto :goto_14a

    .line 325
    :cond_146
    move-object/from16 v27, v2

    .line 321
    :goto_148
    move-wide/from16 v9, v20

    :goto_14a
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v6, v19

    move-object/from16 v1, v26

    move-object/from16 v2, v27

    goto/16 :goto_41

    .line 350
    :cond_154
    if-nez v12, :cond_186

    .line 351
    if-eqz v13, :cond_16d

    if-eqz v14, :cond_16d

    if-eqz v15, :cond_16d

    if-eqz v16, :cond_15f

    goto :goto_16d

    .line 352
    :cond_15f
    new-instance v20, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v21, 0x2

    const/16 v22, 0xc8

    invoke-direct/range {v20 .. v25}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v20

    .line 353
    :cond_16d
    :goto_16d
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    if-eqz v13, :cond_17e

    .line 354
    if-eqz v17, :cond_17b

    .line 355
    if-nez v14, :cond_178

    const/16 v1, 0x20

    goto :goto_180

    .line 356
    :cond_178
    const/16 v1, 0x21

    goto :goto_180

    .line 354
    :cond_17b
    const/16 v1, 0x1f

    goto :goto_180

    .line 353
    :cond_17e
    const/16 v1, 0x1e

    .line 356
    :goto_180
    const-string v2, "candidate_mismatch"

    invoke-direct {v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0

    .line 358
    :cond_186
    nop

    .line 359
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_189
    if-ge v0, v12, :cond_1a6

    .line 360
    nop

    .line 361
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_18e
    if-ge v2, v0, :cond_19f

    aget-wide v10, v7, v2

    aget-wide v13, v7, v0

    cmp-long v5, v10, v13

    if-nez v5, :cond_19a

    const/4 v5, 0x1

    goto :goto_19b

    :cond_19a
    const/4 v5, 0x0

    :goto_19b
    or-int/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_18e

    .line 362
    :cond_19f
    if-nez v3, :cond_1a3

    add-int/lit8 v1, v1, 0x1

    .line 359
    :cond_1a3
    add-int/lit8 v0, v0, 0x1

    goto :goto_189

    .line 364
    :cond_1a6
    nop

    .line 365
    const/4 v0, -0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1bb

    .line 366
    const/4 v1, 0x0

    :goto_1ac
    if-ge v1, v12, :cond_216

    aget-wide v2, v7, v1

    const-wide/16 v22, 0x0

    cmp-long v2, v2, v22

    if-lez v2, :cond_1b8

    move v0, v1

    goto :goto_216

    :cond_1b8
    add-int/lit8 v1, v1, 0x1

    goto :goto_1ac

    .line 368
    :cond_1bb
    new-array v1, v12, [Ljava/lang/String;

    .line 369
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/16 v25, 0x1

    .line 370
    xor-int/lit8 v2, v2, 0x1

    const/4 v3, 0x0

    :goto_1c6
    if-ge v3, v12, :cond_1e4

    .line 371
    aget-object v5, v19, v3

    const-string v10, "albumName"

    invoke-static {v5, v10, v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3

    .line 372
    aget-object v5, v1, v3

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/16 v25, 0x1

    xor-int/lit8 v5, v5, 0x1

    and-int/2addr v2, v5

    .line 370
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c6

    .line 374
    :cond_1e4
    if-eqz v2, :cond_216

    .line 375
    nop

    .line 376
    move v5, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1ea
    if-ge v2, v12, :cond_211

    .line 377
    aget-object v9, v1, v2

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1f5

    goto :goto_20e

    .line 378
    :cond_1f5
    nop

    .line 379
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_1f8
    if-ge v9, v2, :cond_209

    aget-wide v13, v7, v9

    aget-wide v15, v7, v2

    cmp-long v11, v13, v15

    if-nez v11, :cond_204

    const/4 v11, 0x1

    goto :goto_205

    :cond_204
    const/4 v11, 0x0

    :goto_205
    or-int/2addr v10, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_1f8

    .line 380
    :cond_209
    if-nez v10, :cond_20e

    add-int/lit8 v3, v3, 0x1

    move v5, v2

    .line 376
    :cond_20e
    :goto_20e
    add-int/lit8 v2, v2, 0x1

    goto :goto_1ea

    .line 382
    :cond_211
    const/4 v2, 0x1

    if-eq v3, v2, :cond_215

    goto :goto_216

    :cond_215
    move v0, v5

    .line 385
    :cond_216
    :goto_216
    if-ltz v0, :cond_26b

    .line 386
    aget-object v1, v19, v0

    .line 387
    const/high16 v2, 0x10000

    invoke-static {v1, v6, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 388
    invoke-static {v1, v8, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 389
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->usableLyrics(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_22c

    move-object v1, v3

    goto :goto_235

    :cond_22c
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->usableLyrics(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_233

    goto :goto_235

    :cond_233
    move-object/from16 v1, v18

    .line 390
    :goto_235
    if-eqz v1, :cond_25f

    .line 391
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v2

    .line 392
    if-eqz v2, :cond_253

    .line 393
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v2

    if-eqz v2, :cond_24b

    const/4 v2, 0x7

    const/16 v3, 0x2f

    move-object/from16 v4, p2

    invoke-static {v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 394
    :cond_24b
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    aget-wide v3, v7, v0

    invoke-direct {v2, v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V

    return-object v2

    .line 392
    :cond_253
    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v6, 0x4

    const/16 v7, 0xc8

    invoke-direct/range {v5 .. v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v5

    .line 390
    :cond_25f
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v7, 0x2

    const/16 v8, 0xc8

    invoke-direct/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v6

    .line 385
    :cond_26b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ambiguous_candidate"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 311
    :cond_273
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v1, "search_empty"

    const/16 v2, 0x1d

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 622
    const-string v0, ""

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-le v1, v2, :cond_d

    goto :goto_20

    .line 623
    :cond_d
    sget-object v1, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 624
    const-string v1, "[\\p{Z}\\s\\p{Punct}\u3001\uff0c\uff1b]+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 623
    return-object p0

    .line 622
    :cond_20
    :goto_20
    return-object v0
.end method

.method private static normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 597
    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-le v0, v1, :cond_11

    goto :goto_2a

    .line 598
    :cond_11
    sget-object v0, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 599
    const-string v0, "[\\p{Z}\\s]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 598
    return-object p0

    .line 597
    :cond_2a
    :goto_2a
    const-string p0, ""

    return-object p0
.end method

.method private static plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 6

    .line 407
    const/4 v0, 0x7

    const/16 v1, 0x2f

    invoke-static {v0, v1, p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 408
    new-instance p3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    invoke-direct {p3, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V

    return-object p3
.end method

.method private static postLyric(JLcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 680
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 681
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_38

    .line 683
    :try_start_d
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->form(J)Ljava/lang/String;

    move-result-object p0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_11} :catch_2c

    .line 684
    nop

    .line 685
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 687
    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 685
    const-string v0, "https://music.163.com"

    const-string v1, "music.163.com"

    const-string v2, "https://music.163.com"

    const-string v3, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36"

    const-string v4, "/weapi/song/lyric"

    const/high16 v6, 0x60000

    const/4 v10, 0x0

    move-object v7, p2

    move-wide v8, p3

    invoke-static/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JZ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 684
    :catch_2c
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 681
    :cond_38
    const/4 p0, 0x0

    invoke-static {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    throw p0
.end method

.method private static preferredFailure(Ljava/io/IOException;Ljava/io/IOException;)Ljava/io/IOException;
    .registers 4

    .line 259
    if-nez p0, :cond_c

    if-nez p1, :cond_b

    new-instance p1, Ljava/io/IOException;

    const-string p0, "no_lyrics"

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :cond_b
    return-object p1

    .line 260
    :cond_c
    if-nez p1, :cond_f

    return-object p0

    .line 262
    :cond_f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v0

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v1

    if-eq v0, v1, :cond_21

    .line 263
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_20

    move-object p0, p1

    :cond_20
    return-object p0

    .line 265
    :cond_21
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryable(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_28

    return-object p0

    .line 266
    :cond_28
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryable(Ljava/io/IOException;)Z

    move-result p0

    if-eqz p0, :cond_2f

    return-object p1

    .line 267
    :cond_2f
    return-object p1
.end method

.method private static releaseLrclibSlot()V
    .registers 2

    .line 302
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 303
    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibRequestActive:Z

    .line 304
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 305
    monitor-exit v0

    .line 306
    return-void

    .line 305
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_d

    throw v1
.end method

.method private static request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JZ)Ljava/lang/String;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 694
    move-object/from16 v0, p2

    move-object/from16 v1, p5

    move/from16 v2, p6

    move-object/from16 v3, p7

    move-wide/from16 v4, p8

    const-string v6, ""

    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 695
    const/4 v7, 0x0

    if-eqz p10, :cond_1d

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    cmp-long v8, v8, v10

    if-gez v8, :cond_33

    goto :goto_27

    .line 696
    :cond_1d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v8, v8, v10

    if-gez v8, :cond_33

    .line 697
    :goto_27
    if-eqz p10, :cond_2e

    invoke-static {v7, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    goto :goto_32

    :cond_2e
    invoke-static {v7, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    :goto_32
    throw p0

    .line 698
    :cond_33
    new-instance v8, Ljava/net/URL;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move-object/from16 v9, p4

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v8, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 699
    const-string p0, "https"

    invoke-virtual {v8}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_22c

    invoke-virtual {v8}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_22c

    .line 700
    invoke-virtual {v8}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_22c

    .line 701
    invoke-virtual {v8}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 702
    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attach(Ljava/net/HttpURLConnection;)Z

    move-result v8

    if-eqz v8, :cond_221

    .line 703
    nop

    .line 705
    const/16 v8, 0xbb8

    :try_start_76
    invoke-static {v4, v5, v8, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v8

    invoke-virtual {p0, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 706
    const/16 v8, 0xfa0

    invoke-static {v4, v5, v8, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v9

    invoke-virtual {p0, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 707
    invoke-virtual {p0, v7}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 708
    invoke-virtual {p0, v7}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 709
    if-nez v1, :cond_91

    const-string v9, "GET"

    goto :goto_93

    :cond_91
    const-string v9, "POST"

    :goto_93
    invoke-virtual {p0, v9}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 710
    if-eqz v0, :cond_9d

    const-string v9, "Referer"

    invoke-virtual {p0, v9, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 711
    :cond_9d
    const-string v0, "User-Agent"

    move-object/from16 v9, p3

    invoke-virtual {p0, v0, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 712
    const-string v0, "Accept-Encoding"

    const-string v9, "identity"

    invoke-virtual {p0, v0, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 713
    if-nez p10, :cond_b7

    .line 714
    const-string v0, "Cookie"

    invoke-virtual {p0, v0, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 715
    const-string v0, "Authorization"

    invoke-virtual {p0, v0, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 717
    :cond_b7
    const/4 v0, 0x1

    if-eqz v1, :cond_e8

    .line 718
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 719
    array-length v6, v1

    invoke-virtual {p0, v6}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 720
    const-string v6, "Content-Type"

    const-string v9, "application/x-www-form-urlencoded; charset=UTF-8"

    invoke-virtual {p0, v6, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 721
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 722
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6
    :try_end_cf
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_cf} :catch_1f3
    .catchall {:try_start_76 .. :try_end_cf} :catchall_1f1

    .line 723
    :try_start_cf
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    invoke-virtual {v6, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_d5
    .catchall {:try_start_cf .. :try_end_d5} :catchall_db

    .line 724
    if-eqz v6, :cond_e8

    :try_start_d7
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_da
    .catch Ljava/io/IOException; {:try_start_d7 .. :try_end_da} :catch_1f3
    .catchall {:try_start_d7 .. :try_end_da} :catchall_1f1

    goto :goto_e8

    .line 722
    :catchall_db
    move-exception v0

    move-object v1, v0

    if-eqz v6, :cond_e7

    :try_start_df
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_e2
    .catchall {:try_start_df .. :try_end_e2} :catchall_e3

    goto :goto_e7

    :catchall_e3
    move-exception v0

    :try_start_e4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e7
    :goto_e7
    throw v1

    .line 726
    :cond_e8
    :goto_e8
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 727
    invoke-static {v4, v5, v8, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 728
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_f6
    .catch Ljava/io/IOException; {:try_start_e4 .. :try_end_f6} :catch_1f3
    .catchall {:try_start_e4 .. :try_end_f6} :catchall_1f1

    .line 729
    :try_start_f6
    const-string v6, "Retry-After"

    invoke-virtual {p0, v6}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryDelay(Ljava/lang/String;)J

    move-result-wide v9

    .line 730
    const/16 v6, 0x1ad

    const-wide/16 v11, 0x0

    const/16 v13, 0x1f7

    if-eq v1, v6, :cond_110

    if-eq v1, v13, :cond_110

    cmp-long v6, v9, v11

    if-lez v6, :cond_10f

    goto :goto_110

    :cond_10f
    move v0, v7

    .line 732
    :cond_110
    :goto_110
    if-eqz v0, :cond_12e

    .line 733
    cmp-long v6, v9, v11

    if-lez v6, :cond_117

    goto :goto_121

    .line 734
    :cond_117
    if-eqz p10, :cond_11e

    if-ne v1, v13, :cond_11e

    const-wide/16 v9, 0x3e8

    goto :goto_121

    :cond_11e
    const-wide/32 v9, 0xea60

    .line 735
    :goto_121
    if-eqz p10, :cond_12b

    invoke-static {v9, v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->jitteredRetryDelay(J)J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->extendLrclibCooldown(J)V

    goto :goto_12e

    :cond_12b
    invoke-static {v9, v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->extendServiceCooldown(J)V

    .line 737
    :cond_12e
    :goto_12e
    const/16 v6, 0xc8

    if-eq v1, v6, :cond_158

    .line 738
    if-eqz v0, :cond_140

    if-eqz p10, :cond_13b

    invoke-static {v1, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object v0

    goto :goto_13f

    :cond_13b
    invoke-static {v1, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object v0

    :goto_13f
    throw v0

    .line 739
    :cond_140
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    :try_end_142
    .catch Ljava/io/IOException; {:try_start_f6 .. :try_end_142} :catch_1ee
    .catchall {:try_start_f6 .. :try_end_142} :catchall_1f1

    const/4 v2, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    move-object p1, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move-wide/from16 p5, v6

    move/from16 p2, v8

    :try_start_14f
    invoke-direct/range {p1 .. p6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V
    :try_end_152
    .catch Ljava/io/IOException; {:try_start_14f .. :try_end_152} :catch_153
    .catchall {:try_start_14f .. :try_end_152} :catchall_1f1

    :try_start_152
    throw v0

    .line 760
    :catch_153
    move-exception v0

    move/from16 v1, p3

    goto/16 :goto_1ef

    .line 741
    :cond_158
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 742
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v9

    .line 743
    int-to-long v11, v2

    cmp-long v0, v9, v11

    if-gtz v0, :cond_1db

    .line 744
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_168
    .catch Ljava/io/IOException; {:try_start_152 .. :try_end_168} :catch_1ee
    .catchall {:try_start_152 .. :try_end_168} :catchall_1f1

    .line 745
    :try_start_168
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    const/16 v0, 0x2000

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {v9, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_173
    .catchall {:try_start_168 .. :try_end_173} :catchall_1ce

    .line 746
    const/16 v0, 0x1000

    :try_start_175
    new-array v0, v0, [B

    .line 747
    move v10, v7

    .line 749
    :goto_178
    invoke-static {v4, v5, v8, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v11

    invoke-virtual {p0, v11}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 750
    invoke-virtual {v6, v0}, Ljava/io/InputStream;->read([B)I

    move-result v11

    .line 751
    if-gez v11, :cond_1a2

    .line 757
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 758
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v2, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_193
    .catchall {:try_start_175 .. :try_end_193} :catchall_1c3

    .line 759
    :try_start_193
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_196
    .catchall {:try_start_193 .. :try_end_196} :catchall_1ce

    if-eqz v6, :cond_19b

    :try_start_198
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_19b
    .catch Ljava/io/IOException; {:try_start_198 .. :try_end_19b} :catch_1ee
    .catchall {:try_start_198 .. :try_end_19b} :catchall_1f1

    .line 765
    :cond_19b
    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 758
    return-object v0

    .line 752
    :cond_1a2
    if-nez v11, :cond_1a5

    goto :goto_178

    .line 753
    :cond_1a5
    add-int/2addr v10, v11

    .line 754
    if-gt v10, v2, :cond_1ac

    .line 755
    :try_start_1a8
    invoke-virtual {v9, v0, v7, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 756
    goto :goto_178

    .line 754
    :cond_1ac
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    :try_end_1ae
    .catchall {:try_start_1a8 .. :try_end_1ae} :catchall_1c3

    const/4 v2, 0x0

    const-wide/16 v7, 0x0

    const/4 v10, 0x4

    move-object p1, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move-wide/from16 p5, v7

    move/from16 p2, v10

    :try_start_1bb
    invoke-direct/range {p1 .. p6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V
    :try_end_1be
    .catchall {:try_start_1bb .. :try_end_1be} :catchall_1bf

    :try_start_1be
    throw v0
    :try_end_1bf
    .catchall {:try_start_1be .. :try_end_1bf} :catchall_1c3

    .line 744
    :catchall_1bf
    move-exception v0

    move/from16 v1, p3

    goto :goto_1c4

    :catchall_1c3
    move-exception v0

    :goto_1c4
    move-object v2, v0

    :try_start_1c5
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1c8
    .catchall {:try_start_1c5 .. :try_end_1c8} :catchall_1c9

    goto :goto_1cd

    :catchall_1c9
    move-exception v0

    :try_start_1ca
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1cd
    throw v2
    :try_end_1ce
    .catchall {:try_start_1ca .. :try_end_1ce} :catchall_1ce

    :catchall_1ce
    move-exception v0

    move-object v2, v0

    if-eqz v6, :cond_1da

    :try_start_1d2
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_1d5
    .catchall {:try_start_1d2 .. :try_end_1d5} :catchall_1d6

    goto :goto_1da

    :catchall_1d6
    move-exception v0

    :try_start_1d7
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1da
    :goto_1da
    throw v2

    .line 743
    :cond_1db
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    :try_end_1dd
    .catch Ljava/io/IOException; {:try_start_1d7 .. :try_end_1dd} :catch_1ee
    .catchall {:try_start_1d7 .. :try_end_1dd} :catchall_1f1

    const/4 v2, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x4

    move-object p1, v0

    move/from16 p3, v1

    move/from16 p4, v2

    move-wide/from16 p5, v6

    move/from16 p2, v8

    :try_start_1ea
    invoke-direct/range {p1 .. p6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V
    :try_end_1ed
    .catch Ljava/io/IOException; {:try_start_1ea .. :try_end_1ed} :catch_153
    .catchall {:try_start_1ea .. :try_end_1ed} :catchall_1f1

    :try_start_1ed
    throw v0
    :try_end_1ee
    .catch Ljava/io/IOException; {:try_start_1ed .. :try_end_1ee} :catch_1ee
    .catchall {:try_start_1ed .. :try_end_1ee} :catchall_1f1

    .line 760
    :catch_1ee
    move-exception v0

    :goto_1ef
    move v7, v1

    goto :goto_1f4

    .line 765
    :catchall_1f1
    move-exception v0

    goto :goto_21a

    .line 760
    :catch_1f3
    move-exception v0

    .line 761
    :goto_1f4
    :try_start_1f4
    instance-of v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    if-nez v1, :cond_219

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->terminal(Ljava/io/IOException;)Z

    move-result v1

    if-nez v1, :cond_219

    .line 762
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 763
    instance-of v1, v0, Ljava/net/SocketTimeoutException;

    if-eqz v1, :cond_206

    throw v0

    .line 764
    :cond_206
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v2, 0x1

    move-object p1, v0

    move/from16 p4, v1

    move/from16 p2, v2

    move-wide/from16 p5, v4

    move/from16 p3, v7

    invoke-direct/range {p1 .. p6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 761
    :cond_219
    throw v0
    :try_end_21a
    .catchall {:try_start_1f4 .. :try_end_21a} :catchall_1f1

    .line 765
    :goto_21a
    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0

    .line 702
    :cond_221
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance p0, Ljava/io/IOException;

    const-string v0, "cancelled"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 700
    :cond_22c
    new-instance p0, Ljava/io/IOException;

    const-string v0, "endpoint"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static retryDelay(Ljava/lang/String;)J
    .registers 19

    .line 629
    const-wide/16 v0, -0x1

    if-eqz p0, :cond_e7

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x80

    if-le v2, v3, :cond_e

    goto/16 :goto_e7

    .line 630
    :cond_e
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 631
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_19

    return-wide v0

    .line 632
    :cond_19
    nop

    .line 633
    const/4 v3, 0x0

    move v4, v3

    :goto_1c
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x30

    const/4 v7, 0x1

    if-ge v4, v5, :cond_35

    .line 634
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 635
    if-lt v5, v6, :cond_33

    const/16 v8, 0x39

    if-le v5, v8, :cond_30

    goto :goto_33

    .line 633
    :cond_30
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 635
    :cond_33
    :goto_33
    move v4, v3

    goto :goto_36

    .line 633
    :cond_35
    move v4, v7

    .line 637
    :goto_36
    const-wide/16 v8, 0x0

    const-wide v10, 0x7fffffffffffffffL

    if-eqz v4, :cond_72

    .line 638
    nop

    .line 639
    move-wide v4, v8

    :goto_41
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v3, v7, :cond_5e

    .line 640
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sub-int/2addr v7, v6

    .line 641
    int-to-long v12, v7

    sub-long v14, v10, v12

    const-wide/16 v16, 0xa

    div-long v14, v14, v16

    cmp-long v7, v4, v14

    if-lez v7, :cond_58

    return-wide v10

    .line 642
    :cond_58
    mul-long v4, v4, v16

    add-long/2addr v4, v12

    .line 639
    add-int/lit8 v3, v3, 0x1

    goto :goto_41

    .line 644
    :cond_5e
    cmp-long v2, v4, v8

    if-gtz v2, :cond_63

    return-wide v0

    .line 645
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

    .line 647
    :cond_72
    const-string v4, "EEEE, dd-MMM-yy HH:mm:ss \'GMT\'"

    const-string v5, "EEE MMM d HH:mm:ss yyyy"

    const-string v6, "EEE, dd MMM yyyy HH:mm:ss \'GMT\'"

    filled-new-array {v6, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 649
    move v5, v3

    :goto_7d
    const/4 v6, 0x3

    if-ge v5, v6, :cond_e6

    aget-object v6, v4, v5

    .line 650
    new-instance v12, Ljava/text/SimpleDateFormat;

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v12, v6, v13}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 651
    const-string v13, "GMT"

    invoke-static {v13}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-virtual {v12, v3}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 652
    const-string v14, "-yy "

    invoke-virtual {v6, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_b3

    .line 654
    invoke-static {v13}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v6

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v6, v13}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v6

    .line 655
    const/16 v13, -0x32

    invoke-virtual {v6, v7, v13}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v6}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v12, v6}, Ljava/text/SimpleDateFormat;->set2DigitYearStart(Ljava/util/Date;)V

    .line 657
    :cond_b3
    new-instance v6, Ljava/text/ParsePosition;

    invoke-direct {v6, v3}, Ljava/text/ParsePosition;-><init>(I)V

    .line 658
    invoke-virtual {v12, v2, v6}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;

    move-result-object v12

    .line 659
    if-eqz v12, :cond_e3

    invoke-virtual {v6}, Ljava/text/ParsePosition;->getIndex()I

    move-result v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v13

    if-ne v6, v13, :cond_e3

    .line 660
    invoke-virtual {v12}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 661
    cmp-long v6, v2, v4

    if-gtz v6, :cond_d5

    return-wide v0

    .line 662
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

    .line 649
    :cond_e3
    add-int/lit8 v5, v5, 0x1

    goto :goto_7d

    .line 665
    :cond_e6
    return-wide v0

    .line 629
    :cond_e7
    :goto_e7
    return-wide v0
.end method

.method private static retryable(Ljava/io/IOException;)Z
    .registers 4

    .line 271
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 272
    :cond_6
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 273
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isTransportFailure(Ljava/lang/Exception;)Z

    move-result v2

    if-nez v2, :cond_2e

    instance-of v2, p0, Ljava/net/SocketTimeoutException;

    if-nez v2, :cond_2e

    instance-of v2, p0, Ljava/net/SocketException;

    if-nez v2, :cond_2e

    instance-of v2, p0, Ljava/net/UnknownHostException;

    if-nez v2, :cond_2e

    instance-of p0, p0, Ljava/io/InterruptedIOException;

    if-nez p0, :cond_2e

    .line 278
    const-string p0, "deadline"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2f

    :cond_2e
    const/4 v1, 0x1

    .line 273
    :cond_2f
    return v1
.end method

.method private static searchShape(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)[I
    .registers 9

    .line 604
    const/16 v0, 0x13

    new-array v0, v0, [I

    const/16 v1, 0xc

    const/4 v2, -0x1

    aput v2, v0, v1

    .line 605
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    filled-new-array {v1, v2, p0}, [Ljava/lang/String;

    move-result-object p0

    .line 606
    const/4 v1, 0x0

    move v2, v1

    :goto_15
    const/4 v3, 0x3

    if-ge v2, v3, :cond_7b

    .line 607
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    aput v4, v0, v2

    .line 608
    move v4, v1

    :goto_21
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_4f

    .line 609
    invoke-virtual {v3, v4}, Ljava/lang/String;->codePointAt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v4, v6

    .line 610
    invoke-static {v5}, Ljava/lang/Character;->getType(I)I

    move-result v6

    const/16 v7, 0x10

    if-ne v6, v7, :cond_40

    add-int/lit8 v6, v2, 0x3

    aget v7, v0, v6

    add-int/lit8 v7, v7, 0x1

    aput v7, v0, v6

    .line 611
    :cond_40
    invoke-static {v5}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v5

    if-eqz v5, :cond_4e

    add-int/lit8 v5, v2, 0x6

    aget v6, v0, v5

    add-int/lit8 v6, v6, 0x1

    aput v6, v0, v5

    .line 612
    :cond_4e
    goto :goto_21

    .line 613
    :cond_4f
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    move v5, v1

    .line 614
    :goto_54
    const/16 v6, 0x200b

    if-ge v5, v4, :cond_61

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_61

    add-int/lit8 v5, v5, 0x1

    goto :goto_54

    .line 615
    :cond_61
    :goto_61
    if-le v4, v5, :cond_6e

    add-int/lit8 v7, v4, -0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_6e

    add-int/lit8 v4, v4, -0x1

    goto :goto_61

    .line 616
    :cond_6e
    add-int/lit8 v6, v2, 0x9

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v5, v3

    sub-int/2addr v5, v4

    aput v5, v0, v6

    .line 606
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 618
    :cond_7b
    return-object v0
.end method

.method private static serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    .registers 12

    .line 123
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 124
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v5, 0x6

    move v6, p0

    move v7, p1

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    return-object v4
.end method

.method static serviceRetryAt()J
    .registers 9

    .line 87
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 88
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v2, v2, v0

    const-wide/16 v3, 0x0

    if-lez v2, :cond_f

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    goto :goto_10

    :cond_f
    move-wide v5, v3

    .line 89
    :goto_10
    sget-wide v7, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    cmp-long v0, v7, v0

    if-lez v0, :cond_19

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    goto :goto_1a

    :cond_19
    move-wide v0, v3

    .line 90
    :goto_1a
    cmp-long v2, v5, v3

    if-eqz v2, :cond_27

    cmp-long v2, v0, v3

    if-nez v2, :cond_23

    goto :goto_27

    :cond_23
    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    :cond_27
    :goto_27
    return-wide v3
.end method

.method private static terminal(Ljava/io/IOException;)Z
    .registers 3

    .line 443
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

.method private static terminalForRequest(Ljava/io/IOException;J)Z
    .registers 7

    .line 252
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 253
    const-string v0, "cancelled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_e

    return v1

    .line 254
    :cond_e
    const-string v0, "deadline"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    cmp-long p0, v2, p1

    if-ltz p0, :cond_1f

    goto :goto_20

    :cond_1f
    const/4 v1, 0x0

    :goto_20
    return v1
.end method

.method private static timed(Ljava/lang/String;)Z
    .registers 1

    .line 247
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object p0

    .line 248
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 669
    invoke-virtual {p3, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 670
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

.method private static usableLyrics(Ljava/lang/String;)Z
    .registers 1

    .line 403
    if-eqz p0, :cond_a

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private static waitForLrclibSlot(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 284
    :goto_3
    :try_start_3
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 285
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 286
    sget-boolean v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibRequestActive:Z

    if-nez v3, :cond_2d

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibNextRequestAt:J

    cmp-long v3, v1, v3

    if-ltz v3, :cond_2d

    .line 287
    const/4 p0, 0x1

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibRequestActive:Z

    .line 288
    const-wide p0, 0x7ffffffffffffe0bL

    cmp-long p0, v1, p0

    if-lez p0, :cond_26

    .line 289
    const-wide p0, 0x7fffffffffffffffL

    goto :goto_29

    :cond_26
    const-wide/16 p0, 0x1f4

    add-long/2addr p0, v1

    :goto_29
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibNextRequestAt:J

    .line 290
    monitor-exit v0

    return-void

    .line 292
    :cond_2d
    sget-boolean v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibRequestActive:Z

    const-wide/16 v4, 0x64

    if-eqz v3, :cond_34

    :goto_33
    goto :goto_42

    :cond_34
    sget-wide v6, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibNextRequestAt:J

    sub-long/2addr v6, v1

    const-wide/16 v1, 0x1

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4
    :try_end_41
    .catchall {:try_start_3 .. :try_end_41} :catchall_59

    goto :goto_33

    .line 293
    :goto_42
    :try_start_42
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Object;->wait(J)V
    :try_end_47
    .catch Ljava/lang/InterruptedException; {:try_start_42 .. :try_end_47} :catch_49
    .catchall {:try_start_42 .. :try_end_47} :catchall_59

    .line 296
    nop

    .line 297
    goto :goto_3

    .line 294
    :catch_49
    move-exception p0

    .line 295
    :try_start_4a
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "cancelled"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 298
    :catchall_59
    move-exception p0

    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_4a .. :try_end_5b} :catchall_59

    throw p0
.end method


# virtual methods
.method fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v0

    if-eqz v0, :cond_91

    .line 142
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x4650

    add-long v1, v0, v2

    .line 143
    nop

    .line 144
    nop

    .line 145
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 146
    const-wide/16 v5, 0x2904

    add-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    .line 148
    const/4 v3, 0x0

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    :try_start_20
    invoke-direct/range {v5 .. v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetchNetease(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object p1
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_24} :catch_35

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    .line 149
    :try_start_27
    iget-object p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timed(Ljava/lang/String;)Z

    move-result p2
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2d} :catch_33

    if-eqz p2, :cond_30

    return-object p1

    .line 150
    :cond_30
    nop

    .line 154
    move-object p2, v3

    goto :goto_42

    .line 151
    :catch_33
    move-exception v0

    goto :goto_39

    :catch_35
    move-exception v0

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    :goto_39
    move-object p1, v0

    .line 152
    invoke-static {p1, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->terminalForRequest(Ljava/io/IOException;J)Z

    move-result p2

    if-nez p2, :cond_90

    .line 153
    move-object p2, p1

    move-object p1, v3

    .line 156
    :goto_42
    invoke-virtual {v6, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 157
    const-wide/16 v8, 0x2ee

    sub-long v8, v1, v8

    .line 158
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    cmp-long p3, v10, v8

    if-gez p3, :cond_7e

    .line 160
    move-object v4, p0

    :try_start_52
    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetchLrclib(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object p3

    .line 161
    iget-object v0, p3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timed(Ljava/lang/String;)Z

    move-result v0
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_5c} :catch_63

    if-eqz v0, :cond_5f

    return-object p3

    .line 162
    :cond_5f
    if-nez p1, :cond_7d

    move-object p1, p3

    goto :goto_7d

    .line 163
    :catch_63
    move-exception v0

    move-object p3, v0

    move-object v3, p3

    .line 164
    invoke-static {v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->terminalForRequest(Ljava/io/IOException;J)Z

    move-result p3

    if-eqz p3, :cond_7c

    .line 165
    if-eqz p1, :cond_7b

    const-string p2, "cancelled"

    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7b

    return-object p1

    .line 166
    :cond_7b
    throw v3

    .line 168
    :cond_7c
    nop

    .line 169
    :cond_7d
    :goto_7d
    goto :goto_85

    .line 171
    :cond_7e
    new-instance v3, Ljava/io/IOException;

    const-string p3, "deadline"

    invoke-direct {v3, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 173
    :goto_85
    invoke-virtual {v6, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 174
    if-eqz p1, :cond_8b

    return-object p1

    .line 175
    :cond_8b
    invoke-static {p2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->preferredFailure(Ljava/io/IOException;Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    .line 152
    :cond_90
    throw p1

    .line 141
    :cond_91
    new-instance p1, Ljava/io/IOException;

    const-string p2, "metadata_unavailable"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
