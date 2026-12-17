.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Attempt"
.end annotation


# instance fields
.field final deadline:J

.field failure:I

.field final provider:I

.field final request:I

.field retryable:Z


# direct methods
.method constructor <init>(IIJ)V
    .locals 0

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 293
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    .line 294
    iput p2, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    .line 295
    iput-wide p3, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->deadline:J

    .line 296
    return-void
.end method

.method private fetch(Ljava/lang/String;I)Ljava/lang/String;
    .locals 9

    .line 299
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$000()[Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    aget-object v0, v0, v1

    .line 300
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 301
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$100()Z

    move-result v3

    const/4 v4, 0x0

    const/16 v5, 0xa

    if-nez v3, :cond_8

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->deadline:J

    invoke-virtual {v0, v6, v7}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->acquire(J)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_4

    .line 307
    :cond_0
    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->deadline:J

    iget v3, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    invoke-static {p1, v6, v7, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$300(Ljava/lang/String;JI)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1

    .line 308
    iget-boolean v3, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->cancelled:Z

    if-nez v3, :cond_1

    iget v3, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status:I

    iget v6, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failureKind:I

    invoke-virtual {v0, v3, v6}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->record(II)V

    .line 309
    :cond_1
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    iget v3, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status:I

    const/4 v6, 0x4

    if-nez v3, :cond_2

    move v3, v6

    goto :goto_0

    :cond_2
    iget v3, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status:I

    .line 310
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long/2addr v7, v1

    invoke-static {v7, v8}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$400(J)I

    move-result v1

    .line 309
    invoke-static {v0, p2, v3, v1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 311
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->body:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->body:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    .line 317
    :cond_3
    iget-object p1, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->body:Ljava/lang/String;

    return-object p1

    .line 312
    :cond_4
    :goto_1
    iget-boolean v0, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->cancelled:Z

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$500(Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;)I

    move-result v5

    :goto_2
    iput v5, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    .line 313
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->retryable:Z

    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->cancelled:Z

    if-nez v1, :cond_7

    iget v1, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status:I

    if-eqz v1, :cond_6

    iget p1, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status:I

    const/16 v1, 0x1f4

    if-lt p1, v1, :cond_7

    :cond_6
    const/4 p1, 0x1

    goto :goto_3

    :cond_7
    const/4 p1, 0x0

    :goto_3
    or-int/2addr p1, v0

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->retryable:Z

    .line 314
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    invoke-static {p1, p2, v6, v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 315
    return-object v4

    .line 302
    :cond_8
    :goto_4
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$100()Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_5

    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->deadline:J

    cmp-long p1, v0, v2

    if-ltz p1, :cond_a

    .line 303
    const/16 v5, 0x9

    goto :goto_5

    :cond_a
    const/4 v5, 0x5

    :goto_5
    iput v5, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    .line 304
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    const/16 v0, 0x8

    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    invoke-static {p1, p2, v0, v1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 305
    return-object v4
.end method


# virtual methods
.method search(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 322
    move-object/from16 v1, p0

    move-object/from16 v0, p7

    const-string v2, "lyric"

    iget v3, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    const-string v4, ""

    const/16 v5, 0xa

    const/4 v6, 0x6

    const/16 v7, 0x1f

    const/16 v9, 0xb

    const/16 v10, 0x22

    const/16 v11, 0x23

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x4

    if-ne v3, v15, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 323
    iget v3, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    invoke-static {v3, v7, v14, v12}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 324
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v16, 0x0

    const-string v8, "https://api.qishui.com/luna/pc/track_v2?track_id="

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "&media_type=track&aid=386088&device_platform=web&channel=pc_web"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v10}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->fetch(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 326
    if-eqz v3, :cond_6

    .line 328
    :try_start_0
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 329
    const-string v3, "seo_track"

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 330
    if-nez v3, :cond_0

    move-object v3, v8

    .line 331
    :cond_0
    const-string v7, "track"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 332
    const-string v14, "status_code"

    invoke-virtual {v8, v14, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    if-nez v14, :cond_4

    if-eqz v7, :cond_4

    const-string v14, "id"

    invoke-virtual {v7, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 333
    new-array v0, v6, [I

    move-object/from16 v18, p1

    move-object/from16 v19, p3

    move-object/from16 v20, p4

    move-wide/from16 v21, p5

    move-object/from16 v23, v0

    move-object/from16 v17, v7

    invoke-static/range {v17 .. v23}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$600(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    move-result-object v0

    .line 334
    if-eqz v0, :cond_4

    .line 335
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 336
    if-nez v3, :cond_1

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 337
    :cond_1
    if-nez v3, :cond_2

    move-object/from16 v2, v16

    goto :goto_0

    :cond_2
    const-string v2, "content"

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$700(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object v2

    .line 338
    :goto_0
    if-nez v2, :cond_3

    .line 339
    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->url:Ljava/lang/String;

    invoke-direct {v1, v3, v10}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->fetch(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 340
    if-eqz v3, :cond_3

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$800(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object v2

    .line 342
    :cond_3
    if-eqz v2, :cond_4

    new-instance v3, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;

    iget v7, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    invoke-direct {v3, v0, v2, v7}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;-><init>(Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;I)V

    return-object v3

    .line 345
    :cond_4
    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    invoke-static {v0, v11, v5, v12}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 348
    goto :goto_1

    .line 346
    :catch_0
    move-exception v0

    .line 347
    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    invoke-static {v0, v11, v15, v9}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    goto :goto_1

    .line 322
    :cond_5
    const/16 v16, 0x0

    .line 351
    :cond_6
    :goto_1
    invoke-static/range {p3 .. p3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 352
    invoke-virtual/range {p1 .. p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    move-object/from16 v2, p3

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget v3, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    if-ne v3, v12, :cond_7

    .line 353
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_2

    :cond_7
    move v3, v13

    goto :goto_3

    .line 352
    :cond_8
    move-object/from16 v2, p3

    .line 353
    :cond_9
    :goto_2
    const/4 v3, 0x1

    .line 354
    :goto_3
    iget v7, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    if-eq v7, v6, :cond_b

    iget v6, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    const/4 v7, 0x5

    if-ne v6, v7, :cond_a

    goto :goto_4

    :cond_a
    move v6, v13

    goto :goto_5

    :cond_b
    :goto_4
    const/4 v6, 0x1

    .line 355
    :goto_5
    move v7, v13

    :goto_6
    const/4 v8, 0x2

    if-eqz v3, :cond_c

    if-nez v6, :cond_c

    move v14, v8

    goto :goto_7

    :cond_c
    const/4 v14, 0x1

    :goto_7
    if-ge v7, v14, :cond_24

    .line 356
    if-nez v7, :cond_e

    if-eqz v6, :cond_d

    goto :goto_8

    :cond_d
    move v14, v13

    goto :goto_9

    :cond_e
    :goto_8
    const/4 v14, 0x1

    .line 357
    :goto_9
    if-eqz v14, :cond_f

    move-object/from16 v18, p2

    goto :goto_a

    :cond_f
    move-object/from16 v18, p1

    .line 358
    :goto_a
    if-eqz v14, :cond_10

    move-object/from16 v19, v0

    goto :goto_b

    :cond_10
    move-object/from16 v19, v2

    .line 359
    :goto_b
    iget v15, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    if-eqz v14, :cond_11

    move v10, v8

    goto :goto_c

    :cond_11
    const/4 v10, 0x1

    :goto_c
    const/16 v11, 0x1f

    const/4 v13, 0x1

    invoke-static {v15, v11, v13, v10}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 360
    iget v10, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    if-eqz v14, :cond_12

    move-object/from16 v20, v4

    goto :goto_d

    :cond_12
    move-object/from16 v20, p4

    :goto_d
    move-wide/from16 v21, p5

    move/from16 v17, v10

    invoke-static/range {v17 .. v22}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v10

    .line 361
    const/16 v13, 0x20

    invoke-direct {v1, v10, v13}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->fetch(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v17

    .line 362
    if-nez v17, :cond_13

    goto/16 :goto_15

    .line 364
    :cond_13
    iget v10, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    if-ne v10, v8, :cond_14

    move-object/from16 v18, p1

    move-object/from16 v20, p4

    move-wide/from16 v21, p5

    move-object/from16 v19, v2

    invoke-static/range {v17 .. v22}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1100(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;

    move-result-object v2

    goto :goto_e

    .line 365
    :cond_14
    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    if-ne v2, v12, :cond_15

    move-object/from16 v18, p1

    move-object/from16 v19, p3

    move-object/from16 v20, p4

    move-wide/from16 v21, p5

    invoke-static/range {v17 .. v22}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1200(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;

    move-result-object v2

    goto :goto_e

    .line 366
    :cond_15
    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    move-object/from16 v19, p1

    move-object/from16 v20, p3

    move-object/from16 v21, p4

    move-wide/from16 v22, p5

    move-object/from16 v18, v17

    move/from16 v17, v2

    invoke-static/range {v17 .. v23}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1300(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;

    move-result-object v2

    .line 367
    :goto_e
    iget v10, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    iget-boolean v13, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->badResponse:Z

    if-eqz v13, :cond_16

    const/4 v13, 0x4

    goto :goto_f

    :cond_16
    move v13, v8

    :goto_f
    iget-object v14, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14

    const/16 v15, 0x21

    invoke-static {v10, v15, v13, v14}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 368
    iget v10, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    iget-object v13, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->rejections:[I

    invoke-static {v10, v15, v13}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1400(II[I)V

    .line 369
    iget-boolean v10, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->badResponse:Z

    if-eqz v10, :cond_17

    iput v9, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    goto/16 :goto_15

    .line 370
    :cond_17
    iget-object v10, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_18

    .line 355
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v2, p3

    const/16 v10, 0x22

    const/16 v11, 0x23

    const/4 v13, 0x0

    const/4 v15, 0x4

    goto/16 :goto_6

    .line 371
    :cond_18
    iget-object v0, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1500(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 372
    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    const/16 v2, 0x259

    invoke-static {v0, v15, v5, v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 373
    return-object v16

    .line 375
    :cond_19
    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    const/16 v3, 0xd

    if-ne v0, v12, :cond_1b

    .line 376
    iget-object v0, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1600(Ljava/util/List;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;

    move-result-object v0

    .line 377
    if-nez v0, :cond_1a

    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    const/16 v4, 0x23

    const/4 v5, 0x0

    invoke-static {v2, v4, v3, v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 378
    :cond_1a
    return-object v0

    .line 380
    :cond_1b
    const/4 v5, 0x0

    .line 381
    move v13, v5

    move-object/from16 v4, v16

    :goto_10
    iget-object v0, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v12, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v13, v0, :cond_23

    .line 382
    iget-object v0, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    .line 383
    iget v5, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    add-int/lit8 v13, v13, 0x1

    const/16 v6, 0x22

    const/4 v7, 0x1

    invoke-static {v5, v6, v7, v13}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 384
    iget-object v5, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->url:Ljava/lang/String;

    invoke-direct {v1, v5, v6}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->fetch(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 385
    if-nez v5, :cond_1c

    goto :goto_14

    .line 388
    :cond_1c
    :try_start_1
    iget v10, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    if-ne v10, v8, :cond_1d

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1700(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object v5

    goto :goto_11

    .line 389
    :cond_1d
    iget v10, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    const/4 v11, 0x4

    if-ne v10, v11, :cond_1e

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$800(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object v5

    goto :goto_11

    .line 390
    :cond_1e
    iget v10, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    invoke-static {v5, v10}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1800(Ljava/lang/String;I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 395
    :goto_11
    nop

    .line 396
    if-nez v5, :cond_1f

    .line 397
    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    const/16 v5, 0x23

    invoke-static {v0, v5, v3, v13}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 398
    const/4 v11, 0x4

    const/16 v14, 0x23

    goto :goto_13

    .line 400
    :cond_1f
    iget v10, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    iget-boolean v11, v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    if-eqz v11, :cond_20

    move v11, v9

    goto :goto_12

    :cond_20
    const/16 v11, 0xc

    :goto_12
    const/16 v14, 0x23

    invoke-static {v10, v14, v11, v13}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 401
    new-instance v10, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;

    iget v11, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->provider:I

    invoke-direct {v10, v0, v5, v11}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;-><init>(Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;I)V

    .line 402
    invoke-static {v10, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$1900(Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;)Z

    move-result v0

    if-eqz v0, :cond_21

    move-object v4, v10

    .line 403
    :cond_21
    iget-boolean v0, v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    if-eqz v0, :cond_22

    goto :goto_14

    :cond_22
    const/4 v11, 0x4

    const/16 v14, 0x23

    goto :goto_13

    .line 391
    :catch_1
    move-exception v0

    .line 392
    iput v9, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    .line 393
    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->request:I

    iget v5, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    const/4 v11, 0x4

    const/16 v14, 0x23

    invoke-static {v0, v14, v11, v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->access$200(IIII)V

    .line 394
    nop

    .line 381
    :goto_13
    goto/16 :goto_10

    .line 405
    :cond_23
    :goto_14
    return-object v4

    .line 407
    :cond_24
    :goto_15
    return-object v16
.end method
