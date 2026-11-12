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

    .line 189
    const-string v0, ""

    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 190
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

    .line 191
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

    .line 192
    invoke-virtual {v1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_111

    .line 193
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 194
    invoke-virtual {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attach(Ljava/net/HttpURLConnection;)Z

    move-result v1

    if-eqz v1, :cond_106

    .line 196
    const/16 v1, 0xbb8

    :try_start_49
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 197
    const/16 v1, 0xfa0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 198
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 199
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 200
    const-string v2, "GET"

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 201
    const-string v2, "Referer"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    const-string v2, "Accept-Encoding"

    const-string v3, "identity"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    const-string v2, "Cookie"

    invoke-virtual {p0, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    const-string v2, "Authorization"

    invoke-virtual {p0, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_f6

    .line 207
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 208
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2
    :try_end_89
    .catchall {:try_start_49 .. :try_end_89} :catchall_fe

    .line 209
    int-to-long v4, p1

    cmp-long v0, v2, v4

    const-string v2, "body_bound"

    if-gtz v0, :cond_f0

    .line 210
    :try_start_90
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_fe

    .line 211
    :try_start_94
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    const/16 v4, 0x2000

    invoke-static {p1, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_9f
    .catchall {:try_start_94 .. :try_end_9f} :catchall_e4

    .line 212
    const/16 v4, 0x1000

    :try_start_a1
    new-array v4, v4, [B

    .line 213
    move v5, v1

    .line 215
    :goto_a4
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 216
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6

    .line 217
    if-gez v6, :cond_ca

    .line 223
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 224
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    sget-object p4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p3, p4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_bb
    .catchall {:try_start_a1 .. :try_end_bb} :catchall_da

    .line 225
    :try_start_bb
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_e4

    if-eqz v0, :cond_c3

    :try_start_c0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_fe

    .line 226
    :cond_c3
    invoke-virtual {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 224
    return-object p1

    .line 218
    :cond_ca
    if-nez v6, :cond_cd

    goto :goto_a4

    .line 219
    :cond_cd
    add-int/2addr v5, v6

    .line 220
    if-gt v5, p1, :cond_d4

    .line 221
    :try_start_d0
    invoke-virtual {v3, v4, v1, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 222
    goto :goto_a4

    .line 220
    :cond_d4
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_da
    .catchall {:try_start_d0 .. :try_end_da} :catchall_da

    .line 210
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

    .line 209
    :cond_f0
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 206
    :cond_f6
    new-instance p1, Ljava/io/IOException;

    const-string p3, "http_status"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_fe
    .catchall {:try_start_ec .. :try_end_fe} :catchall_fe

    .line 226
    :catchall_fe
    move-exception p1

    invoke-virtual {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1

    .line 194
    :cond_106
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "cancelled"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 192
    :cond_111
    new-instance p0, Ljava/io/IOException;

    const-string p1, "endpoint"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static match(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;[ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)J
    .registers 34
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

    if-ne v5, v6, :cond_215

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

    .line 110
    :goto_29
    if-nez v4, :cond_2d

    const/4 v7, 0x0

    goto :goto_36

    :cond_2d
    :try_start_2d
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v8, 0x4

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    :goto_36
    const/16 v8, 0xc

    aput v7, p2, v8

    .line 111
    const/4 v7, 0x1

    if-eqz v4, :cond_1f6

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-eqz v8, :cond_1f6

    .line 115
    nop

    .line 116
    nop

    .line 117
    nop

    .line 118
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9
    :try_end_52
    .catchall {:try_start_2d .. :try_end_52} :catchall_208

    .line 119
    const-wide/16 v10, 0x0

    const-wide v12, 0x7fffffffffffffffL

    move-wide v15, v10

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    :goto_63
    const/16 p0, 0x12

    :try_start_65
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x3

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v14, v5, :cond_1b5

    .line 120
    const/16 v5, 0xd

    aget v6, p2, v5

    add-int/2addr v6, v7

    aput v6, p2, v5

    .line 121
    invoke-virtual {v4, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 122
    if-eqz v5, :cond_19d

    invoke-virtual {v5, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_97

    move-object/from16 v28, v0

    move-object/from16 v29, v3

    move/from16 v23, v7

    move-object/from16 v24, v8

    move-wide/from16 v25, v10

    goto/16 :goto_1a7

    .line 123
    :cond_97
    const/16 v6, 0xe

    aget v18, p2, v6

    add-int/lit8 v18, v18, 0x1

    aput v18, p2, v6

    .line 124
    const-string v6, "id"

    invoke-virtual {v5, v6, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v21

    const-string v6, "duration"

    move/from16 v23, v7

    const-string v7, "dt"

    move-object/from16 v24, v8

    invoke-virtual {v5, v7, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 125
    const-string v8, "artists"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 126
    if-nez v8, :cond_c3

    const-string v8, "ar"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 127
    :cond_c3
    cmp-long v5, v21, v10

    if-lez v5, :cond_194

    cmp-long v5, v6, v10

    if-lez v5, :cond_194

    const-wide/32 v25, 0x7fffffff

    cmp-long v5, v6, v25

    if-gtz v5, :cond_194

    if-eqz v8, :cond_194

    .line 128
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-eqz v5, :cond_18d

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v5

    move-wide/from16 v25, v10

    const/16 v10, 0x10

    if-le v5, v10, :cond_ea

    move-object/from16 v28, v0

    move-object/from16 v29, v3

    goto/16 :goto_19a

    .line 129
    :cond_ea
    const/16 v5, 0xf

    aget v11, p2, v5

    add-int/lit8 v11, v11, 0x1

    aput v11, p2, v5

    .line 130
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 131
    nop

    .line 132
    const/4 v11, 0x0

    const/16 v18, 0x0

    :goto_fb
    move/from16 v27, v10

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v11, v10, :cond_139

    .line 133
    invoke-virtual {v8, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 134
    if-nez v10, :cond_10b

    move-object v10, v3

    goto :goto_10f

    :cond_10b
    invoke-virtual {v10, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 135
    :goto_10f
    move-object/from16 v28, v0

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    move-object/from16 v29, v3

    const/16 v3, 0x200

    if-gt v0, v3, :cond_131

    .line 136
    invoke-static {v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int v18, v18, v3

    .line 138
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    add-int/lit8 v11, v11, 0x1

    move/from16 v10, v27

    move-object/from16 v0, v28

    move-object/from16 v3, v29

    goto :goto_fb

    .line 135
    :cond_131
    new-instance v0, Ljava/io/IOException;

    const-string v3, "artist_bound"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 140
    :cond_139
    move-object/from16 v28, v0

    move-object/from16 v29, v3

    invoke-virtual {v9, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    or-int v0, v18, v0

    .line 141
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v6, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    .line 142
    if-nez v0, :cond_152

    move/from16 v18, v23

    move/from16 v19, v18

    goto/16 :goto_1a7

    .line 143
    :cond_152
    aget v0, p2, v27

    add-int/lit8 v0, v0, 0x1

    aput v0, p2, v27

    .line 144
    const-wide/16 v7, 0x1f40

    cmp-long v0, v5, v7

    if-lez v0, :cond_15f

    goto :goto_186

    .line 145
    :cond_15f
    const/16 v0, 0x11

    aget v3, p2, v0

    add-int/lit8 v3, v3, 0x1

    aput v3, p2, v0

    .line 146
    cmp-long v0, v5, v12

    if-gez v0, :cond_177

    move-wide v12, v5

    move-wide/from16 v15, v21

    move/from16 v18, v23

    move/from16 v19, v18

    move/from16 v20, v19

    const/16 v17, 0x0

    goto :goto_1a7

    .line 147
    :cond_177
    if-nez v0, :cond_186

    cmp-long v0, v15, v21

    if-eqz v0, :cond_186

    move/from16 v17, v23

    move/from16 v18, v17

    move/from16 v19, v18

    move/from16 v20, v19

    goto :goto_1a7

    .line 119
    :cond_186
    :goto_186
    move/from16 v18, v23

    move/from16 v19, v18

    move/from16 v20, v19

    goto :goto_1a7

    .line 128
    :cond_18d
    move-object/from16 v28, v0

    move-object/from16 v29, v3

    move-wide/from16 v25, v10

    goto :goto_19a

    .line 127
    :cond_194
    move-object/from16 v28, v0

    move-object/from16 v29, v3

    move-wide/from16 v25, v10

    .line 119
    :goto_19a
    move/from16 v18, v23

    goto :goto_1a7

    .line 122
    :cond_19d
    move-object/from16 v28, v0

    move-object/from16 v29, v3

    move/from16 v23, v7

    move-object/from16 v24, v8

    move-wide/from16 v25, v10

    .line 119
    :goto_1a7
    add-int/lit8 v14, v14, 0x1

    move/from16 v7, v23

    move-object/from16 v8, v24

    move-wide/from16 v10, v25

    move-object/from16 v0, v28

    move-object/from16 v3, v29

    goto/16 :goto_63

    .line 149
    :cond_1b5
    move/from16 v23, v7

    move-wide/from16 v25, v10

    cmp-long v0, v15, v25

    if-nez v0, :cond_1c0

    move/from16 v7, v23

    goto :goto_1c5

    :cond_1c0
    if-eqz v17, :cond_1c4

    const/4 v7, 0x2

    goto :goto_1c5

    :cond_1c4
    move v7, v6

    :goto_1c5
    aput v7, p2, p0

    .line 150
    if-nez v0, :cond_1e2

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "candidate_mismatch"

    .line 151
    if-eqz v18, :cond_1dc

    .line 152
    if-eqz v19, :cond_1d9

    .line 153
    if-nez v20, :cond_1d6

    const/16 v5, 0x20

    goto :goto_1de

    .line 154
    :cond_1d6
    const/16 v5, 0x21

    goto :goto_1de

    .line 152
    :cond_1d9
    const/16 v5, 0x1f

    goto :goto_1de

    .line 151
    :cond_1dc
    const/16 v5, 0x1e

    .line 154
    :goto_1de
    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_1e2
    .catchall {:try_start_65 .. :try_end_1e2} :catchall_206

    .line 155
    :cond_1e2
    if-nez v17, :cond_1ee

    .line 156
    nop

    .line 158
    :try_start_1e5
    aget v0, p2, p0

    invoke-static {v2, v4, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lorg/json/JSONArray;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    :try_end_1ea
    .catchall {:try_start_1e5 .. :try_end_1ea} :catchall_1eb

    goto :goto_1ec

    .line 159
    :catchall_1eb
    move-exception v0

    :goto_1ec
    nop

    .line 156
    return-wide v15

    .line 155
    :cond_1ee
    :try_start_1ee
    new-instance v0, Ljava/io/IOException;

    const-string v3, "ambiguous_candidate"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 111
    :cond_1f6
    move/from16 v23, v7

    const/16 p0, 0x12

    .line 112
    aput v23, p2, p0

    .line 113
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const-string v3, "search_empty"

    const/16 v5, 0x1d

    invoke-direct {v0, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_206
    .catchall {:try_start_1ee .. :try_end_206} :catchall_206

    .line 158
    :catchall_206
    move-exception v0

    goto :goto_20b

    :catchall_208
    move-exception v0

    const/16 p0, 0x12

    :goto_20b
    move-object v3, v0

    :try_start_20c
    aget v0, p2, p0

    invoke-static {v2, v4, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lorg/json/JSONArray;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    :try_end_211
    .catchall {:try_start_20c .. :try_end_211} :catchall_212

    goto :goto_213

    .line 159
    :catchall_212
    move-exception v0

    :goto_213
    nop

    .line 160
    throw v3

    .line 106
    :cond_215
    new-instance v0, Ljava/io/IOException;

    const-string v1, "search_status"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 183
    const-string v0, ""

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-le v1, v2, :cond_d

    goto :goto_20

    .line 184
    :cond_d
    sget-object v1, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 185
    const-string v1, "[\\p{Z}\\s\\p{Punct}\u3001\uff0c\uff1b]+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 184
    return-object p0

    .line 183
    :cond_20
    :goto_20
    return-object v0
.end method

.method private static searchShape(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)[I
    .registers 9

    .line 165
    const/16 v0, 0x13

    new-array v0, v0, [I

    const/16 v1, 0xc

    const/4 v2, -0x1

    aput v2, v0, v1

    .line 166
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    filled-new-array {v1, v2, p0}, [Ljava/lang/String;

    move-result-object p0

    .line 167
    const/4 v1, 0x0

    move v2, v1

    :goto_15
    const/4 v3, 0x3

    if-ge v2, v3, :cond_7b

    .line 168
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    aput v4, v0, v2

    .line 169
    move v4, v1

    :goto_21
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_4f

    .line 170
    invoke-virtual {v3, v4}, Ljava/lang/String;->codePointAt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v4, v6

    .line 171
    invoke-static {v5}, Ljava/lang/Character;->getType(I)I

    move-result v6

    const/16 v7, 0x10

    if-ne v6, v7, :cond_40

    add-int/lit8 v6, v2, 0x3

    aget v7, v0, v6

    add-int/lit8 v7, v7, 0x1

    aput v7, v0, v6

    .line 172
    :cond_40
    invoke-static {v5}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v5

    if-eqz v5, :cond_4e

    add-int/lit8 v5, v2, 0x6

    aget v6, v0, v5

    add-int/lit8 v6, v6, 0x1

    aput v6, v0, v5

    .line 173
    :cond_4e
    goto :goto_21

    .line 174
    :cond_4f
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    move v5, v1

    .line 175
    :goto_54
    const/16 v6, 0x200b

    if-ge v5, v4, :cond_61

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_61

    add-int/lit8 v5, v5, 0x1

    goto :goto_54

    .line 176
    :cond_61
    :goto_61
    if-le v4, v5, :cond_6e

    add-int/lit8 v7, v4, -0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_6e

    add-int/lit8 v4, v4, -0x1

    goto :goto_61

    .line 177
    :cond_6e
    add-int/lit8 v6, v2, 0x9

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v5, v3

    sub-int/2addr v5, v4

    aput v5, v0, v6

    .line 167
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 179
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
