.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.super Ljava/lang/Object;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;
    }
.end annotation


# static fields
.field static final DEADLINE_MS:J = 0x4650L

.field private static final LYRIC_BYTES:I = 0x60000

.field private static final ORIGIN:Ljava/lang/String; = "https://music.163.com"

.field private static final SEARCH_BYTES:I = 0x40000


# direct methods
.method constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static albumChoice([Lorg/json/JSONObject;[JILjava/lang/String;[I)J
    .registers 22

    .line 184
    move/from16 v0, p2

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    .line 185
    const/4 v3, 0x0

    move v4, v3

    :goto_7
    const-wide/16 v5, 0x0

    if-ge v4, v0, :cond_38

    .line 186
    aget-object v7, p0, v4

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->candidateAlbum(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v4

    .line 187
    aget-object v7, v2, v4

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1c

    return-wide v5

    .line 188
    :cond_1c
    move v7, v3

    :goto_1d
    if-ge v7, v4, :cond_35

    .line 189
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

    .line 188
    :cond_32
    add-int/lit8 v7, v7, 0x1

    goto :goto_1d

    .line 185
    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 191
    :cond_38
    const/4 v4, 0x2

    const/4 v7, 0x1

    aput v7, p4, v4

    .line 192
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_43

    return-wide v5

    .line 193
    :cond_43
    nop

    .line 194
    nop

    .line 195
    move v4, v3

    move v8, v4

    move-wide v9, v5

    :goto_48
    if-ge v4, v0, :cond_74

    .line 196
    nop

    .line 197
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

    .line 198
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

    .line 195
    :cond_71
    :goto_71
    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 200
    :cond_74
    aput v8, p4, v1

    .line 201
    if-ne v8, v7, :cond_79

    move-wide v5, v9

    :cond_79
    return-wide v5
.end method

.method private static albumField(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 215
    instance-of v0, p0, Lorg/json/JSONObject;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    .line 216
    :cond_7
    check-cast p0, Lorg/json/JSONObject;

    const-string v0, "name"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 217
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_19

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_19
    return-object v1
.end method

.method private static candidateAlbum(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6

    .line 206
    const-string v0, "album"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "al"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    .line 207
    const-string v4, ""

    if-nez v1, :cond_13

    if-nez v3, :cond_13

    return-object v4

    .line 208
    :cond_13
    if-eqz v1, :cond_1e

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumField(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    :cond_1e
    move-object v0, v4

    .line 209
    :goto_1f
    if-eqz v3, :cond_2a

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumField(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2b

    :cond_2a
    move-object p0, v4

    .line 210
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

    .line 211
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

    .line 97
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

    .line 98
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

    .line 99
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

    .line 100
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

    .line 97
    :goto_6a
    return p0
.end method

.method static failureReason(Ljava/lang/Exception;)I
    .registers 2

    .line 86
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    if-eqz v0, :cond_9

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;->diagnosticReason:I

    return p0

    .line 87
    :cond_9
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 88
    const-string v0, "candidate_mismatch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    const-string v0, "search_empty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_55

    .line 89
    :cond_1e
    const-string v0, "ambiguous_candidate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    const/16 p0, 0x15

    return p0

    .line 90
    :cond_29
    const-string v0, "no_lyrics"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    const-string v0, "invalid_lrc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    goto :goto_52

    .line 91
    :cond_3a
    const-string v0, "deadline"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    const/4 p0, 0x2

    return p0

    .line 92
    :cond_44
    const-string v0, "cancelled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4f

    const/16 p0, 0x10

    return p0

    .line 93
    :cond_4f
    const/16 p0, 0x16

    return p0

    .line 90
    :cond_52
    :goto_52
    const/16 p0, 0xe

    return p0

    .line 88
    :cond_55
    :goto_55
    const/16 p0, 0x14

    return p0
.end method

.method private static get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 253
    const-string v0, ""

    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 254
    new-instance v1, Ljava/net/URL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://music.163.com"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 255
    const-string p0, "https"

    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_111

    const-string p0, "music.163.com"

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_111

    .line 256
    invoke-virtual {v1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_111

    .line 257
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 258
    invoke-virtual {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attach(Ljava/net/HttpURLConnection;)Z

    move-result v1

    if-eqz v1, :cond_106

    .line 260
    const/16 v1, 0xbb8

    :try_start_49
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 261
    const/16 v1, 0xfa0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 262
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 263
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 264
    const-string v2, "GET"

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 265
    const-string v2, "Referer"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    const-string v2, "Accept-Encoding"

    const-string v3, "identity"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    const-string v2, "Cookie"

    invoke-virtual {p0, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    const-string v2, "Authorization"

    invoke-virtual {p0, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_f6

    .line 271
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 272
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2
    :try_end_89
    .catchall {:try_start_49 .. :try_end_89} :catchall_fe

    .line 273
    int-to-long v4, p1

    cmp-long v0, v2, v4

    const-string v2, "body_bound"

    if-gtz v0, :cond_f0

    .line 274
    :try_start_90
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_fe

    .line 275
    :try_start_94
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    const/16 v4, 0x2000

    invoke-static {p1, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_9f
    .catchall {:try_start_94 .. :try_end_9f} :catchall_e4

    .line 276
    const/16 v4, 0x1000

    :try_start_a1
    new-array v4, v4, [B

    .line 277
    move v5, v1

    .line 279
    :goto_a4
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 280
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6

    .line 281
    if-gez v6, :cond_ca

    .line 287
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 288
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    sget-object p4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p3, p4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_bb
    .catchall {:try_start_a1 .. :try_end_bb} :catchall_da

    .line 289
    :try_start_bb
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_e4

    if-eqz v0, :cond_c3

    :try_start_c0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_fe

    .line 290
    :cond_c3
    invoke-virtual {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 288
    return-object p1

    .line 282
    :cond_ca
    if-nez v6, :cond_cd

    goto :goto_a4

    .line 283
    :cond_cd
    add-int/2addr v5, v6

    .line 284
    if-gt v5, p1, :cond_d4

    .line 285
    :try_start_d0
    invoke-virtual {v3, v4, v1, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 286
    goto :goto_a4

    .line 284
    :cond_d4
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_da
    .catchall {:try_start_d0 .. :try_end_da} :catchall_da

    .line 274
    :catchall_da
    move-exception p1

    :try_start_db
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_de
    .catchall {:try_start_db .. :try_end_de} :catchall_df

    goto :goto_e3

    :catchall_df
    move-exception p3

    :try_start_e0
    invoke-virtual {p1, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e3
    throw p1
    :try_end_e4
    .catchall {:try_start_e0 .. :try_end_e4} :catchall_e4

    :catchall_e4
    move-exception p1

    if-eqz v0, :cond_ef

    :try_start_e7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_ea
    .catchall {:try_start_e7 .. :try_end_ea} :catchall_eb

    goto :goto_ef

    :catchall_eb
    move-exception p3

    :try_start_ec
    invoke-virtual {p1, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_ef
    :goto_ef
    throw p1

    .line 273
    :cond_f0
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 270
    :cond_f6
    new-instance p1, Ljava/io/IOException;

    const-string p3, "http_status"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_fe
    .catchall {:try_start_ec .. :try_end_fe} :catchall_fe

    .line 290
    :catchall_fe
    move-exception p1

    invoke-virtual {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1

    .line 258
    :cond_106
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "cancelled"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 256
    :cond_111
    new-instance p0, Ljava/io/IOException;

    const-string p1, "endpoint"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static match(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;[ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)J
    .registers 43
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const-string v0, "name"

    const-string v3, ""

    new-instance v4, Lorg/json/JSONObject;

    move-object/from16 v5, p0

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 106
    const-string v5, "code"

    const/16 v6, 0xc8

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v6, :cond_2c4

    .line 107
    const-string v5, "result"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 108
    if-nez v4, :cond_23

    const/4 v4, 0x0

    goto :goto_29

    :cond_23
    const-string v5, "songs"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 109
    :goto_29
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 110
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

    .line 112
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

    .line 113
    if-eqz v4, :cond_29f

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-eqz v13, :cond_29f

    .line 117
    nop

    .line 118
    new-array v13, v10, [J

    .line 119
    new-array v14, v10, [Lorg/json/JSONObject;

    .line 120
    nop

    .line 121
    nop

    .line 122
    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v15}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 p0, v7

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_73
    .catchall {:try_start_4a .. :try_end_73} :catchall_2b1

    .line 123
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

    .line 124
    const/16 v11, 0xd

    :try_start_97
    aget v12, p2, v11

    add-int/lit8 v12, v12, 0x1

    aput v12, p2, v11

    .line 125
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 126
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

    .line 127
    :cond_c1
    const/16 v12, 0xe

    aget v24, p2, v12

    add-int/lit8 v24, v24, 0x1

    aput v24, p2, v12

    .line 128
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

    .line 129
    const-string v10, "artists"

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 130
    if-nez v10, :cond_f5

    const-string v10, "ar"

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 131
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

    .line 132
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

    .line 133
    :cond_11c
    const/16 v12, 0xf

    aget v14, p2, v12

    add-int/lit8 v14, v14, 0x1

    aput v14, p2, v12

    .line 134
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 135
    nop

    .line 136
    move/from16 v14, p0

    move/from16 v24, v14

    :goto_12e
    move/from16 v36, v13

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v14, v13, :cond_16c

    .line 137
    invoke-virtual {v10, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 138
    if-nez v13, :cond_13e

    move-object v13, v3

    goto :goto_142

    :cond_13e
    invoke-virtual {v13, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 139
    :goto_142
    move-object/from16 v37, v0

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v0

    move-object/from16 v38, v3

    const/16 v3, 0x200

    if-gt v0, v3, :cond_164

    .line 140
    invoke-static {v13}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int v24, v24, v3

    .line 142
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    add-int/lit8 v14, v14, 0x1

    move/from16 v13, v36

    move-object/from16 v0, v37

    move-object/from16 v3, v38

    goto :goto_12e

    .line 139
    :cond_164
    new-instance v0, Ljava/io/IOException;

    const-string v3, "artist_bound"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 144
    :cond_16c
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    invoke-virtual {v7, v12}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    or-int v0, v24, v0

    .line 145
    iget-wide v12, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    .line 146
    if-nez v0, :cond_184

    move/from16 v24, v21

    move/from16 v25, v24

    goto :goto_1d5

    .line 147
    :cond_184
    aget v0, p2, v36

    add-int/lit8 v0, v0, 0x1

    aput v0, p2, v36

    .line 148
    const-wide/16 v12, 0x1f40

    cmp-long v0, v3, v12

    if-lez v0, :cond_197

    move/from16 v24, v21

    move/from16 v25, v24

    move/from16 v26, v25

    goto :goto_1d5

    .line 149
    :cond_197
    const/16 v0, 0x11

    aget v5, p2, v0

    add-int/lit8 v5, v5, 0x1

    aput v5, p2, v0

    .line 150
    cmp-long v0, v3, v18

    if-gez v0, :cond_1a9

    move/from16 v9, p0

    move-wide/from16 v18, v3

    move-wide/from16 v22, v31

    .line 151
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

    .line 132
    :cond_1bb
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    goto :goto_1c4

    .line 131
    :cond_1c0
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    .line 123
    :goto_1c4
    move/from16 v24, v21

    goto :goto_1d5

    .line 126
    :cond_1c7
    move-object/from16 v37, v0

    move-object/from16 v38, v3

    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    .line 123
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

    .line 175
    :catchall_1e7
    move-exception v0

    move-object/from16 v29, v4

    goto/16 :goto_2b4

    .line 153
    :cond_1ec
    move-object/from16 v29, v4

    move-object/from16 v30, v5

    move/from16 v33, v10

    move-object/from16 v34, v13

    move-object/from16 v35, v14

    .line 154
    move/from16 v0, p0

    move v3, v0

    :goto_1f9
    if-ge v0, v9, :cond_21f

    .line 155
    nop

    .line 156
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

    .line 175
    :catchall_212
    move-exception v0

    move-object v3, v0

    move-object/from16 v4, v29

    goto/16 :goto_2b5

    .line 157
    :cond_218
    if-nez v5, :cond_21c

    add-int/lit8 v3, v3, 0x1

    .line 154
    :cond_21c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f9

    .line 159
    :cond_21f
    :try_start_21f
    aput v3, v6, p0
    :try_end_221
    .catchall {:try_start_21f .. :try_end_221} :catchall_29b

    .line 160
    move/from16 v0, v21

    if-le v3, v0, :cond_227

    const/4 v0, 0x1

    goto :goto_229

    :cond_227
    move/from16 v0, p0

    .line 161
    :goto_229
    if-eqz v0, :cond_247

    .line 162
    :try_start_22b
    aput v33, v6, v16

    .line 163
    move-object/from16 v3, v30

    move-object/from16 v4, v34

    move-object/from16 v5, v35

    invoke-static {v5, v4, v9, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->albumChoice([Lorg/json/JSONObject;[JILjava/lang/String;[I)J

    move-result-wide v3

    .line 164
    const-wide/16 v27, 0x0

    cmp-long v5, v3, v27

    if-lez v5, :cond_244

    aput v20, v6, v16

    move/from16 v7, p0

    move-wide/from16 v22, v3

    goto :goto_245

    :cond_244
    move v7, v0

    .line 165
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

    .line 166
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

    .line 167
    if-nez v3, :cond_27d

    :try_start_264
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "candidate_mismatch"

    .line 168
    if-eqz v24, :cond_277

    .line 169
    if-eqz v25, :cond_274

    .line 170
    if-nez v26, :cond_271

    const/16 v4, 0x20

    goto :goto_279

    .line 171
    :cond_271
    const/16 v4, 0x21

    goto :goto_279

    .line 169
    :cond_274
    const/16 v4, 0x1f

    goto :goto_279

    .line 168
    :cond_277
    const/16 v4, 0x1e

    .line 171
    :goto_279
    invoke-direct {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_27d
    .catchall {:try_start_264 .. :try_end_27d} :catchall_212

    .line 172
    :cond_27d
    if-nez v0, :cond_291

    .line 173
    nop

    .line 175
    :try_start_280
    aget v0, p2, v17

    move-object/from16 v4, v29

    invoke-static {v2, v4, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lorg/json/JSONArray;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    :try_end_287
    .catchall {:try_start_280 .. :try_end_287} :catchall_288

    goto :goto_289

    .line 176
    :catchall_288
    move-exception v0

    :goto_289
    nop

    .line 177
    :try_start_28a
    invoke-static {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->albumTie(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    :try_end_28d
    .catchall {:try_start_28a .. :try_end_28d} :catchall_28e

    .line 178
    :goto_28d
    goto :goto_290

    :catchall_28e
    move-exception v0

    goto :goto_28d

    .line 173
    :goto_290
    return-wide v22

    .line 172
    :cond_291
    move-object/from16 v4, v29

    :try_start_293
    new-instance v0, Ljava/io/IOException;

    const-string v3, "ambiguous_candidate"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 175
    :catchall_29b
    move-exception v0

    move-object/from16 v4, v29

    goto :goto_2b4

    .line 113
    :cond_29f
    const/16 v17, 0x12

    .line 114
    const/16 v21, 0x1

    aput v21, p2, v17

    .line 115
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "search_empty"

    const/16 v5, 0x1d

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_2af
    .catchall {:try_start_293 .. :try_end_2af} :catchall_2af

    .line 175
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

    .line 176
    :catchall_2bb
    move-exception v0

    :goto_2bc
    nop

    .line 177
    :try_start_2bd
    invoke-static {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->albumTie(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    :try_end_2c0
    .catchall {:try_start_2bd .. :try_end_2c0} :catchall_2c1

    .line 178
    :goto_2c0
    goto :goto_2c3

    :catchall_2c1
    move-exception v0

    goto :goto_2c0

    .line 179
    :goto_2c3
    throw v3

    .line 106
    :cond_2c4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "search_status"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 247
    const-string v0, ""

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-le v1, v2, :cond_d

    goto :goto_20

    .line 248
    :cond_d
    sget-object v1, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 249
    const-string v1, "[\\p{Z}\\s\\p{Punct}\u3001\uff0c\uff1b]+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 248
    return-object p0

    .line 247
    :cond_20
    :goto_20
    return-object v0
.end method

.method private static normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 222
    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-le v0, v1, :cond_11

    goto :goto_2a

    .line 223
    :cond_11
    sget-object v0, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 224
    const-string v0, "[\\p{Z}\\s]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 223
    return-object p0

    .line 222
    :cond_2a
    :goto_2a
    const-string p0, ""

    return-object p0
.end method

.method private static searchShape(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)[I
    .registers 9

    .line 229
    const/16 v0, 0x13

    new-array v0, v0, [I

    const/16 v1, 0xc

    const/4 v2, -0x1

    aput v2, v0, v1

    .line 230
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    filled-new-array {v1, v2, p0}, [Ljava/lang/String;

    move-result-object p0

    .line 231
    const/4 v1, 0x0

    move v2, v1

    :goto_15
    const/4 v3, 0x3

    if-ge v2, v3, :cond_7b

    .line 232
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    aput v4, v0, v2

    .line 233
    move v4, v1

    :goto_21
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_4f

    .line 234
    invoke-virtual {v3, v4}, Ljava/lang/String;->codePointAt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v4, v6

    .line 235
    invoke-static {v5}, Ljava/lang/Character;->getType(I)I

    move-result v6

    const/16 v7, 0x10

    if-ne v6, v7, :cond_40

    add-int/lit8 v6, v2, 0x3

    aget v7, v0, v6

    add-int/lit8 v7, v7, 0x1

    aput v7, v0, v6

    .line 236
    :cond_40
    invoke-static {v5}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v5

    if-eqz v5, :cond_4e

    add-int/lit8 v5, v2, 0x6

    aget v6, v0, v5

    add-int/lit8 v6, v6, 0x1

    aput v6, v0, v5

    .line 237
    :cond_4e
    goto :goto_21

    .line 238
    :cond_4f
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    move v5, v1

    .line 239
    :goto_54
    const/16 v6, 0x200b

    if-ge v5, v4, :cond_61

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_61

    add-int/lit8 v5, v5, 0x1

    goto :goto_54

    .line 240
    :cond_61
    :goto_61
    if-le v4, v5, :cond_6e

    add-int/lit8 v7, v4, -0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_6e

    add-int/lit8 v4, v4, -0x1

    goto :goto_61

    .line 241
    :cond_6e
    add-int/lit8 v6, v2, 0x9

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v5, v3

    sub-int/2addr v5, v4

    aput v5, v0, v6

    .line 231
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 243
    :cond_7b
    return-object v0
.end method


# virtual methods
.method fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v0

    if-eqz v0, :cond_dc

    .line 60
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->searchShape(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)[I

    move-result-object v0

    .line 62
    :try_start_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x4650

    add-long/2addr v1, v3

    .line 63
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 64
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/api/search/get?type=1&offset=0&limit=3&s="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x40000

    invoke-static {v3, v4, p2, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v3
    :try_end_4b
    .catchall {:try_start_a .. :try_end_4b} :catchall_d7

    .line 67
    :try_start_4b
    invoke-static {v3, p1, v0, p3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->match(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;[ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)J

    move-result-wide v3

    .line 68
    invoke-virtual {p2, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 69
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/api/song/lyric?id="

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, "&lv=-1&kv=-1&tv=-1"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/high16 v5, 0x60000

    invoke-static {p1, v5, p2, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object p1

    .line 71
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 72
    const-string p1, "code"

    const/16 v6, 0xc8

    invoke-virtual {v5, p1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v6, :cond_c6

    const-string p1, "nolyric"

    const/4 v6, 0x0

    invoke-virtual {v5, p1, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_c6

    const-string p1, "uncollected"

    .line 73
    invoke-virtual {v5, p1, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_c6

    .line 74
    const-string p1, "lrc"

    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 75
    const/4 v5, 0x0

    if-nez p1, :cond_9b

    :goto_9a
    goto :goto_a2

    :cond_9b
    const-string v6, "lyric"

    invoke-virtual {p1, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_9a

    .line 76
    :goto_a2
    if-eqz v5, :cond_be

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p1

    const/high16 v6, 0x10000

    if-gt p1, v6, :cond_be

    .line 77
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object p1

    if-eqz p1, :cond_be

    .line 78
    invoke-virtual {p2, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 79
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    invoke-direct {p1, v5, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V
    :try_end_ba
    .catch Lorg/json/JSONException; {:try_start_4b .. :try_end_ba} :catch_ce
    .catchall {:try_start_4b .. :try_end_ba} :catchall_d7

    .line 81
    invoke-static {p3, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    .line 79
    return-object p1

    .line 77
    :cond_be
    :try_start_be
    new-instance p1, Ljava/io/IOException;

    const-string p2, "invalid_lrc"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 73
    :cond_c6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "no_lyrics"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_ce
    .catch Lorg/json/JSONException; {:try_start_be .. :try_end_ce} :catch_ce
    .catchall {:try_start_be .. :try_end_ce} :catchall_d7

    .line 80
    :catch_ce
    move-exception p1

    :try_start_cf
    new-instance p2, Ljava/io/IOException;

    const-string v1, "malformed_json"

    invoke-direct {p2, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
    :try_end_d7
    .catchall {:try_start_cf .. :try_end_d7} :catchall_d7

    .line 81
    :catchall_d7
    move-exception p1

    invoke-static {p3, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V

    throw p1

    .line 59
    :cond_dc
    new-instance p1, Ljava/io/IOException;

    const-string p2, "metadata_unavailable"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
