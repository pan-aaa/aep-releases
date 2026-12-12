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
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;
    }
.end annotation


# static fields
.field static final DEADLINE_MS:J = 0x7530L

.field private static final DEFAULT_SERVICE_DELAY_MS:J = 0xea60L

.field private static final LRCLIB_BYTES:I = 0x100000

.field private static final LRCLIB_DEFAULT_OVERLOAD_DELAY_MS:J = 0x3e8L

.field private static final LRCLIB_INTERVAL_MS:J = 0x1f4L

.field private static final LRCLIB_ORIGIN:Ljava/lang/String; = "https://lrclib.net"

.field private static final LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

.field private static final LRCLIB_USER_AGENT:Ljava/lang/String; = "HozonMultiWindow/1.3.1 (Android; https://gitee.com/cat-fishing-fish/zq-muwin)"

.field private static final LYRIC_BYTES:I = 0x60000

.field private static final ORIGIN:Ljava/lang/String; = "https://music.163.com"

.field private static final SEARCH_BYTES:I = 0x40000

.field private static final SOURCE_UNTIL:[J

.field private static final WEB_UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 12) AppleWebKit/537.36 Chrome/134.0.0.0 Safari/537.36"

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

    .line 39
    const/4 v0, 0x7

    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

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

    .line 897
    move/from16 v0, p2

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    .line 898
    const/4 v3, 0x0

    move v4, v3

    :goto_7
    const-wide/16 v5, 0x0

    if-ge v4, v0, :cond_38

    .line 899
    aget-object v7, p0, v4

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->candidateAlbum(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v4

    .line 900
    aget-object v7, v2, v4

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1c

    return-wide v5

    .line 901
    :cond_1c
    move v7, v3

    :goto_1d
    if-ge v7, v4, :cond_35

    .line 902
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

    .line 901
    :cond_32
    add-int/lit8 v7, v7, 0x1

    goto :goto_1d

    .line 898
    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 904
    :cond_38
    const/4 v4, 0x2

    const/4 v7, 0x1

    aput v7, p4, v4

    .line 905
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_43

    return-wide v5

    .line 906
    :cond_43
    nop

    .line 907
    nop

    .line 908
    move v4, v3

    move v8, v4

    move-wide v9, v5

    :goto_48
    if-ge v4, v0, :cond_74

    .line 909
    nop

    .line 910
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

    .line 911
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

    .line 908
    :cond_71
    :goto_71
    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 913
    :cond_74
    aput v8, p4, v1

    .line 914
    if-ne v8, v7, :cond_79

    move-wide v5, v9

    :cond_79
    return-wide v5
.end method

.method private static albumField(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 928
    instance-of v0, p0, Lorg/json/JSONObject;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 929
    :cond_7
    check-cast p0, Lorg/json/JSONObject;

    const-string v0, "name"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 930
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_19

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_19
    return-object v1
.end method

.method private static appendLrc(Ljava/lang/StringBuilder;JLjava/lang/String;)Z
    .registers 13

    .line 574
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_5f

    const-wide/32 v2, 0x7fffffff

    cmp-long v0, p1, v2

    if-gtz v0, :cond_5f

    if-eqz p3, :cond_5f

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x400

    if-gt v0, v2, :cond_5f

    const/16 v0, 0xa

    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_5f

    const/16 v0, 0xd

    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_29

    goto :goto_5f

    .line 575
    :cond_29
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/32 v2, 0xea60

    div-long v2, p1, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-wide/16 v3, 0x3e8

    div-long v5, p1, v3

    const-wide/16 v7, 0x3c

    rem-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    rem-long/2addr p1, v3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    filled-new-array {v2, v5, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "[%02d:%02d.%03d]%s\n"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 576
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const/high16 p1, 0x10000

    if-gt p0, p1, :cond_5e

    const/4 v1, 0x1

    :cond_5e
    return v1

    .line 574
    :cond_5f
    :goto_5f
    return v1
.end method

.method private static artistMatches(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 11

    .line 977
    const/4 v0, 0x0

    if-eqz p1, :cond_6e

    array-length v1, p1

    if-eqz v1, :cond_6e

    array-length v1, p1

    const/16 v2, 0x10

    if-le v1, v2, :cond_c

    goto :goto_6e

    .line 978
    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->artistSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    new-instance v3, Ljava/util/TreeSet;

    invoke-direct {v3}, Ljava/util/TreeSet;-><init>()V

    .line 979
    array-length v4, p1

    move v5, v0

    :goto_1c
    if-ge v5, v4, :cond_4e

    aget-object v6, p1, v5

    if-eqz v6, :cond_4d

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x200

    if-gt v7, v8, :cond_4d

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_35

    goto :goto_4d

    .line 980
    :cond_35
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_40

    const/16 v7, 0x2f

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_40
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->artistSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 979
    add-int/lit8 v5, v5, 0x1

    goto :goto_1c

    :cond_4d
    :goto_4d
    return v0

    .line 981
    :cond_4e
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6c

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6d

    invoke-interface {v2, v3}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6d

    :cond_6c
    const/4 v0, 0x1

    :cond_6d
    return v0

    .line 977
    :cond_6e
    :goto_6e
    return v0
.end method

.method private static artistSet(Ljava/lang/String;)Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 970
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 971
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "[\u3001,\uff0c;\uff1b/&]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 972
    array-length v1, p0

    const/16 v2, 0x10

    if-le v1, v2, :cond_15

    return-object v0

    .line 973
    :cond_15
    array-length v1, p0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_2f

    aget-object v3, p0, v2

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_29

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-object v0

    :cond_29
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 974
    :cond_2f
    return-object v0
.end method

.method private static base64(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    const v0, 0x55730

    invoke-static {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 358
    if-eqz p0, :cond_36

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_36

    .line 360
    const/4 p1, 0x0

    :try_start_10
    invoke-static {p0, p1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 361
    array-length p1, p0

    const/high16 v0, 0x40000

    if-gt p1, v0, :cond_21

    .line 362
    new-instance p1, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1

    .line 361
    :cond_21
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "size"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_29
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_29} :catch_29

    .line 363
    :catch_29
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/16 v2, 0xc8

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 358
    :cond_36
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x2

    const/16 v3, 0xc8

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v1
.end method

.method private static boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 734
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 735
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

.method private static business(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 348
    const/high16 v0, -0x80000000

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 349
    if-eq v4, p2, :cond_1f

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 p0, 0x1ad

    if-eq v4, p0, :cond_15

    const/16 p0, 0x1f7

    if-ne v4, p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x5

    goto :goto_16

    :cond_15
    :goto_15
    const/4 p0, 0x6

    :goto_16
    move v2, p0

    const/16 v3, 0xc8

    const-wide/16 v5, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v1

    .line 350
    :cond_1f
    return-void
.end method

.method private static businessFailure(I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    .registers 8

    .line 164
    const/16 v0, 0x1ad

    if-eq p0, v0, :cond_15

    const/16 v0, 0x1f7

    if-ne p0, v0, :cond_a

    move v4, p0

    goto :goto_16

    .line 168
    :cond_a
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x5

    move v4, p0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    return-object v1

    .line 164
    :cond_15
    move v4, p0

    .line 165
    :goto_16
    const-wide/32 v0, 0xea60

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->extendServiceCooldown(J)V

    .line 166
    const/4 p0, 0x0

    invoke-static {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    return-object p0
.end method

.method private static candidateAlbum(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6

    .line 919
    const-string v0, "album"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "al"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    .line 920
    const-string v4, ""

    if-nez v1, :cond_13

    if-nez v3, :cond_13

    return-object v4

    .line 921
    :cond_13
    if-eqz v1, :cond_1e

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumField(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    :cond_1e
    move-object v0, v4

    .line 922
    :goto_1f
    if-eqz v3, :cond_2a

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumField(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2b

    :cond_2a
    move-object p0, v4

    .line 923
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

    .line 924
    :cond_46
    if-eqz v1, :cond_49

    goto :goto_4a

    :cond_49
    move-object v0, p0

    :goto_4a
    return-object v0
.end method

.method private static choose([Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;
    .registers 47
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 366
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    array-length v3, v0

    new-array v3, v3, [Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    .line 367
    nop

    .line 368
    const-wide v5, 0x7fffffffffffffffL

    move-wide/from16 v16, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_16
    array-length v10, v0

    const/16 v14, 0x1f

    const/4 v15, 0x1

    if-ge v5, v10, :cond_de

    .line 369
    aget-object v10, v0, v5

    .line 370
    const-wide/16 v18, 0x0

    if-eqz v10, :cond_92

    const/16 v20, 0x0

    iget-object v4, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->safeKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_94

    iget-object v4, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->title:Ljava/lang/String;

    if-eqz v4, :cond_94

    iget-object v4, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v11, 0x200

    if-gt v4, v11, :cond_94

    iget-wide v12, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->duration:J

    cmp-long v12, v12, v18

    if-lez v12, :cond_94

    iget-wide v12, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->duration:J

    const-wide/32 v22, 0x7fffffff

    cmp-long v12, v12, v22

    if-gtz v12, :cond_94

    iget-object v12, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->artists:[Ljava/lang/String;

    if-eqz v12, :cond_94

    iget-object v12, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->artists:[Ljava/lang/String;

    array-length v12, v12

    if-nez v12, :cond_53

    goto :goto_94

    .line 372
    :cond_53
    iget-object v12, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iget-object v13, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->title:Ljava/lang/String;

    invoke-static {v13}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_68

    const/16 v11, 0x1e

    goto :goto_95

    .line 374
    :cond_68
    nop

    .line 375
    iget-object v7, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    iget-object v8, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->artists:[Ljava/lang/String;

    invoke-static {v7, v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->artistMatches(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_78

    move v7, v15

    move v8, v7

    const/16 v11, 0x20

    goto :goto_95

    .line 376
    :cond_78
    iget-wide v7, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->duration:J

    iget-wide v11, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    move-result-wide v7

    const-wide/16 v11, 0x1f40

    cmp-long v7, v7, v11

    if-lez v7, :cond_8d

    move v7, v15

    move v8, v7

    move v9, v8

    const/16 v11, 0x21

    goto :goto_95

    :cond_8d
    move v7, v15

    move v8, v7

    move v9, v8

    move v11, v9

    goto :goto_95

    .line 370
    :cond_92
    const/16 v20, 0x0

    .line 371
    :cond_94
    :goto_94
    move v11, v14

    .line 378
    :goto_95
    if-eq v11, v15, :cond_bc

    int-to-long v12, v5

    if-nez v10, :cond_9f

    move-wide/from16 v26, v18

    move-object/from16 v18, v3

    goto :goto_ac

    :cond_9f
    iget-wide v14, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->duration:J

    move-object/from16 v18, v3

    iget-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v14, v3

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    move-wide/from16 v26, v3

    :goto_ac
    const-wide/16 v28, 0x0

    const-wide/16 v30, 0x0

    const/16 v22, 0x2

    move-object/from16 v21, p3

    move/from16 v23, v11

    move-wide/from16 v24, v12

    invoke-virtual/range {v21 .. v31}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    goto :goto_d8

    .line 379
    :cond_bc
    move-object/from16 v18, v3

    iget-wide v3, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->duration:J

    iget-wide v11, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v3, v11

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    .line 380
    cmp-long v11, v3, v16

    if-gez v11, :cond_cf

    move-wide/from16 v16, v3

    move/from16 v6, v20

    .line 381
    :cond_cf
    cmp-long v3, v3, v16

    if-nez v3, :cond_d8

    add-int/lit8 v3, v6, 0x1

    aput-object v10, v18, v6

    move v6, v3

    .line 368
    :cond_d8
    :goto_d8
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v3, v18

    goto/16 :goto_16

    .line 383
    :cond_de
    move-object/from16 v18, v3

    const/16 v20, 0x0

    if-nez v6, :cond_116

    .line 384
    int-to-long v1, v1

    array-length v3, v0

    int-to-long v5, v3

    const-wide/16 v39, 0x0

    const-wide/16 v41, 0x0

    const/16 v33, 0x2

    const/16 v34, 0x7

    move-object/from16 v32, p3

    move-wide/from16 v35, v1

    move-wide/from16 v37, v5

    invoke-virtual/range {v32 .. v42}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 385
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    array-length v0, v0

    if-eqz v0, :cond_10e

    .line 386
    if-eqz v7, :cond_10b

    if-eqz v8, :cond_109

    .line 387
    if-nez v9, :cond_106

    const/16 v11, 0x20

    goto :goto_110

    :cond_106
    const/16 v11, 0x21

    goto :goto_110

    .line 386
    :cond_109
    move v11, v14

    goto :goto_110

    :cond_10b
    const/16 v11, 0x1e

    goto :goto_110

    .line 385
    :cond_10e
    const/16 v11, 0x1d

    .line 387
    :goto_110
    const-string v0, "candidate_mismatch"

    invoke-direct {v1, v0, v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 389
    :cond_116
    nop

    .line 390
    move v5, v15

    move/from16 v3, v20

    move v4, v3

    :goto_11b
    if-ge v3, v6, :cond_151

    .line 391
    nop

    .line 392
    move/from16 v7, v20

    move v8, v7

    :goto_121
    if-ge v7, v3, :cond_14a

    aget-object v9, v18, v3

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    aget-object v10, v18, v7

    iget-object v10, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_147

    .line 393
    aget-object v8, v18, v3

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->album:Ljava/lang/String;

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aget-object v9, v18, v7

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->album:Ljava/lang/String;

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    and-int/2addr v5, v8

    move v8, v15

    .line 392
    :cond_147
    add-int/lit8 v7, v7, 0x1

    goto :goto_121

    .line 395
    :cond_14a
    if-nez v8, :cond_14e

    add-int/lit8 v4, v4, 0x1

    .line 390
    :cond_14e
    add-int/lit8 v3, v3, 0x1

    goto :goto_11b

    .line 397
    :cond_151
    const/4 v3, 0x0

    if-ne v4, v15, :cond_159

    if-eqz v5, :cond_159

    aget-object v7, v18, v20

    goto :goto_15a

    :cond_159
    move-object v7, v3

    .line 398
    :goto_15a
    if-le v4, v15, :cond_1a7

    if-eqz v5, :cond_1a7

    .line 399
    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    .line 400
    xor-int/2addr v5, v15

    move/from16 v8, v20

    move v9, v8

    :goto_16c
    if-ge v8, v6, :cond_1a0

    .line 401
    aget-object v10, v18, v8

    iget-object v10, v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->album:Ljava/lang/String;

    invoke-static {v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    xor-int/2addr v11, v15

    and-int/2addr v5, v11

    .line 402
    move/from16 v11, v20

    move v12, v11

    :goto_17f
    if-ge v11, v8, :cond_191

    aget-object v13, v18, v8

    iget-object v13, v13, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    aget-object v14, v18, v11

    iget-object v14, v14, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    or-int/2addr v12, v13

    add-int/lit8 v11, v11, 0x1

    goto :goto_17f

    .line 403
    :cond_191
    if-nez v12, :cond_19d

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_19d

    aget-object v7, v18, v8

    add-int/lit8 v9, v9, 0x1

    .line 400
    :cond_19d
    add-int/lit8 v8, v8, 0x1

    goto :goto_16c

    .line 405
    :cond_1a0
    if-eqz v5, :cond_1a8

    if-eq v9, v15, :cond_1a5

    goto :goto_1a8

    :cond_1a5
    move-object v3, v7

    goto :goto_1a8

    .line 407
    :cond_1a7
    move-object v3, v7

    :cond_1a8
    :goto_1a8
    const/16 v2, 0x15

    if-nez v3, :cond_1ae

    move v9, v2

    goto :goto_1af

    :cond_1ae
    move v9, v15

    :goto_1af
    int-to-long v10, v1

    array-length v0, v0

    int-to-long v12, v0

    int-to-long v14, v4

    const/4 v8, 0x2

    move-object/from16 v7, p3

    invoke-virtual/range {v7 .. v17}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 408
    if-eqz v3, :cond_1bc

    .line 409
    return-object v3

    .line 408
    :cond_1bc
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v1, "ambiguous_candidate"

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method private static document(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 352
    if-eqz p0, :cond_18

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/high16 v1, 0x10000

    if-gt v0, v1, :cond_18

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 354
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    const-wide/16 v1, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V

    return-object v0

    .line 353
    :cond_18
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v4, 0x4

    const/16 v5, 0xc8

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v3
.end method

.method static eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 5

    .line 807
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

    .line 808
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

    .line 809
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

    .line 810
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

    .line 807
    :goto_6a
    return p0
.end method

.method private static encode(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 339
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized extendLrclibCooldown(J)V
    .registers 9

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    monitor-enter v0

    .line 141
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 142
    const-wide v3, 0x7fffffffffffffffL

    sub-long v5, v3, v1

    cmp-long v5, p0, v5

    if-lez v5, :cond_19

    goto :goto_1b

    :cond_19
    add-long v3, v1, p0

    .line 143
    :goto_1b
    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    cmp-long p0, v3, p0

    if-lez p0, :cond_23

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_25

    .line 144
    :cond_23
    monitor-exit v0

    return-void

    .line 140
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

    .line 135
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 136
    const-wide v3, 0x7fffffffffffffffL

    sub-long v5, v3, v1

    cmp-long v5, p0, v5

    if-lez v5, :cond_19

    goto :goto_1b

    :cond_19
    add-long v3, v1, p0

    .line 137
    :goto_1b
    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long p0, v3, p0

    if-lez p0, :cond_23

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_25

    .line 138
    :cond_23
    monitor-exit v0

    return-void

    .line 134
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

    .line 784
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    if-eqz v0, :cond_9

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;->diagnosticReason:I

    return p0

    .line 785
    :cond_9
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v1, 0x16

    const/16 v2, 0x2c

    const/16 v3, 0xe

    if-eqz v0, :cond_26

    .line 786
    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    packed-switch p0, :pswitch_data_80

    .line 792
    return v1

    .line 791
    :pswitch_1b
    const/16 p0, 0x2e

    return p0

    .line 790
    :pswitch_1e
    const/16 p0, 0x2d

    return p0

    .line 789
    :pswitch_21
    return v2

    .line 788
    :pswitch_22
    const/16 p0, 0x2b

    return p0

    .line 787
    :pswitch_25
    return v3

    .line 795
    :cond_26
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    const/4 v4, 0x2

    if-eqz v0, :cond_2c

    return v4

    .line 796
    :cond_2c
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 797
    const-string v0, "candidate_mismatch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7c

    const-string v0, "search_empty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    goto :goto_7c

    .line 798
    :cond_41
    const-string v0, "ambiguous_candidate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    const/16 p0, 0x15

    return p0

    .line 799
    :cond_4c
    const-string v0, "no_lyrics"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    return v3

    .line 800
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

    .line 801
    :cond_66
    const-string v0, "deadline"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6f

    return v4

    .line 802
    :cond_6f
    const-string v0, "cancelled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7a

    const/16 p0, 0x10

    return p0

    .line 803
    :cond_7a
    return v1

    .line 800
    :cond_7b
    :goto_7b
    return v2

    .line 797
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

.method private static fetchKugou(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 432
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/search?ver=1&man=yes&client=pc&keyword="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    .line 433
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&duration="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 432
    const-string v2, "lyrics.kugou.com"

    const/4 v3, 0x0

    const/high16 v5, 0x40000

    const/4 v9, 0x5

    move-object/from16 v6, p1

    move-wide/from16 v7, p2

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->online(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 434
    const-string v10, "status"

    const/16 v11, 0xc8

    invoke-static {v1, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->business(Lorg/json/JSONObject;Ljava/lang/String;I)V

    .line 435
    const-string v2, "candidates"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 436
    if-eqz v1, :cond_132

    .line 437
    if-nez v1, :cond_6d

    const/4 v3, 0x0

    goto :goto_77

    :cond_6d
    const/16 v3, 0x14

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    :goto_77
    new-array v4, v3, [Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    .line 438
    const/4 v5, 0x0

    :goto_7a
    if-ge v5, v3, :cond_bd

    .line 439
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_85

    move/from16 v20, v3

    goto :goto_b8

    .line 440
    :cond_85
    new-instance v12, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    const-string v7, "id"

    const/16 v8, 0x80

    invoke-static {v6, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    const-string v7, "song"

    const/16 v9, 0x200

    invoke-static {v6, v7, v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    const-string v7, "singer"

    invoke-static {v6, v7, v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v15

    .line 441
    const-string v7, "duration"

    move/from16 v20, v3

    const-wide/16 v2, 0x0

    invoke-virtual {v6, v7, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v17

    const-string v2, "accesskey"

    invoke-static {v6, v2, v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v19

    const/16 v16, 0x0

    invoke-direct/range {v12 .. v19}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    aput-object v12, v4, v5

    .line 438
    :goto_b8
    add-int/lit8 v5, v5, 0x1

    move/from16 v3, v20

    goto :goto_7a

    .line 443
    :cond_bd
    if-nez v1, :cond_c1

    const/4 v2, 0x0

    goto :goto_c5

    :cond_c1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    :goto_c5
    move-object/from16 v6, p1

    invoke-static {v4, v2, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->choose([Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    move-result-object v0

    .line 444
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->access:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->safeKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_126

    .line 445
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/download?ver=1&client=pc&id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&accesskey="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->access:Ljava/lang/String;

    .line 446
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&fmt=lrc&charset=utf8"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 445
    const-string v2, "lyrics.kugou.com"

    const/4 v3, 0x0

    const/high16 v5, 0x60000

    const/4 v9, 0x5

    move-wide/from16 v7, p2

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->online(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 447
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11b

    invoke-static {v0, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->business(Lorg/json/JSONObject;Ljava/lang/String;I)V

    .line 448
    :cond_11b
    const-string v1, "content"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->base64(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->document(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0

    return-object v0

    .line 444
    :cond_126
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x4

    const/16 v3, 0xc8

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v1

    .line 436
    :cond_132
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v3, 0x4

    const/16 v4, 0xc8

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2
.end method

.method private static fetchKuwo(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 453
    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v1, 0x2

    const/16 v2, 0xb

    const-wide/16 v3, 0x1

    const-wide/16 v5, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 454
    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string p1, "source_contract_unavailable"

    const/16 p2, 0xb

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw p0
.end method

.method private fetchLrclib(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    const-string v0, "UTF-8"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 296
    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_7a

    .line 299
    :try_start_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/api/search?track_name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&artist_name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    .line 300
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_3d
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_c .. :try_end_3d} :catch_6e

    .line 301
    nop

    .line 302
    move-wide/from16 v9, p4

    invoke-static {p2, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->waitForLrclibSlot(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)V

    .line 305
    :try_start_43
    const-string v1, "https://lrclib.net"

    const-string v2, "lrclib.net"

    const-string v4, "HozonMultiWindow/1.3.1 (Android; https://gitee.com/cat-fishing-fish/zq-muwin)"

    const/high16 v7, 0x100000

    const/4 v11, 0x1

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v8, p2

    invoke-static/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JZ)Ljava/lang/String;

    move-result-object v0
    :try_end_53
    .catchall {:try_start_43 .. :try_end_53} :catchall_68

    .line 307
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->releaseLrclibSlot()V

    .line 308
    :try_start_56
    invoke-static {v0, p1, p3, p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->matchLrclib(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object p1
    :try_end_5a
    .catch Lorg/json/JSONException; {:try_start_56 .. :try_end_5a} :catch_5b

    return-object p1

    .line 309
    :catch_5b
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/16 v2, 0xc8

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 307
    :catchall_68
    move-exception v0

    move-object p1, v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->releaseLrclibSlot()V

    throw p1

    .line 301
    :catch_6e
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 296
    :cond_7a
    const/4 p1, 0x0

    invoke-static {p1, p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p1

    throw p1
.end method

.method private fetchNetease(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 35
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 242
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-wide/from16 v3, p4

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->searchShape(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)[I

    move-result-object v5

    .line 244
    const/16 v13, 0xf

    const-wide/32 v14, 0xf4240

    const/16 v16, 0xe

    const/16 v17, 0xd

    const/16 v18, 0xc

    const/16 v19, 0x12

    :try_start_19
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_1d2

    const/16 v20, 0x11

    :try_start_20
    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "UTF-8"

    invoke-static {v6, v7}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 245
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_49
    .catchall {:try_start_20 .. :try_end_49} :catchall_1d0

    const-wide/16 v21, 0x64

    :try_start_4b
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
    :try_end_5f
    .catchall {:try_start_4b .. :try_end_5f} :catchall_1ce

    .line 248
    :try_start_5f
    invoke-static {v6, v0, v5, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->match(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;[ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)J

    move-result-wide v6
    :try_end_63
    .catch Lorg/json/JSONException; {:try_start_5f .. :try_end_63} :catch_1bb
    .catchall {:try_start_5f .. :try_end_63} :catchall_1ce

    .line 249
    nop

    .line 250
    nop

    .line 251
    nop

    .line 252
    const/4 v8, 0x0

    const/4 v0, 0x0

    move-object v9, v0

    move-object/from16 v23, v9

    move v10, v8

    const/16 v24, 0x10

    :goto_6e
    const-wide/16 v25, 0x2710

    const/4 v11, 0x2

    if-ge v10, v11, :cond_179

    .line 253
    :try_start_73
    invoke-virtual {v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_1cc

    .line 255
    if-nez v10, :cond_98

    .line 256
    :try_start_78
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "/api/song/lyric?id="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "&lv=-1&kv=-1&tv=-1&rv=-1&yv=-1"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/high16 v12, 0x60000

    invoke-static {v11, v12, v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v11

    goto :goto_9c

    .line 258
    :cond_98
    invoke-static {v6, v7, v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->postLyric(JLcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v11

    .line 259
    :goto_9c
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lyric(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    move-result-object v11

    .line 260
    invoke-virtual {v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 261
    iget-boolean v12, v11, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->timed:Z

    if-eqz v12, :cond_d5

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v11, v11, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->text:Ljava/lang/String;

    invoke-direct {v0, v11, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V
    :try_end_ae
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_ae} :catch_e7
    .catchall {:try_start_78 .. :try_end_ae} :catchall_1cc

    .line 287
    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 288
    aget v2, v5, v18

    int-to-long v2, v2

    aget v4, v5, v17

    int-to-long v6, v4

    aget v4, v5, v16

    int-to-long v8, v4

    mul-long/2addr v8, v14

    aget v4, v5, v13

    int-to-long v10, v4

    mul-long v10, v10, v25

    add-long/2addr v8, v10

    aget v4, v5, v24

    int-to-long v10, v4

    mul-long v10, v10, v21

    add-long/2addr v8, v10

    aget v4, v5, v20

    int-to-long v10, v4

    add-long/2addr v8, v10

    aget v4, v5, v19

    int-to-long v10, v4

    move-wide v4, v2

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 261
    return-object v0

    .line 262
    :cond_d5
    if-nez v9, :cond_d9

    :try_start_d7
    iget-object v9, v11, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->text:Ljava/lang/String;

    .line 263
    :cond_d9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sget-wide v27, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J
    :try_end_df
    .catch Ljava/io/IOException; {:try_start_d7 .. :try_end_df} :catch_e7
    .catchall {:try_start_d7 .. :try_end_df} :catchall_1cc

    cmp-long v11, v11, v27

    if-gez v11, :cond_e5

    goto/16 :goto_179

    .line 278
    :cond_e5
    goto/16 :goto_170

    .line 264
    :catch_e7
    move-exception v0

    .line 266
    :try_start_e8
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->terminal(Ljava/io/IOException;)Z

    move-result v11

    if-nez v11, :cond_178

    .line 267
    invoke-virtual {v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 268
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v11

    if-eqz v11, :cond_125

    .line 269
    if-eqz v9, :cond_124

    invoke-static {v9, v6, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_fd
    .catchall {:try_start_e8 .. :try_end_fd} :catchall_1cc

    .line 287
    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 288
    aget v2, v5, v18

    int-to-long v2, v2

    aget v4, v5, v17

    int-to-long v6, v4

    aget v4, v5, v16

    int-to-long v8, v4

    mul-long/2addr v8, v14

    aget v4, v5, v13

    int-to-long v10, v4

    mul-long v10, v10, v25

    add-long/2addr v8, v10

    aget v4, v5, v24

    int-to-long v10, v4

    mul-long v10, v10, v21

    add-long/2addr v8, v10

    aget v4, v5, v20

    int-to-long v10, v4

    add-long/2addr v8, v10

    aget v4, v5, v19

    int-to-long v10, v4

    move-wide v4, v2

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 269
    return-object v0

    .line 270
    :cond_124
    :try_start_124
    throw v0
    :try_end_125
    .catchall {:try_start_124 .. :try_end_125} :catchall_1cc

    .line 272
    :cond_125
    nop

    .line 273
    :try_start_126
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isTransportFailure(Ljava/lang/Exception;)Z

    move-result v1

    if-eqz v1, :cond_12e

    move-object/from16 v23, v0

    .line 274
    :cond_12e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sget-wide v27, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v1, v11, v27

    if-gez v1, :cond_16e

    .line 275
    if-eqz v9, :cond_167

    invoke-static {v9, v6, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_13e
    .catchall {:try_start_126 .. :try_end_13e} :catchall_174

    .line 287
    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 288
    aget v1, v5, v18

    int-to-long v1, v1

    aget v3, v5, v17

    int-to-long v6, v3

    aget v3, v5, v16

    int-to-long v3, v3

    mul-long/2addr v3, v14

    aget v8, v5, v13

    int-to-long v8, v8

    mul-long v8, v8, v25

    add-long/2addr v3, v8

    aget v8, v5, v24

    int-to-long v8, v8

    mul-long v8, v8, v21

    add-long/2addr v3, v8

    aget v8, v5, v20

    int-to-long v8, v8

    add-long/2addr v8, v3

    aget v3, v5, v19

    int-to-long v10, v3

    move-wide v4, v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    move-object/from16 v1, p2

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 275
    return-object v0

    .line 276
    :cond_167
    move-object/from16 v1, p2

    :try_start_169
    invoke-static {v8, v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object v0

    throw v0

    .line 274
    :cond_16e
    move-object/from16 v1, p2

    .line 252
    :goto_170
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_6e

    .line 287
    :catchall_174
    move-exception v0

    move-object/from16 v1, p2

    goto :goto_1db

    .line 266
    :cond_178
    throw v0

    .line 280
    :cond_179
    :goto_179
    invoke-virtual {v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 281
    if-eqz v9, :cond_1a9

    invoke-static {v9, v6, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_182
    .catchall {:try_start_169 .. :try_end_182} :catchall_1cc

    .line 287
    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 288
    aget v2, v5, v18

    int-to-long v2, v2

    aget v4, v5, v17

    int-to-long v6, v4

    aget v4, v5, v16

    int-to-long v8, v4

    mul-long/2addr v8, v14

    aget v4, v5, v13

    int-to-long v10, v4

    mul-long v10, v10, v25

    add-long/2addr v8, v10

    aget v4, v5, v24

    int-to-long v10, v4

    mul-long v10, v10, v21

    add-long/2addr v8, v10

    aget v4, v5, v20

    int-to-long v10, v4

    add-long/2addr v8, v10

    aget v4, v5, v19

    int-to-long v10, v4

    move-wide v4, v2

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 281
    return-object v0

    .line 283
    :cond_1a9
    if-nez v23, :cond_1ba

    .line 284
    if-eqz v0, :cond_1ae

    :try_start_1ad
    throw v0

    .line 285
    :cond_1ae
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v7, 0x4

    const/16 v8, 0xc8

    invoke-direct/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v6

    .line 283
    :cond_1ba
    throw v23

    .line 249
    :catch_1bb
    move-exception v0

    const/16 v24, 0x10

    const-wide/16 v25, 0x2710

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v7, 0x4

    const/16 v8, 0xc8

    invoke-direct/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v6
    :try_end_1cc
    .catchall {:try_start_1ad .. :try_end_1cc} :catchall_1cc

    .line 287
    :catchall_1cc
    move-exception v0

    goto :goto_1db

    :catchall_1ce
    move-exception v0

    goto :goto_1d7

    :catchall_1d0
    move-exception v0

    goto :goto_1d5

    :catchall_1d2
    move-exception v0

    const/16 v20, 0x11

    :goto_1d5
    const-wide/16 v21, 0x64

    :goto_1d7
    const/16 v24, 0x10

    const-wide/16 v25, 0x2710

    :goto_1db
    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 288
    aget v1, v5, v18

    int-to-long v1, v1

    aget v3, v5, v17

    int-to-long v6, v3

    aget v3, v5, v16

    int-to-long v3, v3

    mul-long/2addr v3, v14

    aget v8, v5, v13

    int-to-long v8, v8

    mul-long v8, v8, v25

    add-long/2addr v3, v8

    aget v8, v5, v24

    int-to-long v8, v8

    mul-long v8, v8, v21

    add-long/2addr v3, v8

    aget v8, v5, v20

    int-to-long v8, v8

    add-long/2addr v8, v3

    aget v3, v5, v19

    int-to-long v10, v3

    move-wide v4, v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    move-object/from16 v1, p2

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 290
    throw v0
.end method

.method private static fetchQq(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 412
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/soso/fcgi-bin/client_search_cp?format=json&n=6&w="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    .line 413
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 412
    const-string v2, "c.y.qq.com"

    const-string v3, "https://y.qq.com/"

    const/high16 v5, 0x40000

    const/4 v9, 0x4

    move-object/from16 v6, p1

    move-wide/from16 v7, p2

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->online(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 414
    const-string v10, "code"

    const/4 v11, 0x0

    invoke-static {v1, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->business(Lorg/json/JSONObject;Ljava/lang/String;I)V

    .line 415
    const-string v2, "data"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_60

    move-object v1, v2

    goto :goto_66

    :cond_60
    const-string v3, "song"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 416
    :goto_66
    if-nez v1, :cond_69

    goto :goto_6f

    :cond_69
    const-string v2, "list"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 417
    :goto_6f
    if-eqz v2, :cond_11b

    .line 418
    if-nez v2, :cond_75

    move v1, v11

    goto :goto_7e

    :cond_75
    const/4 v1, 0x6

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    :goto_7e
    new-array v3, v1, [Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    .line 419
    move v4, v11

    :goto_81
    if-ge v4, v1, :cond_cf

    .line 420
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_8a

    goto :goto_cc

    .line 421
    :cond_8a
    const-string v6, "interval"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    cmp-long v6, v12, v7

    if-lez v6, :cond_a1

    const-wide/32 v14, 0x20c49b

    cmp-long v6, v12, v14

    if-gtz v6, :cond_a1

    const-wide/16 v6, 0x3e8

    mul-long v7, v12, v6

    :cond_a1
    move-wide/from16 v17, v7

    .line 422
    new-instance v12, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    const-string v6, "songmid"

    const/16 v7, 0x80

    invoke-static {v5, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    const-string v6, "songname"

    const/16 v7, 0x200

    invoke-static {v5, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    const-string v6, "singer"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->names(Lorg/json/JSONArray;)[Ljava/lang/String;

    move-result-object v15

    .line 423
    const-string v6, "albumname"

    invoke-static {v5, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v16

    const/16 v19, 0x0

    invoke-direct/range {v12 .. v19}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    aput-object v12, v3, v4

    .line 419
    :goto_cc
    add-int/lit8 v4, v4, 0x1

    goto :goto_81

    .line 425
    :cond_cf
    if-nez v2, :cond_d3

    move v1, v11

    goto :goto_d7

    :cond_d3
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_d7
    move-object/from16 v6, p1

    invoke-static {v3, v1, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->choose([Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    move-result-object v0

    .line 426
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/lyric/fcgi-bin/fcg_query_lyric_new.fcg?songmid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&g_tk=5381&format=json&loginUin=0&hostUin=0&inCharset=utf8&outCharset=utf-8&notice=0&platform=yqq.json&needNewCode=0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x60000

    const/4 v9, 0x4

    const-string v2, "c.y.qq.com"

    const-string v3, "https://y.qq.com/"

    move-wide/from16 v7, p2

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->online(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 429
    invoke-static {v0, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->business(Lorg/json/JSONObject;Ljava/lang/String;I)V

    const-string v1, "lyric"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->base64(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->document(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0

    return-object v0

    .line 417
    :cond_11b
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x4

    const/16 v3, 0xc8

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v1
.end method

.method private static fetchSoda(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 472
    move-object/from16 v1, p0

    const-string v13, "lyric"

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->trustedSodaId(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Ljava/lang/String;

    move-result-object v14

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    .line 473
    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1

    move-wide v7, v4

    if-nez v14, :cond_15

    move-wide v5, v2

    goto :goto_16

    :cond_15
    move-wide v5, v7

    :goto_16
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    const-string v4, "session-metadata-"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_22

    :cond_21
    move-wide v7, v2

    :goto_22
    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const/4 v3, 0x7

    const/4 v4, 0x0

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 474
    const-string v10, "track"

    const-wide/16 v17, 0x7d0

    const-string v11, "status_code"

    const/16 v19, 0x0

    const/4 v12, 0x0

    if-eqz v14, :cond_160

    .line 475
    move v2, v12

    :goto_39
    const/4 v0, 0x2

    if-ge v2, v0, :cond_15c

    .line 476
    sub-long v3, p2, v17

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    const-wide/16 v7, 0x9c4

    add-long/2addr v5, v7

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    .line 477
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    cmp-long v0, v3, v7

    if-ltz v0, :cond_56

    move-object/from16 v26, v10

    move-object v13, v11

    goto/16 :goto_15f

    .line 479
    :cond_56
    if-nez v2, :cond_5b

    :try_start_58
    const-string v0, "api.qishui.com"

    goto :goto_5d

    :cond_5b
    const-string v0, "beta-luna.douyin.com"

    :goto_5d
    const-string v3, "https://www.qishui.com/"

    .line 480
    if-nez v2, :cond_7f

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/luna/pc/track_v2?track_id="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v14}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "&media_type=track&aid=386088&device_platform=web&channel=pc_web"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_9c

    .line 481
    :cond_7f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/luna/h5/seo_track?track_id="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v14}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "&device_platform=web"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_9c
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_9c} :catch_119

    :goto_9c
    nop

    .line 479
    const/high16 v5, 0x60000

    const/4 v9, 0x3

    move-object/from16 v6, p1

    move/from16 v20, v2

    move-object v2, v0

    :try_start_a5
    invoke-static/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->online(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 482
    invoke-static {v0, v11, v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->business(Lorg/json/JSONObject;Ljava/lang/String;I)V
    :try_end_b0
    .catch Ljava/io/IOException; {:try_start_a5 .. :try_end_b0} :catch_115

    .line 483
    move/from16 v2, v20

    if-nez v2, :cond_b6

    move-object v3, v0

    goto :goto_bc

    :cond_b6
    :try_start_b6
    const-string v3, "seo_track"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 484
    :goto_bc
    if-nez v3, :cond_c1

    move-object/from16 v4, v19

    goto :goto_c5

    :cond_c1
    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 485
    :goto_c5
    const/4 v5, 0x1

    new-array v7, v5, [Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->sodaCandidate(Lorg/json/JSONObject;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    move-result-object v4

    aput-object v4, v7, v12

    invoke-static {v7, v5, v1, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->choose([Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    move-result-object v4

    .line 486
    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10a

    .line 487
    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 488
    if-nez v3, :cond_e4

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 489
    :cond_e4
    if-nez v3, :cond_e9

    move-object/from16 v0, v19

    goto :goto_f1

    :cond_e9
    const-string v0, "content"

    const/high16 v4, 0x10000

    invoke-static {v3, v0, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 490
    :goto_f1
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->sodaContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 491
    if-eqz v0, :cond_fc

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->document(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0

    return-object v0

    .line 492
    :cond_fc
    new-instance v20, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v21, 0x2

    const/16 v22, 0xc8

    invoke-direct/range {v20 .. v25}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v20

    .line 486
    :cond_10a
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "identity_mismatch"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_113
    .catch Ljava/io/IOException; {:try_start_b6 .. :try_end_113} :catch_113

    .line 493
    :catch_113
    move-exception v0

    goto :goto_11c

    :catch_115
    move-exception v0

    move/from16 v2, v20

    goto :goto_11c

    :catch_119
    move-exception v0

    move-object/from16 v6, p1

    .line 494
    :goto_11c
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->failureReason(Ljava/lang/Exception;)I

    move-result v4

    int-to-long v5, v2

    move-object v3, v10

    const-wide/16 v9, 0x0

    move-object v7, v11

    move v8, v12

    const-wide/16 v11, 0x0

    move-object/from16 v20, v3

    const/16 v3, 0x8

    move-object/from16 v21, v7

    move/from16 v22, v8

    const-wide/16 v7, 0x0

    move-object/from16 v23, v13

    move-object/from16 v26, v20

    move-object/from16 v13, v21

    move/from16 v20, v2

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 495
    const-string v2, "cancelled"

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15b

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v2

    if-nez v2, :cond_15b

    .line 475
    add-int/lit8 v2, v20, 0x1

    move-object v11, v13

    move-object/from16 v13, v23

    move-object/from16 v10, v26

    const/4 v12, 0x0

    goto/16 :goto_39

    .line 495
    :cond_15b
    throw v0

    .line 475
    :cond_15c
    move-object/from16 v26, v10

    move-object v13, v11

    .line 500
    :goto_15f
    goto :goto_163

    .line 474
    :cond_160
    move-object/from16 v26, v10

    move-object v13, v11

    .line 502
    :goto_163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/luna/pc/search/track?q="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    .line 503
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "&cursor=0&search_method=input&aid=386088&device_platform=web&channel=pc_web"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sub-long v2, p2, v17

    const-wide/16 v5, 0xfa0

    add-long/2addr v5, v15

    .line 504
    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    .line 502
    const-string v2, "api.qishui.com"

    const-string v3, "https://www.qishui.com/"

    const/high16 v5, 0x40000

    const/4 v9, 0x3

    move-object/from16 v6, p1

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->online(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 505
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c8

    const/4 v8, 0x0

    invoke-static {v0, v13, v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->business(Lorg/json/JSONObject;Ljava/lang/String;I)V

    goto :goto_1c9

    :cond_1c8
    const/4 v8, 0x0

    .line 506
    :goto_1c9
    const-string v2, "result_groups"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 507
    if-eqz v0, :cond_294

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0x10

    if-gt v2, v3, :cond_294

    .line 508
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 509
    move v3, v8

    move v12, v3

    :goto_1e0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v12, v4, :cond_23d

    .line 510
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_1ef

    move-object/from16 v4, v19

    goto :goto_1f5

    :cond_1ef
    const-string v5, "data"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 511
    :goto_1f5
    if-nez v4, :cond_1fa

    move-object/from16 v9, v26

    goto :goto_238

    :cond_1fa
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    add-int/2addr v3, v5

    .line 512
    move v5, v8

    :goto_200
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_236

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/16 v9, 0x14

    if-ge v7, v9, :cond_236

    .line 513
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_217

    move-object/from16 v7, v19

    goto :goto_21d

    :cond_217
    const-string v9, "entity"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 514
    :goto_21d
    if-nez v7, :cond_224

    move-object/from16 v7, v19

    move-object/from16 v9, v26

    goto :goto_22a

    :cond_224
    move-object/from16 v9, v26

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    :goto_22a
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->sodaCandidate(Lorg/json/JSONObject;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 512
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v26, v9

    goto :goto_200

    :cond_236
    move-object/from16 v9, v26

    .line 509
    :goto_238
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v26, v9

    goto :goto_1e0

    .line 517
    :cond_23d
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    invoke-static {v0, v3, v1, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->choose([Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    move-result-object v0

    .line 518
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    const-string v3, "[0-9]{6,24}"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_288

    .line 519
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/share/track?track_id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x100000

    const/4 v9, 0x3

    const-string v2, "www.qishui.com"

    const-string v3, "https://www.qishui.com/"

    move-wide/from16 v7, p2

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->online(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;

    move-result-object v0

    .line 520
    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->sodaPage(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->document(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0

    return-object v0

    .line 518
    :cond_288
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x4

    const/16 v3, 0xc8

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v1

    .line 507
    :cond_294
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v3, 0x4

    const/16 v4, 0xc8

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2
.end method

.method private static get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1031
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

    .line 125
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

    .line 130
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

    .line 147
    const-wide/16 v0, 0x3

    div-long v0, p0, v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 148
    cmp-long v2, v0, v2

    if-nez v2, :cond_f

    return-wide p0

    .line 149
    :cond_f
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    long-to-double v0, v0

    mul-double/2addr v2, v0

    double-to-long v0, v2

    .line 150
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

.method private static json(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 344
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    .line 345
    :catch_6
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/16 v2, 0xc8

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0
.end method

.method private static lrclibServiceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    .registers 12

    .line 159
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 160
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

    .line 755
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 756
    const-string p0, "code"

    const/16 v1, 0xc8

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 757
    if-eqz v5, :cond_17

    if-ne v5, v1, :cond_12

    goto :goto_17

    :cond_12
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->businessFailure(I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    throw p0

    .line 758
    :cond_17
    :goto_17
    const-string p0, "nolyric"

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_7b

    .line 760
    const-string p0, "uncollected"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_70

    .line 762
    const-string p0, "lrc"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lyricField(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 763
    if-nez p0, :cond_32

    const/4 v2, 0x0

    goto :goto_36

    :cond_32
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v2

    .line 764
    :goto_36
    const/4 v3, 0x1

    if-eqz v2, :cond_45

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v4

    if-nez v4, :cond_45

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    invoke-direct {v0, p0, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;-><init>(Ljava/lang/String;Z)V

    return-object v0

    .line 765
    :cond_45
    const-string v4, "yrc"

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lyricField(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->yrcToLrc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 766
    if-eqz v0, :cond_5d

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v4

    if-eqz v4, :cond_5d

    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    invoke-direct {p0, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;-><init>(Ljava/lang/String;Z)V

    return-object p0

    .line 767
    :cond_5d
    if-eqz v2, :cond_65

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;-><init>(Ljava/lang/String;Z)V

    return-object v0

    .line 768
    :cond_65
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v4, 0xc8

    const-wide/16 v6, 0x0

    const/4 v3, 0x4

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2

    .line 761
    :cond_70
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v4, 0xc8

    const-wide/16 v6, 0x0

    const/4 v3, 0x3

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2

    .line 759
    :cond_7b
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v4, 0xc8

    const-wide/16 v6, 0x0

    const/4 v3, 0x2

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2
    :try_end_86
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_86} :catch_86

    .line 769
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

    .line 773
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 774
    const/4 p1, 0x0

    if-nez p0, :cond_9

    move-object p0, p1

    goto :goto_f

    :cond_9
    const-string v0, "lyric"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 775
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

    .line 815
    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const-string v0, "name"

    const-string v3, ""

    new-instance v4, Lorg/json/JSONObject;

    move-object/from16 v5, p0

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 816
    const-string v5, "code"

    const/16 v6, 0xc8

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 817
    if-ne v5, v6, :cond_2cd

    .line 818
    const-string v5, "result"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 819
    if-nez v4, :cond_23

    const/4 v4, 0x0

    goto :goto_29

    :cond_23
    const-string v5, "songs"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 820
    :goto_29
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 821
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

    .line 823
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

    .line 824
    if-eqz v4, :cond_2a8

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-eqz v13, :cond_2a8

    .line 828
    nop

    .line 829
    new-array v13, v10, [J

    .line 830
    new-array v14, v10, [Lorg/json/JSONObject;

    .line 831
    nop

    .line 832
    nop

    .line 833
    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v15}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 p0, v7

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_73
    .catchall {:try_start_4a .. :try_end_73} :catchall_2ba

    .line 834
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
    .catchall {:try_start_8b .. :try_end_93} :catchall_2b8

    if-ge v8, v11, :cond_1f5

    .line 835
    const/16 v11, 0xd

    :try_start_97
    aget v12, p2, v11

    add-int/lit8 v12, v12, 0x1

    aput v12, p2, v11

    .line 836
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 837
    if-eqz v11, :cond_1d4

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_bf

    move-object/from16 v38, v0

    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    goto/16 :goto_1e0

    .line 838
    :cond_bf
    const/16 v12, 0xe

    aget v24, p2, v12

    add-int/lit8 v24, v24, 0x1

    aput v24, p2, v12

    .line 839
    const-string v12, "id"
    :try_end_c9
    .catchall {:try_start_97 .. :try_end_c9} :catchall_1f0

    move-object/from16 v29, v4

    move-object/from16 v30, v5

    const-wide/16 v4, 0x0

    :try_start_cf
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

    .line 840
    const-string v10, "artists"

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 841
    if-nez v10, :cond_f3

    const-string v10, "ar"

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 842
    :cond_f3
    const-wide/16 v27, 0x0

    cmp-long v12, v31, v27

    if-lez v12, :cond_1cf

    cmp-long v12, v4, v27

    if-lez v12, :cond_1cf

    const-wide/32 v12, 0x7fffffff

    cmp-long v12, v4, v12

    if-gtz v12, :cond_1cf

    if-eqz v10, :cond_1cf

    .line 843
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-eqz v12, :cond_1cc

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v12

    const/16 v13, 0x10

    if-le v12, v13, :cond_118

    move-object/from16 v38, v0

    goto/16 :goto_1d1

    .line 844
    :cond_118
    const/16 v12, 0xf

    aget v14, p2, v12

    add-int/lit8 v14, v14, 0x1

    aput v14, p2, v12

    .line 845
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 846
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v14

    new-array v14, v14, [Ljava/lang/String;

    .line 847
    nop

    .line 848
    move/from16 v25, p0

    move/from16 v24, v13

    move/from16 v13, v25

    :goto_132
    move-wide/from16 v36, v4

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v13, v4, :cond_16e

    .line 849
    invoke-virtual {v10, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 850
    if-nez v4, :cond_142

    move-object v4, v3

    goto :goto_146

    :cond_142
    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 851
    :goto_146
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    move-object/from16 v38, v0

    const/16 v0, 0x200

    if-gt v5, v0, :cond_166

    .line 852
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 853
    aput-object v4, v14, v13

    .line 854
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    or-int v25, v25, v4

    .line 855
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 848
    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v4, v36

    move-object/from16 v0, v38

    goto :goto_132

    .line 851
    :cond_166
    new-instance v0, Ljava/io/IOException;

    const-string v3, "artist_bound"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 857
    :cond_16e
    move-object/from16 v38, v0

    invoke-virtual {v7, v12}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_182

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v0, v14}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->artistMatches(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17f

    goto :goto_182

    :cond_17f
    move/from16 v0, p0

    goto :goto_184

    :cond_182
    :goto_182
    move/from16 v0, v21

    :goto_184
    or-int v0, v25, v0

    .line 858
    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long v4, v36, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    .line 859
    if-nez v0, :cond_195

    move/from16 v24, v21

    move/from16 v25, v24

    goto :goto_1e0

    .line 860
    :cond_195
    aget v0, p2, v24

    add-int/lit8 v0, v0, 0x1

    aput v0, p2, v24

    .line 861
    const-wide/16 v12, 0x1f40

    cmp-long v0, v4, v12

    if-lez v0, :cond_1a8

    move/from16 v24, v21

    move/from16 v25, v24

    move/from16 v26, v25

    goto :goto_1e0

    .line 862
    :cond_1a8
    const/16 v0, 0x11

    aget v10, p2, v0

    add-int/lit8 v10, v10, 0x1

    aput v10, p2, v0

    .line 863
    cmp-long v0, v4, v18

    if-gez v0, :cond_1ba

    move/from16 v9, p0

    move-wide/from16 v18, v4

    move-wide/from16 v22, v31

    .line 864
    :cond_1ba
    cmp-long v0, v4, v18

    if-nez v0, :cond_1c5

    aput-wide v31, v34, v9

    add-int/lit8 v0, v9, 0x1

    aput-object v11, v35, v9

    move v9, v0

    :cond_1c5
    move/from16 v24, v21

    move/from16 v25, v24

    move/from16 v26, v25

    goto :goto_1e0

    .line 843
    :cond_1cc
    move-object/from16 v38, v0

    goto :goto_1d1

    .line 842
    :cond_1cf
    move-object/from16 v38, v0

    .line 834
    :goto_1d1
    move/from16 v24, v21

    goto :goto_1e0

    .line 837
    :cond_1d4
    move-object/from16 v38, v0

    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    .line 834
    :goto_1e0
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v29

    move-object/from16 v5, v30

    move/from16 v10, v33

    move-object/from16 v13, v34

    move-object/from16 v14, v35

    move-object/from16 v0, v38

    goto/16 :goto_8b

    .line 888
    :catchall_1f0
    move-exception v0

    move-object/from16 v29, v4

    goto/16 :goto_2bd

    .line 866
    :cond_1f5
    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    .line 867
    move/from16 v0, p0

    move v3, v0

    :goto_202
    if-ge v0, v9, :cond_228

    .line 868
    nop

    .line 869
    move/from16 v4, p0

    move v5, v4

    :goto_208
    if-ge v4, v0, :cond_221

    aget-wide v7, v34, v4

    aget-wide v10, v34, v0
    :try_end_20e
    .catchall {:try_start_cf .. :try_end_20e} :catchall_21b

    cmp-long v7, v7, v10

    if-nez v7, :cond_215

    move/from16 v7, v21

    goto :goto_217

    :cond_215
    move/from16 v7, p0

    :goto_217
    or-int/2addr v5, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_208

    .line 888
    :catchall_21b
    move-exception v0

    move-object v3, v0

    move-object/from16 v4, v29

    goto/16 :goto_2be

    .line 870
    :cond_221
    if-nez v5, :cond_225

    add-int/lit8 v3, v3, 0x1

    .line 867
    :cond_225
    add-int/lit8 v0, v0, 0x1

    goto :goto_202

    .line 872
    :cond_228
    :try_start_228
    aput v3, v6, p0
    :try_end_22a
    .catchall {:try_start_228 .. :try_end_22a} :catchall_2a4

    .line 873
    move/from16 v0, v21

    if-le v3, v0, :cond_230

    const/4 v0, 0x1

    goto :goto_232

    :cond_230
    move/from16 v0, p0

    .line 874
    :goto_232
    if-eqz v0, :cond_250

    .line 875
    :try_start_234
    aput v33, v6, v16

    .line 876
    move-object/from16 v3, v30

    move-object/from16 v4, v34

    move-object/from16 v5, v35

    invoke-static {v5, v4, v9, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumChoice([Lorg/json/JSONObject;[JILjava/lang/String;[I)J

    move-result-wide v3

    .line 877
    const-wide/16 v27, 0x0

    cmp-long v5, v3, v27

    if-lez v5, :cond_24d

    aput v20, v6, v16

    move/from16 v7, p0

    move-wide/from16 v22, v3

    goto :goto_24e

    :cond_24d
    move v7, v0

    .line 878
    :goto_24e
    move v0, v7

    goto :goto_25a

    :cond_250
    const-wide/16 v27, 0x0

    cmp-long v3, v22, v27

    if-lez v3, :cond_25a

    const/16 v21, 0x1

    aput v21, v6, v16
    :try_end_25a
    .catchall {:try_start_234 .. :try_end_25a} :catchall_21b

    .line 879
    :cond_25a
    :goto_25a
    const-wide/16 v27, 0x0

    cmp-long v3, v22, v27

    if-nez v3, :cond_262

    const/4 v9, 0x1

    goto :goto_269

    :cond_262
    if-eqz v0, :cond_267

    move/from16 v9, v20

    goto :goto_269

    :cond_267
    move/from16 v9, v33

    :goto_269
    :try_start_269
    aput v9, p2, v17
    :try_end_26b
    .catchall {:try_start_269 .. :try_end_26b} :catchall_2a4

    .line 880
    if-nez v3, :cond_286

    :try_start_26d
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "candidate_mismatch"

    .line 881
    if-eqz v24, :cond_280

    .line 882
    if-eqz v25, :cond_27d

    .line 883
    if-nez v26, :cond_27a

    const/16 v4, 0x20

    goto :goto_282

    .line 884
    :cond_27a
    const/16 v4, 0x21

    goto :goto_282

    .line 882
    :cond_27d
    const/16 v4, 0x1f

    goto :goto_282

    .line 881
    :cond_280
    const/16 v4, 0x1e

    .line 884
    :goto_282
    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_286
    .catchall {:try_start_26d .. :try_end_286} :catchall_21b

    .line 885
    :cond_286
    if-nez v0, :cond_29a

    .line 886
    nop

    .line 888
    :try_start_289
    aget v0, p2, v17

    move-object/from16 v4, v29

    invoke-static {v2, v4, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lorg/json/JSONArray;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    :try_end_290
    .catchall {:try_start_289 .. :try_end_290} :catchall_291

    goto :goto_292

    .line 889
    :catchall_291
    move-exception v0

    :goto_292
    nop

    .line 890
    :try_start_293
    invoke-static {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->albumTie(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    :try_end_296
    .catchall {:try_start_293 .. :try_end_296} :catchall_297

    .line 891
    :goto_296
    goto :goto_299

    :catchall_297
    move-exception v0

    goto :goto_296

    .line 886
    :goto_299
    return-wide v22

    .line 885
    :cond_29a
    move-object/from16 v4, v29

    :try_start_29c
    new-instance v0, Ljava/io/IOException;

    const-string v3, "ambiguous_candidate"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 888
    :catchall_2a4
    move-exception v0

    move-object/from16 v4, v29

    goto :goto_2bd

    .line 824
    :cond_2a8
    const/16 v17, 0x12

    .line 825
    const/16 v21, 0x1

    aput v21, p2, v17

    .line 826
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "search_empty"

    const/16 v5, 0x1d

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_2b8
    .catchall {:try_start_29c .. :try_end_2b8} :catchall_2b8

    .line 888
    :catchall_2b8
    move-exception v0

    goto :goto_2bd

    :catchall_2ba
    move-exception v0

    const/16 v17, 0x12

    :goto_2bd
    move-object v3, v0

    :goto_2be
    :try_start_2be
    aget v0, p2, v17

    invoke-static {v2, v4, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lorg/json/JSONArray;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    :try_end_2c3
    .catchall {:try_start_2be .. :try_end_2c3} :catchall_2c4

    goto :goto_2c5

    .line 889
    :catchall_2c4
    move-exception v0

    :goto_2c5
    nop

    .line 890
    :try_start_2c6
    invoke-static {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->albumTie(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    :try_end_2c9
    .catchall {:try_start_2c6 .. :try_end_2c9} :catchall_2ca

    .line 891
    :goto_2c9
    goto :goto_2cc

    :catchall_2ca
    move-exception v0

    goto :goto_2c9

    .line 892
    :goto_2cc
    throw v3

    .line 817
    :cond_2cd
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->businessFailure(I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object v0

    throw v0
.end method

.method private static matchLrclib(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 51
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 643
    move-object/from16 v0, p1

    new-instance v1, Lorg/json/JSONArray;

    move-object/from16 v2, p0

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 644
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-eqz v2, :cond_31a

    .line 645
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    .line 646
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 647
    const/16 v4, 0x14

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 648
    new-array v5, v4, [Lorg/json/JSONObject;

    .line 649
    new-array v6, v4, [J

    .line 650
    nop

    .line 651
    nop

    .line 652
    nop

    .line 653
    nop

    .line 654
    const-wide v8, 0x7fffffffffffffffL

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_3f
    const/16 v17, 0x0

    const-string v7, "plainLyrics"

    move-object/from16 v18, v5

    const-string v5, "syncedLyrics"

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    if-ge v10, v4, :cond_1b4

    .line 655
    invoke-virtual {v1, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 656
    if-nez v7, :cond_58

    move-object/from16 v24, v1

    move-object v6, v2

    goto/16 :goto_1a9

    .line 657
    :cond_58
    const-string v6, "trackName"

    move-object/from16 v24, v1

    const/16 v1, 0x200

    invoke-static {v7, v6, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 658
    if-eqz v6, :cond_196

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_71

    move-object v6, v2

    goto/16 :goto_197

    .line 659
    :cond_71
    nop

    .line 660
    const-string v1, "artistName"

    const/16 v6, 0x200

    invoke-static {v7, v1, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 661
    if-nez v1, :cond_92

    int-to-long v5, v10

    const-wide/16 v32, 0x0

    const-wide/16 v34, 0x0

    const/16 v26, 0x2

    const/16 v27, 0x1f

    const-wide/16 v30, 0x0

    move-object/from16 v25, p3

    move-wide/from16 v28, v5

    invoke-virtual/range {v25 .. v35}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    move-object v6, v2

    const/4 v12, 0x1

    goto/16 :goto_1a9

    .line 662
    :cond_92
    nop

    .line 663
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->artistMatches(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b7

    int-to-long v5, v10

    const-wide/16 v43, 0x0

    const-wide/16 v45, 0x0

    const/16 v37, 0x2

    const/16 v38, 0x20

    const-wide/16 v41, 0x0

    move-object/from16 v36, p3

    move-wide/from16 v39, v5

    invoke-virtual/range {v36 .. v46}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    move-object v6, v2

    const/4 v12, 0x1

    const/16 v16, 0x1

    goto/16 :goto_1a9

    .line 664
    :cond_b7
    nop

    .line 665
    const-string v1, "id"

    const-wide/16 v12, 0x0

    invoke-virtual {v7, v1, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v21

    .line 666
    const-string v1, "duration"

    move-wide/from16 v25, v12

    const-wide/high16 v12, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v7, v1, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    .line 667
    cmp-long v1, v21, v25

    if-lez v1, :cond_17e

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_17e

    invoke-static {v12, v13}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v1

    if-nez v1, :cond_17e

    const-wide/16 v25, 0x0

    cmpg-double v1, v12, v25

    if-lez v1, :cond_17e

    const-wide v25, 0x4140624dd2d0e560L    # 2147483.647

    cmpl-double v1, v12, v25

    if-lez v1, :cond_ec

    move-object v6, v2

    goto/16 :goto_17f

    .line 669
    :cond_ec
    const-wide v25, 0x408f400000000000L    # 1000.0

    mul-double v12, v12, v25

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    .line 670
    move-object v6, v2

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long v1, v12, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    const-wide/16 v25, 0x1f40

    cmp-long v1, v1, v25

    if-lez v1, :cond_11f

    int-to-long v1, v10

    move-wide/from16 v39, v1

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v12, v1

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(J)J

    move-result-wide v41

    const-wide/16 v43, 0x0

    const-wide/16 v45, 0x0

    const/16 v37, 0x2

    const/16 v38, 0x21

    move-object/from16 v36, p3

    invoke-virtual/range {v36 .. v46}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    goto/16 :goto_191

    .line 671
    :cond_11f
    nop

    .line 672
    const/high16 v1, 0x10000

    invoke-static {v7, v5, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 673
    move-object/from16 v5, v20

    invoke-static {v7, v5, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 674
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->usableLyrics(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_135

    move-object/from16 v17, v2

    goto :goto_13d

    :cond_135
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->usableLyrics(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13d

    move-object/from16 v17, v1

    .line 675
    :cond_13d
    :goto_13d
    if-nez v17, :cond_157

    int-to-long v1, v10

    const-wide/16 v43, 0x0

    const-wide/16 v45, 0x0

    const/16 v37, 0x2

    const/16 v38, 0xe

    const-wide/16 v41, 0x0

    move-object/from16 v36, p3

    move-wide/from16 v39, v1

    invoke-virtual/range {v36 .. v46}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    const/4 v12, 0x1

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/16 v16, 0x1

    goto :goto_1a9

    .line 676
    :cond_157
    nop

    .line 677
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v12, v1

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    .line 678
    cmp-long v5, v1, v8

    if-gez v5, :cond_165

    move-wide v8, v1

    const/4 v11, 0x0

    .line 679
    :cond_165
    cmp-long v1, v1, v8

    if-nez v1, :cond_179

    if-ge v11, v4, :cond_179

    .line 680
    aput-object v7, v18, v11

    add-int/lit8 v1, v11, 0x1

    aput-wide v21, v19, v11

    move v11, v1

    const/4 v12, 0x1

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x1

    goto :goto_1a9

    .line 654
    :cond_179
    const/4 v12, 0x1

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/4 v15, 0x1

    goto :goto_193

    .line 667
    :cond_17e
    move-object v6, v2

    .line 668
    :goto_17f
    int-to-long v1, v10

    const-wide/16 v43, 0x0

    const-wide/16 v45, 0x0

    const/16 v37, 0x2

    const/16 v38, 0x1f

    const-wide/16 v41, 0x0

    move-object/from16 v36, p3

    move-wide/from16 v39, v1

    invoke-virtual/range {v36 .. v46}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 654
    :goto_191
    const/4 v12, 0x1

    const/4 v13, 0x1

    :goto_193
    const/16 v16, 0x1

    goto :goto_1a9

    .line 658
    :cond_196
    move-object v6, v2

    :goto_197
    int-to-long v1, v10

    const-wide/16 v43, 0x0

    const-wide/16 v45, 0x0

    const/16 v37, 0x2

    const/16 v38, 0x1e

    const-wide/16 v41, 0x0

    move-object/from16 v36, p3

    move-wide/from16 v39, v1

    invoke-virtual/range {v36 .. v46}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 654
    :goto_1a9
    add-int/lit8 v10, v10, 0x1

    move-object v2, v6

    move-object/from16 v5, v18

    move-object/from16 v6, v19

    move-object/from16 v1, v24

    goto/16 :goto_3f

    .line 683
    :cond_1b4
    move-object/from16 v24, v1

    move-object/from16 v1, v20

    if-nez v11, :cond_1ff

    .line 684
    invoke-virtual/range {v24 .. v24}, Lorg/json/JSONArray;->length()I

    move-result v0

    int-to-long v0, v0

    int-to-long v2, v4

    const-wide/16 v43, 0x0

    const-wide/16 v45, 0x0

    const/16 v37, 0x2

    const/16 v38, 0x7

    move-object/from16 v36, p3

    move-wide/from16 v39, v0

    move-wide/from16 v41, v2

    invoke-virtual/range {v36 .. v46}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 685
    if-eqz v12, :cond_1e6

    if-eqz v13, :cond_1e6

    if-eqz v14, :cond_1e6

    if-eqz v15, :cond_1da

    goto :goto_1e6

    .line 686
    :cond_1da
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v5, 0x2

    const/16 v6, 0xc8

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v4

    .line 687
    :cond_1e6
    :goto_1e6
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    if-eqz v12, :cond_1f7

    .line 688
    if-eqz v16, :cond_1f4

    .line 689
    if-nez v13, :cond_1f1

    const/16 v1, 0x20

    goto :goto_1f9

    .line 690
    :cond_1f1
    const/16 v1, 0x21

    goto :goto_1f9

    .line 688
    :cond_1f4
    const/16 v1, 0x1f

    goto :goto_1f9

    .line 687
    :cond_1f7
    const/16 v1, 0x1e

    .line 690
    :goto_1f9
    const-string v2, "candidate_mismatch"

    invoke-direct {v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0

    .line 692
    :cond_1ff
    nop

    .line 693
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_202
    if-ge v0, v11, :cond_21f

    .line 694
    nop

    .line 695
    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_207
    if-ge v6, v0, :cond_218

    aget-wide v8, v19, v6

    aget-wide v12, v19, v0

    cmp-long v8, v8, v12

    if-nez v8, :cond_213

    const/4 v8, 0x1

    goto :goto_214

    :cond_213
    const/4 v8, 0x0

    :goto_214
    or-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_207

    .line 696
    :cond_218
    if-nez v7, :cond_21c

    add-int/lit8 v2, v2, 0x1

    .line 693
    :cond_21c
    add-int/lit8 v0, v0, 0x1

    goto :goto_202

    .line 698
    :cond_21f
    nop

    .line 699
    const/4 v0, -0x1

    const/4 v6, 0x1

    if-ne v2, v6, :cond_239

    .line 700
    const/4 v7, 0x0

    :goto_225
    if-ge v7, v11, :cond_234

    aget-wide v8, v19, v7

    const-wide/16 v21, 0x0

    cmp-long v3, v8, v21

    if-lez v3, :cond_231

    move v0, v7

    goto :goto_236

    :cond_231
    add-int/lit8 v7, v7, 0x1

    goto :goto_225

    :cond_234
    const-wide/16 v21, 0x0

    :goto_236
    const/4 v6, 0x1

    goto/16 :goto_29a

    .line 702
    :cond_239
    const-wide/16 v21, 0x0

    new-array v6, v11, [Ljava/lang/String;

    .line 703
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    const/16 v23, 0x1

    .line 704
    xor-int/lit8 v7, v7, 0x1

    const/4 v8, 0x0

    :goto_246
    if-ge v8, v11, :cond_266

    .line 705
    aget-object v9, v18, v8

    const-string v10, "albumName"

    const/16 v12, 0x200

    invoke-static {v9, v10, v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v6, v8

    .line 706
    aget-object v9, v6, v8

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    const/16 v23, 0x1

    xor-int/lit8 v9, v9, 0x1

    and-int/2addr v7, v9

    .line 704
    add-int/lit8 v8, v8, 0x1

    goto :goto_246

    .line 708
    :cond_266
    if-eqz v7, :cond_299

    .line 709
    nop

    .line 710
    move v9, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_26c
    if-ge v7, v11, :cond_293

    .line 711
    aget-object v10, v6, v7

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_277

    goto :goto_290

    .line 712
    :cond_277
    nop

    .line 713
    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_27a
    if-ge v10, v7, :cond_28b

    aget-wide v13, v19, v10

    aget-wide v15, v19, v7

    cmp-long v13, v13, v15

    if-nez v13, :cond_286

    const/4 v13, 0x1

    goto :goto_287

    :cond_286
    const/4 v13, 0x0

    :goto_287
    or-int/2addr v12, v13

    add-int/lit8 v10, v10, 0x1

    goto :goto_27a

    .line 714
    :cond_28b
    if-nez v12, :cond_290

    add-int/lit8 v8, v8, 0x1

    move v9, v7

    .line 710
    :cond_290
    :goto_290
    add-int/lit8 v7, v7, 0x1

    goto :goto_26c

    .line 716
    :cond_293
    const/4 v6, 0x1

    if-eq v8, v6, :cond_297

    goto :goto_29a

    :cond_297
    move v0, v9

    goto :goto_29a

    .line 708
    :cond_299
    const/4 v6, 0x1

    .line 719
    :goto_29a
    if-gez v0, :cond_29e

    const/16 v6, 0x15

    :cond_29e
    move/from16 v38, v6

    .line 720
    invoke-virtual/range {v24 .. v24}, Lorg/json/JSONArray;->length()I

    move-result v3

    int-to-long v6, v3

    int-to-long v3, v4

    int-to-long v8, v2

    if-gez v0, :cond_2ac

    move-wide/from16 v45, v21

    goto :goto_2b0

    :cond_2ac
    const-wide/16 v10, 0x1

    move-wide/from16 v45, v10

    .line 719
    :goto_2b0
    const/16 v37, 0x2

    move-object/from16 v36, p3

    move-wide/from16 v41, v3

    move-wide/from16 v39, v6

    move-wide/from16 v43, v8

    invoke-virtual/range {v36 .. v46}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 721
    if-ltz v0, :cond_312

    .line 722
    aget-object v2, v18, v0

    .line 723
    const/high16 v3, 0x10000

    invoke-static {v2, v5, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 724
    invoke-static {v2, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 725
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->usableLyrics(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2d3

    move-object v1, v4

    goto :goto_2dc

    :cond_2d3
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->usableLyrics(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2da

    goto :goto_2dc

    :cond_2da
    move-object/from16 v1, v17

    .line 726
    :goto_2dc
    if-eqz v1, :cond_306

    .line 727
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v2

    .line 728
    if-eqz v2, :cond_2fa

    .line 729
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v2

    if-eqz v2, :cond_2f2

    const/4 v2, 0x7

    const/16 v3, 0x2f

    move-object/from16 v4, p2

    invoke-static {v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 730
    :cond_2f2
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    aget-wide v3, v19, v0

    invoke-direct {v2, v1, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V

    return-object v2

    .line 728
    :cond_2fa
    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v6, 0x4

    const/16 v7, 0xc8

    invoke-direct/range {v5 .. v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v5

    .line 726
    :cond_306
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v7, 0x2

    const/16 v8, 0xc8

    invoke-direct/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v6

    .line 721
    :cond_312
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ambiguous_candidate"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 644
    :cond_31a
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v1, "search_empty"

    const/16 v2, 0x1d

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method private static names(Lorg/json/JSONArray;)[Ljava/lang/String;
    .registers 8

    .line 329
    const/4 v0, 0x0

    if-eqz p0, :cond_31

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-eqz v1, :cond_31

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v2, 0x10

    if-le v1, v2, :cond_12

    goto :goto_31

    .line 330
    :cond_12
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-array v2, v1, [Ljava/lang/String;

    .line 331
    const/4 v3, 0x0

    :goto_19
    if-ge v3, v1, :cond_30

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_23

    move-object v4, v0

    goto :goto_2b

    :cond_23
    const-string v5, "name"

    const/16 v6, 0x200

    invoke-static {v4, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    :goto_2b
    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 332
    :cond_30
    return-object v2

    .line 329
    :cond_31
    :goto_31
    return-object v0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 960
    const-string v0, ""

    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-le v1, v2, :cond_d

    goto :goto_1e

    .line 961
    :cond_d
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 962
    const-string v1, "[\\p{Z}\\s\\p{Punct}\u3001\uff0c\uff1b]+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 961
    return-object p0

    .line 960
    :cond_1e
    :goto_1e
    return-object v0
.end method

.method private static normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 935
    if-eqz p0, :cond_28

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-le v0, v1, :cond_11

    goto :goto_28

    .line 936
    :cond_11
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 937
    const-string v0, "[\\p{Z}\\s]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 936
    return-object p0

    .line 935
    :cond_28
    :goto_28
    const-string p0, ""

    return-object p0
.end method

.method private static objectName(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 335
    const/4 v0, 0x0

    if-nez p0, :cond_5

    move-object p0, v0

    goto :goto_9

    :cond_5
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 336
    :goto_9
    if-nez p0, :cond_c

    goto :goto_14

    :cond_c
    const-string p1, "name"

    const/16 v0, 0x200

    invoke-static {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :goto_14
    return-object v0
.end method

.method private static online(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "Mozilla/5.0 (Linux; Android 12) AppleWebKit/537.36 Chrome/134.0.0.0 Safari/537.36"

    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v5, p2

    move v7, p3

    move-object/from16 v8, p4

    move-wide/from16 v9, p5

    move/from16 v11, p7

    invoke-static/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->requestProvider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static plainResult(Ljava/lang/String;JLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 6

    .line 743
    const/4 v0, 0x7

    const/16 v1, 0x2f

    invoke-static {v0, v1, p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 744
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

    .line 1037
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 1038
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_38

    .line 1040
    :try_start_d
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->form(J)Ljava/lang/String;

    move-result-object p0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_11} :catch_2c

    .line 1041
    nop

    .line 1042
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1044
    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 1042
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

    .line 1041
    :catch_2c
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 1038
    :cond_38
    const/4 p0, 0x0

    invoke-static {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    move-result-object p0

    throw p0
.end method

.method private static preferredFailure(Ljava/io/IOException;Ljava/io/IOException;)Ljava/io/IOException;
    .registers 6

    .line 587
    if-nez p0, :cond_c

    if-nez p1, :cond_b

    new-instance p1, Ljava/io/IOException;

    const-string p0, "no_lyrics"

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :cond_b
    return-object p1

    .line 588
    :cond_c
    if-nez p1, :cond_f

    return-object p0

    .line 590
    :cond_f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryable(Ljava/io/IOException;)Z

    move-result v0

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryable(Ljava/io/IOException;)Z

    move-result v1

    if-eq v0, v1, :cond_22

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryable(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_21

    :cond_20
    move-object p0, p1

    :goto_21
    return-object p0

    .line 591
    :cond_22
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 592
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryNotBefore(Ljava/lang/Exception;)J

    move-result-wide v0

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryNotBefore(Ljava/lang/Exception;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3b

    goto :goto_3c

    :cond_3b
    move-object p0, p1

    :goto_3c
    return-object p0

    .line 595
    :cond_3d
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v0

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v1

    if-eq v0, v1, :cond_4f

    .line 596
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_4e

    move-object p0, p1

    :cond_4e
    return-object p0

    .line 598
    :cond_4f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryable(Ljava/io/IOException;)Z

    move-result v0

    if-eqz v0, :cond_56

    return-object p0

    .line 599
    :cond_56
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryable(Ljava/io/IOException;)Z

    move-result p0

    if-eqz p0, :cond_5d

    return-object p1

    .line 600
    :cond_5d
    return-object p1
.end method

.method static queryText(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 965
    const-string v0, ""

    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-le v1, v2, :cond_d

    goto :goto_1e

    .line 966
    :cond_d
    sget-object v1, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "[\\p{Cf}]"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 965
    :cond_1e
    :goto_1e
    return-object v0
.end method

.method private static releaseLrclibSlot()V
    .registers 2

    .line 635
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 636
    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibRequestActive:Z

    .line 637
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 638
    monitor-exit v0

    .line 639
    return-void

    .line 638
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_d

    throw v1
.end method

.method private static request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JZ)Ljava/lang/String;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1051
    if-eqz p10, :cond_4

    const/4 v0, 0x2

    goto :goto_5

    :cond_4
    const/4 v0, 0x1

    :goto_5
    move v11, v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-wide/from16 v9, p8

    invoke-static/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->requestProvider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static requestProvider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;JI)Ljava/lang/String;
    .registers 41
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1055
    move-object/from16 v0, p2

    move-object/from16 v1, p5

    move/from16 v2, p6

    move-object/from16 v3, p7

    move-wide/from16 v14, p8

    move/from16 v4, p10

    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 1056
    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ne v4, v5, :cond_16

    move v5, v6

    goto :goto_17

    :cond_16
    move v5, v7

    .line 1057
    :goto_17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 1058
    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    monitor-enter v10

    if-ne v4, v6, :cond_26

    :try_start_20
    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    goto :goto_2f

    :catchall_23
    move-exception v0

    goto/16 :goto_375

    :cond_26
    if-eqz v5, :cond_2b

    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    goto :goto_2f

    :cond_2b
    sget-object v11, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    aget-wide v11, v11, v4

    :goto_2f
    monitor-exit v10
    :try_end_30
    .catchall {:try_start_20 .. :try_end_30} :catchall_23

    .line 1059
    cmp-long v10, v8, v11

    if-ltz v10, :cond_352

    .line 1061
    new-instance v8, Ljava/net/URL;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v10, p0

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v10, p4

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1062
    const-string v9, "https"

    invoke-virtual {v8}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_34a

    invoke-virtual {v8}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v10, p1

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_34a

    .line 1063
    invoke-virtual {v8}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_34a

    .line 1064
    invoke-virtual {v8}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v8

    check-cast v8, Ljava/net/HttpURLConnection;

    .line 1065
    invoke-virtual {v3, v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attach(Ljava/net/HttpURLConnection;)Z

    move-result v9

    if-eqz v9, :cond_33e

    .line 1066
    nop

    .line 1067
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    .line 1069
    const/16 v9, 0xbb8

    const/16 v18, 0x1

    :try_start_81
    invoke-static {v14, v15, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1070
    const/16 v9, 0xfa0

    invoke-static {v14, v15, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v10

    invoke-virtual {v8, v10}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1071
    invoke-virtual {v8, v7}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1072
    invoke-virtual {v8, v7}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 1073
    if-nez v1, :cond_9c

    const-string v10, "GET"

    goto :goto_9e

    :cond_9c
    const-string v10, "POST"

    :goto_9e
    invoke-virtual {v8, v10}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 1074
    if-eqz v0, :cond_a8

    const-string v10, "Referer"

    invoke-virtual {v8, v10, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1075
    :cond_a8
    const-string v0, "User-Agent"

    move-object/from16 v10, p3

    invoke-virtual {v8, v0, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1076
    const-string v0, "Accept-Encoding"

    const-string v10, "identity"

    invoke-virtual {v8, v0, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1077
    const-string v0, "Cookie"

    const-string v10, ""

    invoke-virtual {v8, v0, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1078
    const-string v0, "Authorization"

    const-string v10, ""

    invoke-virtual {v8, v0, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1079
    if-eqz v1, :cond_f4

    .line 1080
    invoke-virtual {v8, v6}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 1081
    array-length v0, v1

    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 1082
    const-string v0, "Content-Type"

    const-string v10, "application/x-www-form-urlencoded; charset=UTF-8"

    invoke-virtual {v8, v0, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1083
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 1084
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v10
    :try_end_db
    .catch Ljava/io/IOException; {:try_start_81 .. :try_end_db} :catch_2f1
    .catchall {:try_start_81 .. :try_end_db} :catchall_2ed

    .line 1085
    :try_start_db
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    invoke-virtual {v10, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_e1
    .catchall {:try_start_db .. :try_end_e1} :catchall_e7

    .line 1086
    if-eqz v10, :cond_f4

    :try_start_e3
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_e6
    .catch Ljava/io/IOException; {:try_start_e3 .. :try_end_e6} :catch_2f1
    .catchall {:try_start_e3 .. :try_end_e6} :catchall_2ed

    goto :goto_f4

    .line 1084
    :catchall_e7
    move-exception v0

    move-object v1, v0

    if-eqz v10, :cond_f3

    :try_start_eb
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_ef

    goto :goto_f3

    :catchall_ef
    move-exception v0

    :try_start_f0
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f3
    :goto_f3
    throw v1

    .line 1088
    :cond_f4
    :goto_f4
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 1089
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->connect()V

    .line 1090
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 1091
    invoke-static {v14, v15, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v0

    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1092
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_108
    .catch Ljava/io/IOException; {:try_start_f0 .. :try_end_108} :catch_2f1
    .catchall {:try_start_f0 .. :try_end_108} :catchall_2ed

    .line 1093
    :try_start_108
    const-string v0, "Retry-After"

    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryDelay(Ljava/lang/String;)J

    move-result-wide v19

    .line 1094
    const/16 v0, 0x1ad

    const/16 v10, 0x1f7

    const-wide/16 v21, 0x0

    if-eq v1, v0, :cond_123

    if-eq v1, v10, :cond_123

    cmp-long v0, v19, v21

    if-lez v0, :cond_121

    goto :goto_123

    :cond_121
    move v0, v7

    goto :goto_124

    :cond_123
    :goto_123
    move v0, v6

    .line 1096
    :goto_124
    const-wide/32 v23, 0xea60

    if-eqz v0, :cond_1ac

    .line 1097
    cmp-long v11, v19, v21

    if-lez v11, :cond_130

    move-wide/from16 v10, v19

    goto :goto_139

    .line 1098
    :cond_130
    if-eqz v5, :cond_137

    if-ne v1, v10, :cond_137

    const-wide/16 v10, 0x3e8

    goto :goto_139

    :cond_137
    move-wide/from16 v10, v23

    .line 1099
    :goto_139
    if-eqz v5, :cond_145

    invoke-static {v10, v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->jitteredRetryDelay(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->extendLrclibCooldown(J)V

    move-wide/from16 p1, v10

    goto :goto_178

    .line 1100
    :cond_145
    if-ne v4, v6, :cond_14d

    invoke-static {v10, v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->extendServiceCooldown(J)V
    :try_end_14a
    .catch Ljava/io/IOException; {:try_start_108 .. :try_end_14a} :catch_2e8
    .catchall {:try_start_108 .. :try_end_14a} :catchall_2e3

    move-wide/from16 p1, v10

    goto :goto_178

    .line 1101
    :cond_14d
    :try_start_14d
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    monitor-enter v5
    :try_end_150
    .catch Ljava/io/IOException; {:try_start_14d .. :try_end_150} :catch_1a4
    .catchall {:try_start_14d .. :try_end_150} :catchall_19c

    :try_start_150
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    sget-object v13, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    aget-wide v6, v13, v4

    .line 1102
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v26

    const-wide v28, 0x7fffffffffffffffL

    sub-long v26, v28, v26

    cmp-long v13, v10, v26

    if-lez v13, :cond_16a

    :goto_165
    move-wide/from16 p1, v10

    move-wide/from16 v9, v28

    goto :goto_171

    :cond_16a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v26

    add-long v28, v26, v10

    goto :goto_165

    .line 1101
    :goto_171
    invoke-static {v6, v7, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    aput-wide v6, v12, v4

    .line 1102
    monitor-exit v5
    :try_end_178
    .catchall {:try_start_150 .. :try_end_178} :catchall_195

    .line 1103
    :goto_178
    move-object v4, v8

    int-to-long v8, v1

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    move-object v5, v4

    const/4 v4, 0x4

    move-object v6, v5

    const/16 v5, 0x2e

    move/from16 p0, v0

    move-object/from16 p10, v6

    const/16 v0, 0xfa0

    const/16 v25, 0x1

    move-wide/from16 v6, p1

    :try_start_18d
    invoke-virtual/range {v3 .. v13}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V
    :try_end_190
    .catch Ljava/io/IOException; {:try_start_18d .. :try_end_190} :catch_193
    .catchall {:try_start_18d .. :try_end_190} :catchall_191

    goto :goto_1b3

    .line 1137
    :catchall_191
    move-exception v0

    goto :goto_19f

    .line 1130
    :catch_193
    move-exception v0

    goto :goto_1a7

    .line 1102
    :catchall_195
    move-exception v0

    move-object/from16 p10, v8

    :goto_198
    :try_start_198
    monitor-exit v5
    :try_end_199
    .catchall {:try_start_198 .. :try_end_199} :catchall_19a

    :try_start_199
    throw v0
    :try_end_19a
    .catch Ljava/io/IOException; {:try_start_199 .. :try_end_19a} :catch_193
    .catchall {:try_start_199 .. :try_end_19a} :catchall_191

    :catchall_19a
    move-exception v0

    goto :goto_198

    .line 1137
    :catchall_19c
    move-exception v0

    move-object/from16 p10, v8

    :goto_19f
    move-object/from16 v12, p10

    move v7, v1

    goto/16 :goto_2dc

    .line 1130
    :catch_1a4
    move-exception v0

    move-object/from16 p10, v8

    :goto_1a7
    move-object/from16 v12, p10

    move v7, v1

    goto/16 :goto_2e1

    .line 1096
    :cond_1ac
    move/from16 p0, v0

    move/from16 v25, v6

    move-object/from16 p10, v8

    move v0, v9

    .line 1105
    :goto_1b3
    const/16 v4, 0xc8

    if-eq v1, v4, :cond_202

    .line 1106
    if-eqz p0, :cond_1dc

    :try_start_1b9
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    :try_end_1bb
    .catch Ljava/io/IOException; {:try_start_1b9 .. :try_end_1bb} :catch_1d8
    .catchall {:try_start_1b9 .. :try_end_1bb} :catchall_1d4

    cmp-long v2, v19, v21

    if-lez v2, :cond_1c0

    goto :goto_1c2

    :cond_1c0
    move-wide/from16 v19, v23

    :goto_1c2
    const/4 v2, 0x6

    const/4 v4, 0x0

    move-object/from16 p0, v0

    move/from16 p2, v1

    move/from16 p1, v2

    move/from16 p3, v4

    move-wide/from16 p4, v19

    :try_start_1ce
    invoke-direct/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V
    :try_end_1d1
    .catch Ljava/io/IOException; {:try_start_1ce .. :try_end_1d1} :catch_1fd
    .catchall {:try_start_1ce .. :try_end_1d1} :catchall_1f8

    move/from16 v7, p2

    :try_start_1d3
    throw v0

    .line 1137
    :catchall_1d4
    move-exception v0

    move v7, v1

    goto/16 :goto_2da

    .line 1130
    :catch_1d8
    move-exception v0

    move v7, v1

    goto/16 :goto_2df

    .line 1107
    :cond_1dc
    move v7, v1

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    :try_end_1df
    .catch Ljava/io/IOException; {:try_start_1d3 .. :try_end_1df} :catch_2de
    .catchall {:try_start_1d3 .. :try_end_1df} :catchall_2d9

    const/16 v1, 0x1f4

    if-lt v7, v1, :cond_1e6

    move/from16 v6, v25

    goto :goto_1e7

    :cond_1e6
    const/4 v6, 0x5

    :goto_1e7
    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    move-object/from16 p0, v0

    move/from16 p3, v1

    move-wide/from16 p4, v4

    move/from16 p1, v6

    move/from16 p2, v7

    :try_start_1f4
    invoke-direct/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V
    :try_end_1f7
    .catch Ljava/io/IOException; {:try_start_1f4 .. :try_end_1f7} :catch_1fd
    .catchall {:try_start_1f4 .. :try_end_1f7} :catchall_1f8

    :try_start_1f7
    throw v0

    .line 1137
    :catchall_1f8
    move-exception v0

    move/from16 v7, p2

    goto/16 :goto_2da

    .line 1130
    :catch_1fd
    move-exception v0

    move/from16 v7, p2

    goto/16 :goto_2df

    .line 1109
    :cond_202
    move v7, v1

    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 1110
    invoke-virtual/range {p10 .. p10}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v4

    .line 1111
    int-to-long v8, v2

    cmp-long v1, v4, v8

    if-gtz v1, :cond_2bc

    .line 1112
    invoke-virtual/range {p10 .. p10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_213
    .catch Ljava/io/IOException; {:try_start_1f7 .. :try_end_213} :catch_2de
    .catchall {:try_start_1f7 .. :try_end_213} :catchall_2d9

    .line 1113
    :try_start_213
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    const/16 v5, 0x2000

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_21e
    .catchall {:try_start_213 .. :try_end_21e} :catchall_2ac

    .line 1114
    const/16 v5, 0x1000

    :try_start_220
    new-array v5, v5, [B
    :try_end_222
    .catchall {:try_start_220 .. :try_end_222} :catchall_299

    .line 1115
    const/4 v6, 0x0

    const/4 v8, 0x0

    .line 1117
    :goto_224
    :try_start_224
    invoke-static {v14, v15, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timeout(JILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)I

    move-result v9
    :try_end_228
    .catchall {:try_start_224 .. :try_end_228} :catchall_294

    move-object/from16 v12, p10

    :try_start_22a
    invoke-virtual {v12, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1118
    invoke-virtual {v1, v5}, Ljava/io/InputStream;->read([B)I

    move-result v9

    .line 1119
    if-gez v9, :cond_268

    .line 1126
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V
    :try_end_236
    .catchall {:try_start_22a .. :try_end_236} :catchall_292

    .line 1127
    nop

    .line 1128
    :try_start_237
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_242
    .catchall {:try_start_237 .. :try_end_242} :catchall_266

    .line 1129
    :try_start_242
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_245
    .catchall {:try_start_242 .. :try_end_245} :catchall_264

    if-eqz v1, :cond_24a

    :try_start_247
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_24a
    .catch Ljava/io/IOException; {:try_start_247 .. :try_end_24a} :catch_2d7
    .catchall {:try_start_247 .. :try_end_24a} :catchall_323

    .line 1137
    :cond_24a
    int-to-long v4, v7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long v1, v1, v16

    int-to-long v8, v6

    const-wide/16 v10, 0x0

    move-wide v6, v1

    const/4 v2, 0x3

    move-object v1, v3

    move/from16 v3, v18

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 1138
    move-object v3, v1

    invoke-virtual {v3, v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1128
    return-object v0

    .line 1112
    :catchall_264
    move-exception v0

    goto :goto_2b0

    :catchall_266
    move-exception v0

    goto :goto_29d

    .line 1120
    :cond_268
    if-nez v9, :cond_26d

    move-object/from16 p10, v12

    goto :goto_224

    .line 1121
    :cond_26d
    add-int v8, v6, v9

    .line 1122
    nop

    .line 1123
    if-gt v8, v2, :cond_27a

    .line 1124
    const/4 v6, 0x0

    :try_start_273
    invoke-virtual {v4, v5, v6, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 1125
    move v6, v8

    move-object/from16 p10, v12

    goto :goto_224

    .line 1123
    :cond_27a
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    :try_end_27c
    .catchall {:try_start_273 .. :try_end_27c} :catchall_292

    const/4 v2, 0x0

    const-wide/16 v5, 0x0

    const/4 v9, 0x4

    move-object/from16 p0, v0

    move/from16 p3, v2

    move-wide/from16 p4, v5

    move/from16 p2, v7

    move/from16 p1, v9

    :try_start_28a
    invoke-direct/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V
    :try_end_28d
    .catchall {:try_start_28a .. :try_end_28d} :catchall_28e

    :try_start_28d
    throw v0
    :try_end_28e
    .catchall {:try_start_28d .. :try_end_28e} :catchall_292

    .line 1112
    :catchall_28e
    move-exception v0

    move/from16 v7, p2

    goto :goto_297

    :catchall_292
    move-exception v0

    goto :goto_297

    :catchall_294
    move-exception v0

    move-object/from16 v12, p10

    :goto_297
    move-object v2, v0

    goto :goto_29f

    :catchall_299
    move-exception v0

    move-object/from16 v12, p10

    const/4 v6, 0x0

    :goto_29d
    move-object v2, v0

    move v8, v6

    :goto_29f
    :try_start_29f
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2a2
    .catchall {:try_start_29f .. :try_end_2a2} :catchall_2a3

    goto :goto_2a7

    :catchall_2a3
    move-exception v0

    :try_start_2a4
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2a7
    throw v2
    :try_end_2a8
    .catchall {:try_start_2a4 .. :try_end_2a8} :catchall_2a8

    :catchall_2a8
    move-exception v0

    move-object v2, v0

    move v6, v8

    goto :goto_2b1

    :catchall_2ac
    move-exception v0

    move-object/from16 v12, p10

    const/4 v6, 0x0

    :goto_2b0
    move-object v2, v0

    :goto_2b1
    if-eqz v1, :cond_2bb

    :try_start_2b3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2b6
    .catchall {:try_start_2b3 .. :try_end_2b6} :catchall_2b7

    goto :goto_2bb

    :catchall_2b7
    move-exception v0

    :try_start_2b8
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2bb
    :goto_2bb
    throw v2

    .line 1111
    :cond_2bc
    move-object/from16 v12, p10

    const/4 v6, 0x0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    :try_end_2c1
    .catch Ljava/io/IOException; {:try_start_2b8 .. :try_end_2c1} :catch_2d7
    .catchall {:try_start_2b8 .. :try_end_2c1} :catchall_323

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v2, 0x4

    move-object/from16 p0, v0

    move/from16 p3, v1

    move/from16 p1, v2

    move-wide/from16 p4, v4

    move/from16 p2, v7

    :try_start_2cf
    invoke-direct/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V
    :try_end_2d2
    .catch Ljava/io/IOException; {:try_start_2cf .. :try_end_2d2} :catch_2d3
    .catchall {:try_start_2cf .. :try_end_2d2} :catchall_31e

    :try_start_2d2
    throw v0
    :try_end_2d3
    .catch Ljava/io/IOException; {:try_start_2d2 .. :try_end_2d3} :catch_2d7
    .catchall {:try_start_2d2 .. :try_end_2d3} :catchall_323

    .line 1130
    :catch_2d3
    move-exception v0

    move/from16 v7, p2

    goto :goto_2f4

    :catch_2d7
    move-exception v0

    goto :goto_2f4

    .line 1137
    :catchall_2d9
    move-exception v0

    :goto_2da
    move-object/from16 v12, p10

    :goto_2dc
    const/4 v6, 0x0

    goto :goto_324

    .line 1130
    :catch_2de
    move-exception v0

    :goto_2df
    move-object/from16 v12, p10

    :goto_2e1
    const/4 v6, 0x0

    goto :goto_2f4

    .line 1137
    :catchall_2e3
    move-exception v0

    move v6, v7

    move-object v12, v8

    move v7, v1

    goto :goto_324

    .line 1130
    :catch_2e8
    move-exception v0

    move v6, v7

    move-object v12, v8

    move v7, v1

    goto :goto_2f4

    .line 1137
    :catchall_2ed
    move-exception v0

    move v6, v7

    move-object v12, v8

    goto :goto_324

    .line 1130
    :catch_2f1
    move-exception v0

    move v6, v7

    move-object v12, v8

    .line 1131
    :goto_2f4
    :try_start_2f4
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->failureReason(Ljava/lang/Exception;)I

    move-result v18

    .line 1132
    instance-of v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    if-nez v1, :cond_322

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->terminal(Ljava/io/IOException;)Z

    move-result v1

    if-nez v1, :cond_322

    .line 1133
    invoke-virtual/range {p7 .. p9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 1134
    instance-of v1, v0, Ljava/net/SocketTimeoutException;

    if-eqz v1, :cond_30a

    throw v0

    .line 1135
    :cond_30a
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    :try_end_30c
    .catchall {:try_start_2f4 .. :try_end_30c} :catchall_323

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v2, 0x1

    move-object/from16 p0, v0

    move/from16 p3, v1

    move/from16 p1, v2

    move-wide/from16 p4, v4

    move/from16 p2, v7

    :try_start_31a
    invoke-direct/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V
    :try_end_31d
    .catchall {:try_start_31a .. :try_end_31d} :catchall_31e

    :try_start_31d
    throw v0

    .line 1137
    :catchall_31e
    move-exception v0

    move/from16 v7, p2

    goto :goto_324

    .line 1132
    :cond_322
    throw v0
    :try_end_323
    .catchall {:try_start_31d .. :try_end_323} :catchall_323

    .line 1137
    :catchall_323
    move-exception v0

    :goto_324
    int-to-long v4, v7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long v1, v1, v16

    int-to-long v8, v6

    const-wide/16 v10, 0x0

    move-wide v6, v1

    const/4 v2, 0x3

    move-object v1, v3

    move/from16 v3, v18

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 1138
    move-object v3, v1

    invoke-virtual {v3, v12}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1139
    throw v0

    .line 1065
    :cond_33e
    move-object v12, v8

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance v0, Ljava/io/IOException;

    const-string v1, "cancelled"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1063
    :cond_34a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "endpoint"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1059
    :cond_352
    sub-long v4, v11, v8

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v2, 0x4

    const/16 v3, 0x2e

    const-wide/16 v6, 0x0

    move-object/from16 v1, p7

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 1060
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x6

    move-object/from16 p0, v0

    move/from16 p2, v1

    move/from16 p3, v2

    move/from16 p1, v3

    move-wide/from16 p4, v4

    invoke-direct/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 1058
    :goto_375
    :try_start_375
    monitor-exit v10
    :try_end_376
    .catchall {:try_start_375 .. :try_end_376} :catchall_23

    throw v0
.end method

.method private static retryDelay(Ljava/lang/String;)J
    .registers 19

    .line 986
    const-wide/16 v0, -0x1

    if-eqz p0, :cond_e7

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x80

    if-le v2, v3, :cond_e

    goto/16 :goto_e7

    .line 987
    :cond_e
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 988
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_19

    return-wide v0

    .line 989
    :cond_19
    nop

    .line 990
    const/4 v3, 0x0

    move v4, v3

    :goto_1c
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x30

    const/4 v7, 0x1

    if-ge v4, v5, :cond_35

    .line 991
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 992
    if-lt v5, v6, :cond_33

    const/16 v8, 0x39

    if-le v5, v8, :cond_30

    goto :goto_33

    .line 990
    :cond_30
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 992
    :cond_33
    :goto_33
    move v4, v3

    goto :goto_36

    .line 990
    :cond_35
    move v4, v7

    .line 994
    :goto_36
    const-wide/16 v8, 0x0

    const-wide v10, 0x7fffffffffffffffL

    if-eqz v4, :cond_72

    .line 995
    nop

    .line 996
    move-wide v4, v8

    :goto_41
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v3, v7, :cond_5e

    .line 997
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sub-int/2addr v7, v6

    .line 998
    int-to-long v12, v7

    sub-long v14, v10, v12

    const-wide/16 v16, 0xa

    div-long v14, v14, v16

    cmp-long v7, v4, v14

    if-lez v7, :cond_58

    return-wide v10

    .line 999
    :cond_58
    mul-long v4, v4, v16

    add-long/2addr v4, v12

    .line 996
    add-int/lit8 v3, v3, 0x1

    goto :goto_41

    .line 1001
    :cond_5e
    cmp-long v2, v4, v8

    if-gtz v2, :cond_63

    return-wide v0

    .line 1002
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

    .line 1004
    :cond_72
    const-string v4, "EEEE, dd-MMM-yy HH:mm:ss \'GMT\'"

    const-string v5, "EEE MMM d HH:mm:ss yyyy"

    const-string v6, "EEE, dd MMM yyyy HH:mm:ss \'GMT\'"

    filled-new-array {v6, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 1006
    move v5, v3

    :goto_7d
    const/4 v6, 0x3

    if-ge v5, v6, :cond_e6

    aget-object v6, v4, v5

    .line 1007
    new-instance v12, Ljava/text/SimpleDateFormat;

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v12, v6, v13}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1008
    const-string v13, "GMT"

    invoke-static {v13}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-virtual {v12, v3}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 1009
    const-string v14, "-yy "

    invoke-virtual {v6, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_b3

    .line 1011
    invoke-static {v13}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v6

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v6, v13}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v6

    .line 1012
    const/16 v13, -0x32

    invoke-virtual {v6, v7, v13}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v6}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v12, v6}, Ljava/text/SimpleDateFormat;->set2DigitYearStart(Ljava/util/Date;)V

    .line 1014
    :cond_b3
    new-instance v6, Ljava/text/ParsePosition;

    invoke-direct {v6, v3}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1015
    invoke-virtual {v12, v2, v6}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;

    move-result-object v12

    .line 1016
    if-eqz v12, :cond_e3

    invoke-virtual {v6}, Ljava/text/ParsePosition;->getIndex()I

    move-result v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v13

    if-ne v6, v13, :cond_e3

    .line 1017
    invoke-virtual {v12}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 1018
    cmp-long v6, v2, v4

    if-gtz v6, :cond_d5

    return-wide v0

    .line 1019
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

    .line 1006
    :cond_e3
    add-int/lit8 v5, v5, 0x1

    goto :goto_7d

    .line 1022
    :cond_e6
    return-wide v0

    .line 986
    :cond_e7
    :goto_e7
    return-wide v0
.end method

.method static retryNotBefore(Ljava/lang/Exception;)J
    .registers 3

    .line 105
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_b

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->retryAtElapsedMs:J

    goto :goto_d

    :cond_b
    const-wide/16 v0, 0x0

    :goto_d
    return-wide v0
.end method

.method static retryable(Ljava/io/IOException;)Z
    .registers 4

    .line 604
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 605
    :cond_6
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 606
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

    .line 611
    const-string p0, "deadline"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2f

    :cond_2e
    const/4 v1, 0x1

    .line 606
    :cond_2f
    return v1
.end method

.method private static safeKey(Ljava/lang/String;)Z
    .registers 2

    .line 338
    if-eqz p0, :cond_c

    const-string v0, "[A-Za-z0-9_-]{1,128}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private static searchShape(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)[I
    .registers 9

    .line 942
    const/16 v0, 0x13

    new-array v0, v0, [I

    const/16 v1, 0xc

    const/4 v2, -0x1

    aput v2, v0, v1

    .line 943
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    filled-new-array {v1, v2, p0}, [Ljava/lang/String;

    move-result-object p0

    .line 944
    const/4 v1, 0x0

    move v2, v1

    :goto_15
    const/4 v3, 0x3

    if-ge v2, v3, :cond_7b

    .line 945
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    aput v4, v0, v2

    .line 946
    move v4, v1

    :goto_21
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_4f

    .line 947
    invoke-virtual {v3, v4}, Ljava/lang/String;->codePointAt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v4, v6

    .line 948
    invoke-static {v5}, Ljava/lang/Character;->getType(I)I

    move-result v6

    const/16 v7, 0x10

    if-ne v6, v7, :cond_40

    add-int/lit8 v6, v2, 0x3

    aget v7, v0, v6

    add-int/lit8 v7, v7, 0x1

    aput v7, v0, v6

    .line 949
    :cond_40
    invoke-static {v5}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v5

    if-eqz v5, :cond_4e

    add-int/lit8 v5, v2, 0x6

    aget v6, v0, v5

    add-int/lit8 v6, v6, 0x1

    aput v6, v0, v5

    .line 950
    :cond_4e
    goto :goto_21

    .line 951
    :cond_4f
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    move v5, v1

    .line 952
    :goto_54
    const/16 v6, 0x200b

    if-ge v5, v4, :cond_61

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_61

    add-int/lit8 v5, v5, 0x1

    goto :goto_54

    .line 953
    :cond_61
    :goto_61
    if-le v4, v5, :cond_6e

    add-int/lit8 v7, v4, -0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_6e

    add-int/lit8 v4, v4, -0x1

    goto :goto_61

    .line 954
    :cond_6e
    add-int/lit8 v6, v2, 0x9

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v5, v3

    sub-int/2addr v5, v4

    aput v5, v0, v6

    .line 944
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 956
    :cond_7b
    return-object v0
.end method

.method private static serviceFailure(II)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
    .registers 12

    .line 154
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 155
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v5, 0x6

    move v6, p0

    move v7, p1

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    return-object v4
.end method

.method static serviceRetryAt()J
    .registers 11

    .line 110
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 111
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    cmp-long v2, v2, v0

    const-wide/16 v3, 0x0

    if-lez v2, :cond_f

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    goto :goto_10

    :cond_f
    move-wide v5, v3

    .line 112
    :goto_10
    sget-wide v7, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    cmp-long v2, v7, v0

    if-lez v2, :cond_19

    sget-wide v7, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    goto :goto_1a

    :cond_19
    move-wide v7, v3

    .line 113
    :goto_1a
    cmp-long v2, v5, v3

    if-eqz v2, :cond_28

    cmp-long v2, v7, v3

    if-nez v2, :cond_23

    goto :goto_28

    :cond_23
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    goto :goto_29

    :cond_28
    :goto_28
    move-wide v5, v3

    .line 114
    :goto_29
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    monitor-enter v2

    .line 115
    const/4 v7, 0x3

    :goto_2d
    const/4 v8, 0x5

    if-gt v7, v8, :cond_4b

    .line 116
    :try_start_30
    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    aget-wide v8, v8, v7

    cmp-long v8, v8, v0

    if-lez v8, :cond_3d

    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    aget-wide v8, v8, v7

    goto :goto_3e

    :cond_3d
    move-wide v8, v3

    .line 117
    :goto_3e
    cmp-long v10, v8, v3

    if-nez v10, :cond_44

    monitor-exit v2

    return-wide v3

    .line 118
    :cond_44
    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 115
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 120
    :cond_4b
    monitor-exit v2

    .line 121
    return-wide v5

    .line 120
    :catchall_4d
    move-exception v0

    monitor-exit v2
    :try_end_4f
    .catchall {:try_start_30 .. :try_end_4f} :catchall_4d

    throw v0
.end method

.method private static sodaCandidate(Lorg/json/JSONObject;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;
    .registers 9

    .line 457
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_33

    :cond_4
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;

    const-string v1, "id"

    const/16 v2, 0x80

    invoke-static {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    const/16 v3, 0x200

    invoke-static {p0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "artists"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->names(Lorg/json/JSONArray;)[Ljava/lang/String;

    move-result-object v3

    .line 458
    const-string v4, "album"

    invoke-static {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->objectName(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "duration"

    const-wide/16 v6, 0x0

    invoke-virtual {p0, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    move-object p0, v0

    .line 457
    :goto_33
    return-object p0
.end method

.method private static sodaContent(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 523
    const/4 v0, 0x0

    if-eqz p0, :cond_68

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/high16 v2, 0x10000

    if-le v1, v2, :cond_c

    goto :goto_68

    .line 524
    :cond_c
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timed(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    return-object p0

    .line 525
    :cond_13
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 526
    const-string v2, "^\\[(\\d{1,10}),\\d{1,10}\\](.*)$"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 527
    const-string v3, "\\r?\\n"

    const/16 v4, 0x401

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v3, p0

    const/4 v4, 0x0

    :goto_28
    if-ge v4, v3, :cond_59

    aget-object v5, p0, v4

    .line 528
    invoke-virtual {v2, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 529
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-nez v6, :cond_37

    goto :goto_54

    .line 530
    :cond_37
    const/4 v6, 0x1

    :try_start_38
    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_40
    .catch Ljava/lang/NumberFormatException; {:try_start_38 .. :try_end_40} :catch_57

    .line 531
    const/4 v8, 0x2

    invoke-virtual {v5, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const-string v8, "\\(\\d{1,10},\\d{1,10}(?:,\\d{1,4})?\\)"

    const-string v9, ""

    invoke-virtual {v5, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 532
    invoke-static {v1, v6, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->appendLrc(Ljava/lang/StringBuilder;JLjava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_54

    return-object v0

    .line 527
    :cond_54
    :goto_54
    add-int/lit8 v4, v4, 0x1

    goto :goto_28

    .line 530
    :catch_57
    move-exception p0

    return-object v0

    .line 534
    :cond_59
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timed(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_67

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_67
    return-object v0

    .line 523
    :cond_68
    :goto_68
    return-object v0
.end method

.method private static sodaPage(Ljava/lang/String;J)Ljava/lang/String;
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 537
    move-object/from16 v0, p0

    const-string v1, "_ROUTER_DATA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-gez v1, :cond_d

    move v1, v2

    goto :goto_15

    :cond_d
    add-int/lit8 v1, v1, 0xc

    const/16 v3, 0x3d

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    :goto_15
    const/16 v3, 0x7b

    const/4 v4, 0x1

    if-gez v1, :cond_1c

    move v1, v2

    goto :goto_21

    :cond_1c
    add-int/2addr v1, v4

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 538
    :goto_21
    if-ltz v1, :cond_195

    .line 539
    nop

    .line 540
    move v6, v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_28
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v6, v10, :cond_5b

    .line 541
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v10

    .line 542
    const/16 v11, 0x22

    if-eqz v7, :cond_44

    if-eqz v8, :cond_3a

    const/4 v8, 0x0

    goto :goto_58

    :cond_3a
    const/16 v12, 0x5c

    if-ne v10, v12, :cond_40

    move v8, v4

    goto :goto_58

    :cond_40
    if-ne v10, v11, :cond_58

    const/4 v7, 0x0

    goto :goto_58

    .line 543
    :cond_44
    if-ne v10, v11, :cond_48

    move v7, v4

    goto :goto_58

    .line 544
    :cond_48
    if-ne v10, v3, :cond_4d

    add-int/lit8 v9, v9, 0x1

    goto :goto_58

    .line 545
    :cond_4d
    const/16 v11, 0x7d

    if-ne v10, v11, :cond_58

    add-int/lit8 v9, v9, -0x1

    if-nez v9, :cond_58

    add-int/lit8 v2, v6, 0x1

    goto :goto_5b

    .line 540
    :cond_58
    :goto_58
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    .line 547
    :cond_5b
    :goto_5b
    if-ltz v2, :cond_189

    .line 548
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "loaderData"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_6f

    const/4 v0, 0x0

    goto :goto_75

    :cond_6f
    const-string v2, "track_page"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 549
    :goto_75
    if-nez v0, :cond_79

    const/4 v0, 0x0

    goto :goto_7f

    :cond_79
    const-string v2, "audioWithLyricsOption"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_7f
    if-nez v0, :cond_83

    const/4 v0, 0x0

    goto :goto_89

    :cond_83
    const-string v2, "lyrics"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 550
    :goto_89
    if-nez v0, :cond_8d

    const/4 v0, 0x0

    goto :goto_93

    :cond_8d
    const-string v2, "sentences"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 551
    :goto_93
    if-eqz v0, :cond_17d

    .line 552
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-eqz v2, :cond_171

    .line 553
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0x400

    if-gt v2, v3, :cond_165

    .line 554
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 555
    const-wide/16 v6, -0x1

    move-wide v8, v6

    const/4 v4, 0x0

    :goto_ac
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v4, v10, :cond_160

    .line 556
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_154

    .line 557
    const-string v11, "startMs"

    invoke-virtual {v10, v11, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    const-string v13, "text"

    invoke-static {v10, v13, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    .line 558
    if-eqz v14, :cond_d0

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_12e

    .line 559
    :cond_d0
    const-string v14, "words"

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 560
    if-eqz v10, :cond_12a

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v15

    const/16 v1, 0x200

    if-gt v15, v1, :cond_12a

    const/4 v1, 0x0

    :goto_e6
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v1, v15, :cond_12a

    .line 561
    invoke-virtual {v10, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    if-nez v15, :cond_f5

    const/16 v16, 0x0

    goto :goto_f9

    :cond_f5
    invoke-static {v15, v13, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v16

    .line 562
    :goto_f9
    if-nez v16, :cond_106

    if-eqz v15, :cond_106

    const-string v5, "word"

    invoke-static {v15, v5, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->boundedString(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v5, v16

    goto :goto_108

    .line 563
    :cond_106
    move-object/from16 v5, v16

    :goto_108
    if-eqz v5, :cond_11c

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->length()I

    move-result v15

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v16

    add-int v15, v15, v16

    if-gt v15, v3, :cond_11c

    .line 564
    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 560
    add-int/lit8 v1, v1, 0x1

    goto :goto_e6

    .line 563
    :cond_11c
    new-instance v17, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const/16 v18, 0x4

    const/16 v19, 0xc8

    invoke-direct/range {v17 .. v22}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v17

    .line 566
    :cond_12a
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 568
    :cond_12e
    cmp-long v1, v11, v8

    if-ltz v1, :cond_146

    const-wide/16 v8, 0x1f40

    add-long v8, p1, v8

    cmp-long v1, v11, v8

    if-gtz v1, :cond_146

    invoke-static {v2, v11, v12, v14}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->appendLrc(Ljava/lang/StringBuilder;JLjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_146

    .line 569
    nop

    .line 555
    add-int/lit8 v4, v4, 0x1

    move-wide v8, v11

    goto/16 :goto_ac

    .line 568
    :cond_146
    new-instance v17, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const/16 v18, 0x4

    const/16 v19, 0xc8

    invoke-direct/range {v17 .. v22}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v17

    .line 556
    :cond_154
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x4

    const/16 v2, 0xc8

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v0

    .line 571
    :cond_160
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 553
    :cond_165
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x4

    const/16 v3, 0xc8

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v1

    .line 552
    :cond_171
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v3, 0x2

    const/16 v4, 0xc8

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v2

    .line 551
    :cond_17d
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v4, 0x4

    const/16 v5, 0xc8

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v3

    .line 547
    :cond_189
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v5, 0x4

    const/16 v6, 0xc8

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v4

    .line 538
    :cond_195
    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v6, 0x4

    const/16 v7, 0xc8

    invoke-direct/range {v5 .. v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    throw v5
.end method

.method private static terminal(Ljava/io/IOException;)Z
    .registers 3

    .line 779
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

    .line 580
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 581
    const-string v0, "cancelled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_e

    return v1

    .line 582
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

    .line 313
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object p0

    .line 314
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

    .line 1026
    invoke-virtual {p3, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 1027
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

.method private static trustedSodaId(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Ljava/lang/String;
    .registers 4

    .line 461
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    const/16 v1, -0x3e9

    const/4 v2, 0x0

    if-ne v0, v1, :cond_6f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    if-eqz v0, :cond_6f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-le v0, v1, :cond_16

    goto :goto_6f

    .line 463
    :cond_16
    :try_start_16
    new-instance v0, Ljava/net/URL;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 464
    const-string p0, "https"

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6c

    const-string p0, "www.qishui.com"

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6c

    invoke-virtual {v0}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_6c

    .line 465
    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result p0

    const/4 v1, -0x1

    if-ne p0, v1, :cond_6c

    invoke-virtual {v0}, Ljava/net/URL;->getRef()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_6c

    const-string p0, "/share/track"

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_55

    goto :goto_6c

    .line 466
    :cond_55
    invoke-virtual {v0}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object p0

    .line 467
    if-eqz p0, :cond_6b

    const-string v0, "track_id=[0-9]{6,24}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_64

    goto :goto_6b

    .line 468
    :cond_64
    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_6a
    .catch Ljava/net/MalformedURLException; {:try_start_16 .. :try_end_6a} :catch_6d

    return-object p0

    .line 467
    :cond_6b
    :goto_6b
    return-object v2

    .line 465
    :cond_6c
    :goto_6c
    return-object v2

    .line 469
    :catch_6d
    move-exception p0

    return-object v2

    .line 461
    :cond_6f
    :goto_6f
    return-object v2
.end method

.method private static usableLyrics(Ljava/lang/String;)Z
    .registers 1

    .line 739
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

    .line 615
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 617
    :goto_3
    :try_start_3
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 618
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 619
    sget-boolean v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibRequestActive:Z

    if-nez v3, :cond_2d

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibNextRequestAt:J

    cmp-long v3, v1, v3

    if-ltz v3, :cond_2d

    .line 620
    const/4 p0, 0x1

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibRequestActive:Z

    .line 621
    const-wide p0, 0x7ffffffffffffe0bL

    cmp-long p0, v1, p0

    if-lez p0, :cond_26

    .line 622
    const-wide p0, 0x7fffffffffffffffL

    goto :goto_29

    :cond_26
    const-wide/16 p0, 0x1f4

    add-long/2addr p0, v1

    :goto_29
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibNextRequestAt:J

    .line 623
    monitor-exit v0

    return-void

    .line 625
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

    .line 626
    :goto_42
    :try_start_42
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->LRCLIB_REQUEST_LOCK:Ljava/lang/Object;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Object;->wait(J)V
    :try_end_47
    .catch Ljava/lang/InterruptedException; {:try_start_42 .. :try_end_47} :catch_49
    .catchall {:try_start_42 .. :try_end_47} :catchall_59

    .line 629
    nop

    .line 630
    goto :goto_3

    .line 627
    :catch_49
    move-exception p0

    .line 628
    :try_start_4a
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "cancelled"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 631
    :catchall_59
    move-exception p0

    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_4a .. :try_end_5b} :catchall_59

    throw p0
.end method


# virtual methods
.method fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 172
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object p1

    return-object p1
.end method

.method fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 39
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v1, p3

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v0

    if-eqz v0, :cond_2dd

    .line 176
    move/from16 v0, p4

    invoke-virtual {v3, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->context(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;I)V

    .line 177
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    .line 178
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v0, v4

    int-to-long v6, v0

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v0, v4

    int-to-long v8, v0

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    .line 179
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->queryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v0, v4

    int-to-long v10, v0

    .line 177
    const/4 v4, 0x7

    const/4 v5, 0x0

    const-wide/16 v12, 0x0

    invoke-virtual/range {v3 .. v13}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 180
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/16 v6, 0x7530

    add-long v14, v4, v6

    .line 181
    nop

    .line 182
    nop

    .line 183
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricPlatform(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)I

    move-result v0

    .line 184
    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x3

    const/4 v7, 0x5

    const/4 v8, 0x2

    const/4 v9, 0x4

    const/4 v10, 0x1

    if-ne v0, v6, :cond_75

    new-array v0, v5, [I

    aput v6, v0, v4

    aput v10, v0, v10

    aput v9, v0, v8

    aput v7, v0, v6

    aput v5, v0, v9

    aput v8, v0, v7

    :goto_73
    move-object v7, v0

    goto :goto_b0

    :cond_75
    if-ne v0, v9, :cond_84

    new-array v0, v7, [I

    aput v9, v0, v4

    aput v10, v0, v10

    aput v7, v0, v8

    aput v5, v0, v6

    aput v8, v0, v9

    goto :goto_73

    .line 185
    :cond_84
    if-ne v0, v7, :cond_94

    new-array v0, v7, [I

    aput v7, v0, v4

    aput v10, v0, v10

    aput v9, v0, v8

    aput v5, v0, v6

    aput v8, v0, v9

    :goto_92
    move-object v7, v0

    goto :goto_b0

    :cond_94
    if-ne v0, v5, :cond_a3

    new-array v0, v7, [I

    aput v5, v0, v4

    aput v10, v0, v10

    aput v9, v0, v8

    aput v7, v0, v6

    aput v8, v0, v9

    goto :goto_92

    :cond_a3
    new-array v0, v7, [I

    aput v10, v0, v4

    aput v9, v0, v10

    aput v7, v0, v8

    aput v5, v0, v6

    aput v8, v0, v9

    goto :goto_92

    .line 186
    :goto_b0
    const/16 v16, 0x0

    move-object/from16 v9, v16

    move-object/from16 v17, v9

    :goto_b6
    array-length v0, v7

    if-ge v4, v0, :cond_2c9

    .line 187
    aget v11, v7, v4

    invoke-static {v3, v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->access$002(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;I)I

    .line 188
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    .line 189
    array-length v0, v7

    sub-int/2addr v0, v4

    sub-int/2addr v0, v10

    int-to-long v12, v0

    const-wide/16 v20, 0x7d0

    mul-long v12, v12, v20

    const-wide/16 v20, 0x2ee

    add-long v12, v12, v20

    .line 190
    if-ne v11, v6, :cond_d3

    const-wide/16 v20, 0x1f40

    goto :goto_da

    :cond_d3
    if-ne v11, v10, :cond_d8

    const-wide/16 v20, 0x1b58

    goto :goto_da

    :cond_d8
    const-wide/16 v20, 0x1388

    .line 191
    :goto_da
    sub-long v12, v14, v12

    add-long v5, v18, v20

    invoke-static {v12, v13, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 192
    sub-long v12, v5, v18

    move-wide/from16 v20, v5

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    move/from16 v24, v8

    move-object/from16 v23, v9

    int-to-long v8, v4

    move/from16 v26, v10

    move/from16 v25, v11

    const-wide/16 v10, 0x0

    move-wide/from16 v27, v5

    move-object v5, v7

    move-wide v6, v12

    const-wide/16 v12, 0x0

    move/from16 v29, v4

    const/4 v4, 0x0

    move-object/from16 v30, v5

    const/4 v5, 0x0

    move-wide/from16 v0, v20

    move-wide/from16 v20, v14

    move-object/from16 v14, v23

    move/from16 v15, v25

    invoke-virtual/range {v3 .. v13}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 193
    cmp-long v3, v0, v18

    if-gtz v3, :cond_139

    .line 194
    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x7

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    move-object/from16 v3, p2

    invoke-virtual/range {v3 .. v13}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 195
    new-instance v0, Ljava/io/IOException;

    const-string v1, "deadline"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-static {v14, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->preferredFailure(Ljava/io/IOException;Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v9

    move-object/from16 v13, p3

    move-wide/from16 v4, v20

    const/4 v12, 0x6

    const/16 v26, 0x1

    const/16 v32, 0x3

    const/16 v33, 0x2

    goto/16 :goto_2b6

    .line 198
    :cond_139
    move-object/from16 v3, p2

    :try_start_13b
    invoke-virtual {v3, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V
    :try_end_13e
    .catch Ljava/io/IOException; {:try_start_13b .. :try_end_13e} :catch_1d7
    .catch Ljava/lang/RuntimeException; {:try_start_13b .. :try_end_13e} :catch_1d5

    .line 200
    packed-switch v15, :pswitch_data_2e6

    .line 206
    move-object/from16 v13, p3

    move-wide v5, v0

    move-object v12, v2

    :try_start_145
    invoke-static {v12, v3, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetchKuwo(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_149
    .catch Ljava/io/IOException; {:try_start_145 .. :try_end_149} :catch_1d3
    .catch Ljava/lang/RuntimeException; {:try_start_145 .. :try_end_149} :catch_1d1

    goto :goto_191

    .line 205
    :pswitch_14a
    :try_start_14a
    invoke-static {v2, v3, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetchKugou(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0

    move-object/from16 v13, p3

    move-object v12, v2

    goto :goto_191

    .line 204
    :pswitch_152
    invoke-static {v2, v3, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetchQq(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0

    move-object/from16 v13, p3

    move-object v12, v2

    goto :goto_191

    .line 203
    :pswitch_15a
    invoke-static {v2, v3, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetchSoda(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_15e
    .catch Ljava/io/IOException; {:try_start_14a .. :try_end_15e} :catch_1d7
    .catch Ljava/lang/RuntimeException; {:try_start_14a .. :try_end_15e} :catch_1d5

    move-object/from16 v13, p3

    move-object v12, v2

    goto :goto_191

    .line 202
    :pswitch_162
    move-object/from16 v4, p3

    move-wide v5, v0

    move-object/from16 v1, p0

    :try_start_167
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetchLrclib(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_16b
    .catch Ljava/io/IOException; {:try_start_167 .. :try_end_16b} :catch_174
    .catch Ljava/lang/RuntimeException; {:try_start_167 .. :try_end_16b} :catch_172

    move-object/from16 v12, p1

    move-object/from16 v3, p2

    move-object/from16 v13, p3

    goto :goto_191

    .line 215
    :catch_172
    move-exception v0

    goto :goto_175

    :catch_174
    move-exception v0

    :goto_175
    move-object/from16 v12, p1

    move-object/from16 v13, p3

    goto/16 :goto_1db

    .line 201
    :pswitch_17b
    move-wide v5, v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    :try_start_184
    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetchNetease(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_188
    .catch Ljava/io/IOException; {:try_start_184 .. :try_end_188} :catch_18d
    .catch Ljava/lang/RuntimeException; {:try_start_184 .. :try_end_188} :catch_18b

    move-object v12, v2

    move-object v13, v4

    goto :goto_191

    .line 215
    :catch_18b
    move-exception v0

    goto :goto_18e

    :catch_18d
    move-exception v0

    :goto_18e
    move-object v12, v2

    move-object v13, v4

    goto :goto_1db

    .line 208
    :goto_191
    :try_start_191
    iput v15, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->provider:I

    .line 209
    if-eqz v13, :cond_197

    iput v15, v13, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->lyricProvider:I

    .line 210
    :cond_197
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->timed(Ljava/lang/String;)Z

    move-result v22

    .line 211
    if-eqz v22, :cond_1a1

    const/4 v10, 0x1

    goto :goto_1a3

    :cond_1a1
    const/16 v10, 0x2f

    .line 212
    :goto_1a3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long v4, v1, v18

    if-eqz v22, :cond_1af

    const-wide/16 v1, 0x1

    move-wide v6, v1

    goto :goto_1b1

    :cond_1af
    move-wide/from16 v6, v27

    .line 211
    :goto_1b1
    const/4 v2, 0x1

    const-wide/16 v8, 0x0

    move v3, v10

    const-wide/16 v10, 0x0

    move-object/from16 v1, p2

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V
    :try_end_1bc
    .catch Ljava/io/IOException; {:try_start_191 .. :try_end_1bc} :catch_1d3
    .catch Ljava/lang/RuntimeException; {:try_start_191 .. :try_end_1bc} :catch_1d1

    .line 213
    if-eqz v22, :cond_1bf

    return-object v0

    .line 214
    :cond_1bf
    if-nez v17, :cond_1c3

    move-object/from16 v17, v0

    .line 233
    :cond_1c3
    move-object/from16 v3, p2

    move-object v9, v14

    move-wide/from16 v4, v20

    const/4 v12, 0x6

    const/16 v26, 0x1

    const/16 v32, 0x3

    const/16 v33, 0x2

    goto/16 :goto_2b6

    .line 215
    :catch_1d1
    move-exception v0

    goto :goto_1db

    :catch_1d3
    move-exception v0

    goto :goto_1db

    :catch_1d5
    move-exception v0

    goto :goto_1d8

    :catch_1d7
    move-exception v0

    :goto_1d8
    move-object/from16 v13, p3

    move-object v12, v2

    .line 216
    :goto_1db
    instance-of v1, v0, Ljava/io/IOException;

    if-eqz v1, :cond_1e2

    check-cast v0, Ljava/io/IOException;

    goto :goto_1ed

    .line 217
    :cond_1e2
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(IIIJ)V

    move-object v0, v1

    .line 218
    :goto_1ed
    nop

    instance-of v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    if-eqz v1, :cond_1f6

    move-object v1, v0

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    goto :goto_1f8

    :cond_1f6
    move-object/from16 v1, v16

    .line 219
    :goto_1f8
    if-eqz v1, :cond_24c

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    const/4 v3, 0x6

    if-ne v2, v3, :cond_247

    const/4 v2, 0x3

    if-lt v15, v2, :cond_240

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->retryAfterMs:J

    cmp-long v4, v4, v27

    if-nez v4, :cond_240

    .line 220
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    monitor-enter v4

    :try_start_20b
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    aget-wide v6, v6, v15

    .line 221
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    const-wide/32 v10, 0xea60

    add-long/2addr v8, v10

    .line 220
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    aput-wide v6, v5, v15

    .line 221
    monitor-exit v4
    :try_end_220
    .catchall {:try_start_20b .. :try_end_220} :catchall_23d

    .line 222
    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->httpStatus:I

    int-to-long v6, v4

    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->businessCode:I

    int-to-long v8, v4

    const-wide/16 v10, 0x0

    move/from16 v32, v2

    const/4 v2, 0x4

    move/from16 v31, v3

    const/16 v3, 0x2e

    const-wide/32 v4, 0xea60

    move-object/from16 v22, v0

    move-object v0, v1

    move/from16 v12, v31

    move-object/from16 v1, p2

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    goto :goto_252

    .line 221
    :catchall_23d
    move-exception v0

    :try_start_23e
    monitor-exit v4
    :try_end_23f
    .catchall {:try_start_23e .. :try_end_23f} :catchall_23d

    throw v0

    .line 219
    :cond_240
    move-object/from16 v22, v0

    move-object v0, v1

    move/from16 v32, v2

    move v12, v3

    goto :goto_252

    :cond_247
    move-object/from16 v22, v0

    move-object v0, v1

    move v12, v3

    goto :goto_250

    :cond_24c
    move-object/from16 v22, v0

    move-object v0, v1

    const/4 v12, 0x6

    :goto_250
    const/16 v32, 0x3

    .line 224
    :goto_252
    if-eqz v0, :cond_278

    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    if-ne v1, v12, :cond_278

    .line 225
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    monitor-enter v1

    .line 226
    :try_start_25b
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    const/4 v3, 0x1

    if-ne v15, v3, :cond_265

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceUntil:J

    move-wide v5, v4

    const/4 v4, 0x2

    goto :goto_26f

    :cond_265
    const/4 v4, 0x2

    if-ne v15, v4, :cond_26b

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->lrclibServiceUntil:J

    goto :goto_26f

    :cond_26b
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->SOURCE_UNTIL:[J

    aget-wide v5, v5, v15

    :goto_26f
    invoke-direct {v2, v0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;J)V

    .line 227
    monitor-exit v1

    move-object v15, v2

    goto :goto_27c

    :catchall_275
    move-exception v0

    monitor-exit v1
    :try_end_277
    .catchall {:try_start_25b .. :try_end_277} :catchall_275

    throw v0

    .line 224
    :cond_278
    const/4 v3, 0x1

    const/4 v4, 0x2

    .line 229
    move-object/from16 v15, v22

    :goto_27c
    move/from16 v26, v3

    invoke-static {v15}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->failureReason(Ljava/lang/Exception;)I

    move-result v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long v1, v1, v18

    .line 230
    if-nez v0, :cond_28d

    move-wide/from16 v6, v27

    goto :goto_291

    :cond_28d
    iget v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->httpStatus:I

    int-to-long v5, v5

    move-wide v6, v5

    :goto_291
    if-nez v0, :cond_296

    move-wide/from16 v8, v27

    goto :goto_299

    :cond_296
    iget v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->businessCode:I

    int-to-long v8, v5

    :goto_299
    if-nez v0, :cond_29e

    move-wide/from16 v10, v27

    goto :goto_2a0

    :cond_29e
    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->retryAfterMs:J

    .line 229
    :goto_2a0
    move/from16 v33, v4

    move-wide v4, v1

    const/4 v2, 0x1

    move-object/from16 v1, p2

    invoke-virtual/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->event(IIJJJJ)V

    .line 231
    move-object v3, v1

    move-wide/from16 v4, v20

    invoke-static {v15, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->terminalForRequest(Ljava/io/IOException;J)Z

    move-result v0

    if-nez v0, :cond_2c8

    .line 232
    invoke-static {v14, v15}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->preferredFailure(Ljava/io/IOException;Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v9

    .line 186
    :goto_2b6
    add-int/lit8 v0, v29, 0x1

    move-object/from16 v2, p1

    move-wide v14, v4

    move v5, v12

    move-object v1, v13

    move/from16 v10, v26

    move-object/from16 v7, v30

    move/from16 v6, v32

    move/from16 v8, v33

    move v4, v0

    goto/16 :goto_b6

    .line 231
    :cond_2c8
    throw v15

    .line 235
    :cond_2c9
    move-wide v4, v14

    move-object v14, v9

    invoke-virtual {v3, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 236
    if-eqz v17, :cond_2d1

    return-object v17

    .line 237
    :cond_2d1
    if-nez v14, :cond_2db

    new-instance v9, Ljava/io/IOException;

    const-string v0, "no_lyrics"

    invoke-direct {v9, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_2dc

    :cond_2db
    move-object v9, v14

    :goto_2dc
    throw v9

    .line 175
    :cond_2dd
    new-instance v0, Ljava/io/IOException;

    const-string v1, "metadata_unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_2e6
    .packed-switch 0x1
        :pswitch_17b
        :pswitch_162
        :pswitch_15a
        :pswitch_152
        :pswitch_14a
    .end packed-switch
.end method
