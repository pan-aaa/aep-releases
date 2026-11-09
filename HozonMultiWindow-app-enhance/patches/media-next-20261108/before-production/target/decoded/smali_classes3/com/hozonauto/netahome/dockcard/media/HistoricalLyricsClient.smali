.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.super Ljava/lang/Object;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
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

    .line 76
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

    .line 77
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

    .line 78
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

    .line 79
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

    .line 76
    :goto_6a
    return p0
.end method

.method private static get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    const-string v0, ""

    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 128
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

    .line 129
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

    .line 130
    invoke-virtual {v1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_111

    .line 131
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 132
    invoke-virtual {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attach(Ljava/net/HttpURLConnection;)Z

    move-result v1

    if-eqz v1, :cond_106

    .line 134
    const/16 v1, 0xbb8

    :try_start_49
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 135
    const/16 v1, 0xfa0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 136
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 137
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 138
    const-string v2, "GET"

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 139
    const-string v2, "Referer"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v2, "Accept-Encoding"

    const-string v3, "identity"

    invoke-virtual {p0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    const-string v2, "Cookie"

    invoke-virtual {p0, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const-string v2, "Authorization"

    invoke-virtual {p0, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_f6

    .line 145
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 146
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2
    :try_end_89
    .catchall {:try_start_49 .. :try_end_89} :catchall_fe

    .line 147
    int-to-long v4, p1

    cmp-long v0, v2, v4

    const-string v2, "body_bound"

    if-gtz v0, :cond_f0

    .line 148
    :try_start_90
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_fe

    .line 149
    :try_start_94
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    const/16 v4, 0x2000

    invoke-static {p1, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_9f
    .catchall {:try_start_94 .. :try_end_9f} :catchall_e4

    .line 150
    const/16 v4, 0x1000

    :try_start_a1
    new-array v4, v4, [B

    .line 151
    move v5, v1

    .line 153
    :goto_a4
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 154
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6

    .line 155
    if-gez v6, :cond_ca

    .line 161
    invoke-virtual {p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 162
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    sget-object p4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p3, p4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_bb
    .catchall {:try_start_a1 .. :try_end_bb} :catchall_da

    .line 163
    :try_start_bb
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_e4

    if-eqz v0, :cond_c3

    :try_start_c0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_fe

    .line 164
    :cond_c3
    invoke-virtual {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 162
    return-object p1

    .line 156
    :cond_ca
    if-nez v6, :cond_cd

    goto :goto_a4

    .line 157
    :cond_cd
    add-int/2addr v5, v6

    .line 158
    if-gt v5, p1, :cond_d4

    .line 159
    :try_start_d0
    invoke-virtual {v3, v4, v1, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 160
    goto :goto_a4

    .line 158
    :cond_d4
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_da
    .catchall {:try_start_d0 .. :try_end_da} :catchall_da

    .line 148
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

    .line 147
    :cond_f0
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 144
    :cond_f6
    new-instance p1, Ljava/io/IOException;

    const-string p3, "http_status"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_fe
    .catchall {:try_start_ec .. :try_end_fe} :catchall_fe

    .line 164
    :catchall_fe
    move-exception p1

    invoke-virtual {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->detach(Ljava/net/HttpURLConnection;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1

    .line 132
    :cond_106
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "cancelled"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 130
    :cond_111
    new-instance p0, Ljava/io/IOException;

    const-string p1, "endpoint"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static match(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)J
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    move-object/from16 v0, p1

    new-instance v1, Lorg/json/JSONObject;

    move-object/from16 v2, p0

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 85
    const-string v2, "code"

    const/16 v3, 0xc8

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v3, :cond_150

    .line 86
    const-string v2, "result"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 87
    if-nez v1, :cond_1d

    const/4 v1, 0x0

    goto :goto_23

    :cond_1d
    const-string v2, "songs"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 88
    :goto_23
    if-eqz v1, :cond_148

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-eqz v2, :cond_148

    .line 89
    nop

    .line 90
    nop

    .line 91
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 92
    const-wide/16 v5, 0x0

    const-wide v7, 0x7fffffffffffffffL

    move-wide v10, v5

    const/4 v9, 0x0

    const/4 v12, 0x0

    :goto_43
    const/4 v13, 0x3

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    if-ge v9, v13, :cond_131

    .line 93
    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 94
    if-eqz v13, :cond_121

    const-string v14, "name"

    const-string v15, ""

    invoke-virtual {v13, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6e

    move-object/from16 v18, v1

    move-object/from16 v19, v2

    move-wide/from16 v20, v5

    goto/16 :goto_127

    .line 95
    :cond_6e
    const-string v4, "id"

    invoke-virtual {v13, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v16

    const-string v4, "dt"

    move-object/from16 v18, v1

    move-object/from16 v19, v2

    invoke-virtual {v13, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    const-string v4, "duration"

    invoke-virtual {v13, v4, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 96
    const-string v4, "artists"

    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 97
    if-nez v4, :cond_92

    const-string v4, "ar"

    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 98
    :cond_92
    cmp-long v13, v16, v5

    if-lez v13, :cond_11e

    cmp-long v13, v1, v5

    if-lez v13, :cond_11e

    const-wide/32 v20, 0x7fffffff

    cmp-long v13, v1, v20

    if-gtz v13, :cond_11e

    if-eqz v4, :cond_11e

    .line 99
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-eqz v13, :cond_11b

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v13

    move-wide/from16 v20, v5

    const/16 v5, 0x10

    if-le v13, v5, :cond_b5

    goto/16 :goto_127

    .line 100
    :cond_b5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 101
    nop

    .line 102
    const/4 v6, 0x0

    const/4 v13, 0x0

    :goto_bd
    move-wide/from16 v22, v1

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v6, v1, :cond_f4

    .line 103
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 104
    if-nez v1, :cond_cd

    move-object v1, v15

    goto :goto_d1

    :cond_cd
    invoke-virtual {v1, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 105
    :goto_d1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    move-object/from16 v24, v1

    const/16 v1, 0x200

    if-gt v2, v1, :cond_ec

    .line 106
    invoke-static/range {v24 .. v24}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 107
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v13, v2

    .line 108
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    add-int/lit8 v6, v6, 0x1

    move-wide/from16 v1, v22

    goto :goto_bd

    .line 105
    :cond_ec
    new-instance v0, Ljava/io/IOException;

    const-string v1, "artist_bound"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 110
    :cond_f4
    invoke-virtual {v3, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    or-int/2addr v1, v13

    .line 111
    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long v4, v22, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    .line 112
    if-eqz v1, :cond_127

    const-wide/16 v1, 0x1f40

    cmp-long v1, v4, v1

    if-lez v1, :cond_10a

    goto :goto_127

    .line 113
    :cond_10a
    cmp-long v1, v4, v7

    if-gez v1, :cond_113

    move-wide v7, v4

    move-wide/from16 v10, v16

    const/4 v12, 0x0

    goto :goto_127

    .line 114
    :cond_113
    if-nez v1, :cond_127

    cmp-long v1, v10, v16

    if-eqz v1, :cond_127

    const/4 v12, 0x1

    goto :goto_127

    .line 99
    :cond_11b
    move-wide/from16 v20, v5

    goto :goto_127

    .line 98
    :cond_11e
    move-wide/from16 v20, v5

    goto :goto_127

    .line 94
    :cond_121
    move-object/from16 v18, v1

    move-object/from16 v19, v2

    move-wide/from16 v20, v5

    .line 92
    :cond_127
    :goto_127
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    move-wide/from16 v5, v20

    goto/16 :goto_43

    .line 116
    :cond_131
    move-wide/from16 v20, v5

    cmp-long v0, v10, v20

    if-eqz v0, :cond_13b

    if-eqz v12, :cond_13a

    goto :goto_13b

    .line 117
    :cond_13a
    return-wide v10

    .line 116
    :cond_13b
    :goto_13b
    new-instance v0, Ljava/io/IOException;

    if-eqz v12, :cond_142

    const-string v1, "ambiguous_candidate"

    goto :goto_144

    :cond_142
    const-string v1, "candidate_mismatch"

    :goto_144
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 88
    :cond_148
    new-instance v0, Ljava/io/IOException;

    const-string v1, "search_empty"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    :cond_150
    new-instance v0, Ljava/io/IOException;

    const-string v1, "search_status"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 121
    const-string v0, ""

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-le v1, v2, :cond_d

    goto :goto_20

    .line 122
    :cond_d
    sget-object v1, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 123
    const-string v1, "[\\p{Z}\\s\\p{Punct}\u3001\uff0c\uff1b]+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 122
    return-object p0

    .line 121
    :cond_20
    :goto_20
    return-object v0
.end method


# virtual methods
.method fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v0

    if-eqz v0, :cond_d0

    .line 54
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x4650

    add-long/2addr v0, v2

    .line 55
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 56
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/api/search/get?type=1&offset=0&limit=3&s="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x40000

    invoke-static {v2, v3, p2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object v2

    .line 59
    :try_start_47
    invoke-static {v2, p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->match(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)J

    move-result-wide v2

    .line 60
    invoke-virtual {p2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 61
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/api/song/lyric?id="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, "&lv=-1&kv=-1&tv=-1"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/high16 v4, 0x60000

    invoke-static {p1, v4, p2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->get(Ljava/lang/String;ILcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;J)Ljava/lang/String;

    move-result-object p1

    .line 63
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 64
    const-string p1, "code"

    const/16 v5, 0xc8

    invoke-virtual {v4, p1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v5, :cond_bf

    const-string p1, "nolyric"

    const/4 v5, 0x0

    invoke-virtual {v4, p1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_bf

    const-string p1, "uncollected"

    .line 65
    invoke-virtual {v4, p1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_bf

    .line 66
    const-string p1, "lrc"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 67
    const/4 v4, 0x0

    if-nez p1, :cond_97

    :goto_96
    goto :goto_9e

    :cond_97
    const-string v5, "lyric"

    invoke-virtual {p1, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_96

    .line 68
    :goto_9e
    if-eqz v4, :cond_b7

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p1

    const/high16 v5, 0x10000

    if-gt p1, v5, :cond_b7

    .line 69
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object p1

    if-eqz p1, :cond_b7

    .line 70
    invoke-virtual {p2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->check(J)V

    .line 71
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    invoke-direct {p1, v4, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;-><init>(Ljava/lang/String;J)V

    return-object p1

    .line 69
    :cond_b7
    new-instance p1, Ljava/io/IOException;

    const-string p2, "invalid_lrc"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 65
    :cond_bf
    new-instance p1, Ljava/io/IOException;

    const-string p2, "no_lyrics"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_c7
    .catch Lorg/json/JSONException; {:try_start_47 .. :try_end_c7} :catch_c7

    .line 72
    :catch_c7
    move-exception p1

    new-instance p2, Ljava/io/IOException;

    const-string v0, "malformed_json"

    invoke-direct {p2, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 53
    :cond_d0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "metadata_unavailable"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
