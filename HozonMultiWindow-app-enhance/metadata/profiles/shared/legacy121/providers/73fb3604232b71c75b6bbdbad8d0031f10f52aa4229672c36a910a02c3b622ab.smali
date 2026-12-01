.class final Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;
.super Ljava/lang/Object;
.source "SearchCandidateDiagnostics.java"


# static fields
.field private static final HEAD:[Ljava/lang/String;

.field private static final HEADER:I = 0x4

.field private static final LIMIT:I = 0x3

.field private static final ROW:[Ljava/lang/String;

.field private static final WIDTH:I = 0x8


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 12
    const-string v0, "candidate_count"

    const-string v1, "match_outcome"

    const-string v2, "track_duration_ms"

    const-string v3, "returned_bucket"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->HEAD:[Ljava/lang/String;

    .line 13
    const-string v7, "album_relation"

    const-string v8, "eligible"

    const-string v1, "id_group"

    const-string v2, "title_pass"

    const-string v3, "valid_pass"

    const-string v4, "artist_pass"

    const-string v5, "duration_ms"

    const-string v6, "duration_diff_ms"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->ROW:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fields([I)Ljava/lang/String;
    .registers 9

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 118
    const/4 v1, 0x0

    move v2, v1

    :goto_7
    const/16 v3, 0x3d

    const/4 v4, 0x4

    if-ge v2, v4, :cond_26

    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->HEAD:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, p0, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 119
    :cond_26
    move v2, v1

    :goto_27
    const/4 v5, 0x3

    if-ge v2, v5, :cond_5a

    move v5, v1

    :goto_2b
    const/16 v6, 0x8

    if-ge v5, v6, :cond_57

    .line 120
    const-string v6, " c"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x5f

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->ROW:[Ljava/lang/String;

    aget-object v7, v7, v5

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    mul-int/lit8 v7, v2, 0x8

    add-int/2addr v7, v4

    add-int/2addr v7, v5

    aget v7, p0, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 119
    add-int/lit8 v5, v5, 0x1

    goto :goto_2b

    :cond_57
    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    .line 121
    :cond_5a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 85
    const-string v0, ""

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-le v1, v2, :cond_d

    goto :goto_20

    .line 86
    :cond_d
    sget-object v1, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 87
    const-string v1, "[\\p{Z}\\s\\p{Punct}\u3001\uff0c\uff1b]+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 86
    return-object p0

    .line 85
    :cond_20
    :goto_20
    return-object v0
.end method

.method private static normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 80
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-le v0, v1, :cond_b

    goto :goto_10

    :cond_b
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_12

    :cond_10
    :goto_10
    const-string p0, ""

    :goto_12
    return-object p0
.end method

.method static record(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lorg/json/JSONArray;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    .registers 29

    .line 19
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, ""

    const-string v3, "name"

    if-eqz v1, :cond_1e7

    :try_start_a
    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_1e7

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    const-wide/32 v8, 0x7fffffff

    cmp-long v4, v4, v8

    if-lez v4, :cond_1d

    goto/16 :goto_1e7

    .line 20
    :cond_1d
    const/16 v4, 0x1c

    new-array v4, v4, [I

    .line 21
    const/4 v5, -0x1

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    .line 22
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    long-to-int v5, v10

    const/4 v10, 0x0

    aput v5, v4, v10

    .line 23
    const/4 v5, 0x4

    if-nez v0, :cond_30

    move v11, v10

    goto :goto_38

    :cond_30
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v11

    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    :goto_38
    const/4 v12, 0x1

    aput v11, v4, v12

    .line 24
    const/4 v11, 0x3

    if-nez v0, :cond_40

    move v13, v10

    goto :goto_48

    :cond_40
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v13

    invoke-static {v11, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    :goto_48
    const/4 v14, 0x2

    aput v13, v4, v14

    .line 25
    aput p3, v4, v11

    .line 26
    new-array v11, v11, [J

    .line 27
    nop

    .line 28
    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v13}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v15}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 v16, v5

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 29
    move-wide/from16 v17, v8

    move v8, v10

    move v9, v8

    :goto_68
    aget v10, v4, v14

    if-ge v8, v10, :cond_1d9

    .line 30
    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 31
    if-nez v10, :cond_79

    move/from16 v20, v8

    move-object/from16 v21, v11

    move v8, v12

    goto/16 :goto_1cd

    .line 32
    :cond_79
    mul-int/lit8 v19, v8, 0x8

    add-int/lit8 v19, v19, 0x4

    .line 33
    const-string v14, "id"

    invoke-virtual {v10, v14, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v20

    .line 34
    nop

    .line 35
    cmp-long v14, v20, v6

    if-lez v14, :cond_9d

    .line 36
    const/4 v12, 0x0

    :cond_89
    if-ge v12, v9, :cond_94

    aget-wide v22, v11, v12

    cmp-long v22, v22, v20

    add-int/lit8 v12, v12, 0x1

    if-nez v22, :cond_89

    goto :goto_95

    :cond_94
    const/4 v12, 0x0

    .line 37
    :goto_95
    if-nez v12, :cond_9e

    aput-wide v20, v11, v9

    add-int/lit8 v12, v9, 0x1

    move v9, v12

    goto :goto_9e

    .line 35
    :cond_9d
    const/4 v12, 0x0

    .line 39
    :cond_9e
    :goto_9e
    aput v12, v4, v19

    .line 40
    add-int/lit8 v12, v19, 0x1

    invoke-virtual {v10, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b2

    const/4 v6, 0x1

    goto :goto_b3

    :cond_b2
    const/4 v6, 0x0

    :goto_b3
    aput v6, v4, v12

    .line 41
    const-string v6, "duration"

    const-string v7, "dt"

    move/from16 v20, v8

    move/from16 p3, v9

    move-object/from16 v21, v11

    move/from16 v22, v12

    const-wide/16 v8, 0x0

    invoke-virtual {v10, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    invoke-virtual {v10, v6, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 42
    cmp-long v11, v6, v8

    if-lez v11, :cond_d5

    cmp-long v11, v6, v17

    if-gtz v11, :cond_d5

    const/4 v11, 0x1

    goto :goto_d6

    :cond_d5
    const/4 v11, 0x0

    .line 43
    :goto_d6
    const-string v12, "artists"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 44
    if-nez v12, :cond_e4

    const-string v12, "ar"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 45
    :cond_e4
    const/16 v8, 0x10

    if-lez v14, :cond_fa

    if-eqz v11, :cond_fa

    if-eqz v12, :cond_fa

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-lez v9, :cond_fa

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-gt v9, v8, :cond_fa

    const/4 v9, 0x1

    goto :goto_fb

    :cond_fa
    const/4 v9, 0x0

    .line 46
    :goto_fb
    add-int/lit8 v14, v19, 0x2

    if-eqz v9, :cond_102

    const/16 v24, 0x1

    goto :goto_104

    :cond_102
    const/16 v24, 0x0

    :goto_104
    aput v24, v4, v14

    .line 47
    if-eqz v11, :cond_11c

    .line 48
    add-int/lit8 v11, v19, 0x4

    long-to-int v14, v6

    aput v14, v4, v11

    .line 49
    add-int/lit8 v11, v19, 0x5

    move/from16 v24, v9

    iget-wide v8, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    sub-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    long-to-int v6, v6

    aput v6, v4, v11

    goto :goto_11e

    .line 47
    :cond_11c
    move/from16 v24, v9

    .line 51
    :goto_11e
    if-eqz v12, :cond_174

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_174

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/16 v14, 0x10

    if-gt v6, v14, :cond_174

    .line 52
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 53
    nop

    .line 54
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_136
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_161

    .line 55
    invoke-virtual {v12, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 56
    if-nez v9, :cond_144

    move-object v9, v2

    goto :goto_148

    :cond_144
    invoke-virtual {v9, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 57
    :goto_148
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    const/16 v14, 0x200

    if-le v11, v14, :cond_152

    const/4 v7, 0x0

    goto :goto_162

    .line 58
    :cond_152
    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 59
    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v8, v11

    .line 60
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    add-int/lit8 v7, v7, 0x1

    goto :goto_136

    :cond_161
    const/4 v7, 0x1

    .line 62
    :goto_162
    if-eqz v7, :cond_174

    add-int/lit8 v7, v19, 0x3

    if-nez v8, :cond_171

    invoke-virtual {v15, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_16f

    goto :goto_171

    :cond_16f
    const/4 v6, 0x0

    goto :goto_172

    :cond_171
    :goto_171
    const/4 v6, 0x1

    :goto_172
    aput v6, v4, v7

    .line 64
    :cond_174
    const-string v6, "album"

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 65
    if-nez v6, :cond_182

    const-string v6, "al"

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 66
    :cond_182
    const/4 v7, 0x0

    if-nez v6, :cond_186

    :goto_185
    goto :goto_18b

    :cond_186
    invoke-virtual {v6, v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_185

    :goto_18b
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->normalizeAlbum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 68
    add-int/lit8 v7, v19, 0x6

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1a8

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_19e

    goto :goto_1a8

    :cond_19e
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a6

    const/4 v6, 0x1

    goto :goto_1a9

    :cond_1a6
    const/4 v6, 0x2

    goto :goto_1a9

    :cond_1a8
    :goto_1a8
    const/4 v6, 0x0

    :goto_1a9
    aput v6, v4, v7

    .line 69
    add-int/lit8 v6, v19, 0x7

    .line 70
    aget v7, v4, v22

    const/4 v8, 0x1

    if-ne v7, v8, :cond_1c8

    if-eqz v24, :cond_1c8

    add-int/lit8 v7, v19, 0x3

    aget v7, v4, v7

    if-ne v7, v8, :cond_1c8

    add-int/lit8 v19, v19, 0x5

    aget v7, v4, v19

    if-ltz v7, :cond_1c8

    aget v7, v4, v19

    const/16 v9, 0x1f40

    if-gt v7, v9, :cond_1c8

    move v7, v8

    goto :goto_1c9

    :cond_1c8
    const/4 v7, 0x0

    :goto_1c9
    aput v7, v4, v6

    move/from16 v9, p3

    .line 29
    :goto_1cd
    add-int/lit8 v6, v20, 0x1

    move v12, v8

    move-object/from16 v11, v21

    const/4 v10, 0x0

    const/4 v14, 0x2

    move v8, v6

    const-wide/16 v6, 0x0

    goto/16 :goto_68

    .line 72
    :cond_1d9
    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->searchCandidates(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    :try_end_1de
    .catchall {:try_start_a .. :try_end_1de} :catchall_1df

    .line 76
    goto :goto_1e6

    .line 73
    :catchall_1df
    move-exception v0

    .line 74
    :try_start_1e0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->captureFailure()V
    :try_end_1e3
    .catchall {:try_start_1e0 .. :try_end_1e3} :catchall_1e4

    .line 75
    :goto_1e3
    goto :goto_1e6

    :catchall_1e4
    move-exception v0

    goto :goto_1e3

    .line 77
    :goto_1e6
    return-void

    .line 19
    :cond_1e7
    :goto_1e7
    return-void
.end method

.method static valid([I)Z
    .registers 17

    .line 91
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_f8

    array-length v2, v0

    const/16 v3, 0x1c

    if-ne v2, v3, :cond_f8

    aget v2, v0, v1

    if-lez v2, :cond_f8

    const/4 v2, 0x1

    aget v3, v0, v2

    if-ltz v3, :cond_f8

    aget v3, v0, v2

    const/4 v4, 0x4

    if-gt v3, v4, :cond_f8

    const/4 v3, 0x2

    aget v5, v0, v3

    aget v6, v0, v2

    .line 92
    const/4 v7, 0x3

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ne v5, v6, :cond_f8

    aget v5, v0, v7

    if-ltz v5, :cond_f8

    aget v5, v0, v7

    if-le v5, v7, :cond_2e

    goto/16 :goto_f8

    .line 93
    :cond_2e
    move v5, v1

    :goto_2f
    if-ge v5, v7, :cond_f7

    .line 94
    mul-int/lit8 v6, v5, 0x8

    add-int/2addr v6, v4

    .line 95
    aget v8, v0, v3

    const/16 v9, 0x8

    const/4 v10, -0x1

    if-lt v5, v8, :cond_4a

    .line 96
    move v8, v1

    :goto_3c
    if-ge v8, v9, :cond_48

    add-int v11, v6, v8

    aget v11, v0, v11

    if-eq v11, v10, :cond_45

    return v1

    :cond_45
    add-int/lit8 v8, v8, 0x1

    goto :goto_3c

    .line 97
    :cond_48
    goto/16 :goto_f0

    .line 99
    :cond_4a
    aget v8, v0, v6

    if-ne v8, v10, :cond_5d

    .line 100
    move v8, v1

    :goto_4f
    if-ge v8, v9, :cond_5b

    add-int v11, v6, v8

    aget v11, v0, v11

    if-eq v11, v10, :cond_58

    return v1

    :cond_58
    add-int/lit8 v8, v8, 0x1

    goto :goto_4f

    .line 101
    :cond_5b
    goto/16 :goto_f0

    .line 103
    :cond_5d
    aget v8, v0, v6

    if-ltz v8, :cond_f6

    aget v8, v0, v6

    add-int/lit8 v9, v5, 0x1

    if-gt v8, v9, :cond_f6

    add-int/lit8 v8, v6, 0x1

    aget v9, v0, v8

    if-ltz v9, :cond_f6

    aget v9, v0, v8

    if-gt v9, v2, :cond_f6

    add-int/lit8 v9, v6, 0x2

    aget v11, v0, v9

    if-ltz v11, :cond_f6

    aget v11, v0, v9

    if-gt v11, v2, :cond_f6

    add-int/lit8 v11, v6, 0x3

    aget v12, v0, v11

    if-lt v12, v10, :cond_f6

    aget v12, v0, v11

    if-gt v12, v2, :cond_f6

    add-int/lit8 v12, v6, 0x4

    aget v13, v0, v12

    if-lt v13, v10, :cond_f6

    aget v13, v0, v12

    if-eqz v13, :cond_f6

    add-int/lit8 v13, v6, 0x5

    aget v14, v0, v13

    if-lt v14, v10, :cond_f6

    add-int/lit8 v10, v6, 0x6

    aget v14, v0, v10

    if-ltz v14, :cond_f6

    aget v10, v0, v10

    if-gt v10, v3, :cond_f6

    add-int/lit8 v6, v6, 0x7

    aget v10, v0, v6

    if-ltz v10, :cond_f6

    aget v10, v0, v6

    if-le v10, v2, :cond_aa

    goto :goto_f6

    .line 107
    :cond_aa
    aget v10, v0, v12

    if-gez v10, :cond_b0

    move v10, v2

    goto :goto_b1

    :cond_b0
    move v10, v1

    :goto_b1
    aget v14, v0, v13

    if-gez v14, :cond_b7

    move v14, v2

    goto :goto_b8

    :cond_b7
    move v14, v1

    :goto_b8
    if-eq v10, v14, :cond_bb

    return v1

    .line 108
    :cond_bb
    aget v10, v0, v12

    if-lez v10, :cond_d2

    aget v10, v0, v12

    int-to-long v14, v10

    aget v10, v0, v1

    int-to-long v3, v10

    sub-long/2addr v14, v3

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    aget v10, v0, v13

    int-to-long v14, v10

    cmp-long v3, v3, v14

    if-eqz v3, :cond_d2

    return v1

    .line 109
    :cond_d2
    aget v3, v0, v8

    if-ne v3, v2, :cond_ea

    aget v3, v0, v9

    if-ne v3, v2, :cond_ea

    aget v3, v0, v11

    if-ne v3, v2, :cond_ea

    aget v3, v0, v13

    if-ltz v3, :cond_ea

    aget v3, v0, v13

    const/16 v4, 0x1f40

    if-gt v3, v4, :cond_ea

    move v3, v2

    goto :goto_eb

    :cond_ea
    move v3, v1

    .line 111
    :goto_eb
    aget v4, v0, v6

    if-eq v4, v3, :cond_f0

    return v1

    .line 93
    :cond_f0
    :goto_f0
    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x4

    goto/16 :goto_2f

    .line 106
    :cond_f6
    :goto_f6
    return v1

    .line 113
    :cond_f7
    return v2

    .line 92
    :cond_f8
    :goto_f8
    return v1
.end method
