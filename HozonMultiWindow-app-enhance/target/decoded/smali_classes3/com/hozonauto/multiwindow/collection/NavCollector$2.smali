.class Lcom/hozonauto/multiwindow/collection/NavCollector$2;
.super Ljava/lang/Object;
.source "NavCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$original:Ljava/lang/Runnable;

.field final synthetic val$raw:Ljava/lang/Object;

.field final synthetic val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;Ljava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 261
    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$raw:Ljava/lang/Object;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$original:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 20

    .line 266
    move-object/from16 v1, p0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 267
    :try_start_7
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$308()I

    .line 268
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$400()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$500()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$600()Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$708()J

    .line 269
    :cond_1f
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$300()I

    move-result v0

    const/4 v3, 0x1

    if-le v0, v3, :cond_29

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$808()J

    .line 270
    :cond_29
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$800()J

    move-result-wide v4

    .line 271
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    const/4 v6, 0x0

    if-eqz v0, :cond_52

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$400()Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$500()Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$600()Z

    move-result v0

    if-nez v0, :cond_52

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$900()J

    move-result-wide v7

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-wide v9, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    cmp-long v0, v7, v9

    if-nez v0, :cond_52

    move v7, v3

    goto :goto_53

    :cond_52
    move v7, v6

    .line 272
    :goto_53
    if-eqz v7, :cond_62

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$300()I

    move-result v8

    if-le v8, v3, :cond_5f

    move v8, v3

    goto :goto_60

    :cond_5f
    move v8, v6

    :goto_60
    iput-boolean v8, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    .line 273
    :cond_62
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1000(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)J

    move-result-wide v8

    .line 274
    if-eqz v7, :cond_6e

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iput-wide v8, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->diagnosticWorkerToken:J

    .line 275
    :cond_6e
    monitor-exit v2
    :try_end_6f
    .catchall {:try_start_7 .. :try_end_6f} :catchall_202

    .line 277
    const-wide/16 v15, 0x1

    const-wide/16 v17, 0x0

    if-eqz v7, :cond_c8

    .line 278
    :try_start_75
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    iput-wide v10, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerMs:J

    .line 279
    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const/4 v10, 0x2

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(JIJJ)V
    :try_end_85
    .catchall {:try_start_75 .. :try_end_85} :catchall_199

    .line 280
    :try_start_85
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$raw:Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V
    :try_end_8c
    .catchall {:try_start_85 .. :try_end_8c} :catchall_ae

    .line 281
    :try_start_8c
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v0, :cond_94

    move-wide v11, v15

    goto :goto_96

    :cond_94
    move-wide/from16 v11, v17

    :goto_96
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    if-eqz v0, :cond_9e

    move-wide v13, v15

    goto :goto_a0

    :cond_9e
    move-wide/from16 v13, v17

    :goto_a0
    const/4 v10, 0x3

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(JIJJ)V

    .line 282
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1300()Ljava/lang/ThreadLocal;

    move-result-object v0

    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-virtual {v0, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_c8

    .line 281
    :catchall_ae
    move-exception v0

    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v2, :cond_b7

    move-wide v11, v15

    goto :goto_b9

    :cond_b7
    move-wide/from16 v11, v17

    :goto_b9
    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    if-eqz v2, :cond_c1

    move-wide v13, v15

    goto :goto_c3

    :cond_c1
    move-wide/from16 v13, v17

    :goto_c3
    const/4 v10, 0x3

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(JIJJ)V

    throw v0

    .line 284
    :cond_c8
    :goto_c8
    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const/4 v10, 0x4

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(JIJJ)V
    :try_end_d0
    .catchall {:try_start_8c .. :try_end_d0} :catchall_199

    .line 285
    nop

    .line 286
    :try_start_d1
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$original:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_d6
    .catchall {:try_start_d1 .. :try_end_d6} :catchall_18f

    .line 287
    const-wide/16 v11, 0x1

    const-wide/16 v13, 0x0

    const/4 v10, 0x5

    :try_start_db
    invoke-static/range {v8 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(JIJJ)V

    .line 288
    if-eqz v7, :cond_126

    .line 289
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iput-boolean v3, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerReturned:Z

    .line 290
    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const/4 v10, 0x6

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(JIJJ)V
    :try_end_ec
    .catchall {:try_start_db .. :try_end_ec} :catchall_199

    .line 291
    :try_start_ec
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$raw:Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V
    :try_end_f3
    .catchall {:try_start_ec .. :try_end_f3} :catchall_10c

    .line 292
    :try_start_f3
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v0, :cond_fb

    move-wide v11, v15

    goto :goto_fd

    :cond_fb
    move-wide/from16 v11, v17

    :goto_fd
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    if-eqz v0, :cond_105

    move-wide v13, v15

    goto :goto_107

    :cond_105
    move-wide/from16 v13, v17

    :goto_107
    const/4 v10, 0x7

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(JIJJ)V

    goto :goto_126

    :catchall_10c
    move-exception v0

    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v2, :cond_115

    move-wide v11, v15

    goto :goto_117

    :cond_115
    move-wide/from16 v11, v17

    :goto_117
    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    if-eqz v2, :cond_11f

    move-wide v13, v15

    goto :goto_121

    :cond_11f
    move-wide/from16 v13, v17

    :goto_121
    const/4 v10, 0x7

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(JIJJ)V

    throw v0
    :try_end_126
    .catchall {:try_start_f3 .. :try_end_126} :catchall_199

    .line 296
    :cond_126
    :goto_126
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1300()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 297
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 298
    if-eqz v7, :cond_14d

    :try_start_134
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v10, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$300()I

    move-result v11

    if-gt v11, v3, :cond_149

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$800()J

    move-result-wide v11

    cmp-long v4, v11, v4

    if-eqz v4, :cond_147

    goto :goto_149

    :cond_147
    move v4, v6

    goto :goto_14a

    :cond_149
    :goto_149
    move v4, v3

    :goto_14a
    or-int/2addr v4, v10

    iput-boolean v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    .line 299
    :cond_14d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$310()I

    .line 300
    if-eqz v7, :cond_159

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    if-eqz v0, :cond_159

    goto :goto_15a

    :cond_159
    move v3, v6

    :goto_15a
    invoke-static {v8, v9, v3}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1400(JZ)V

    .line 301
    monitor-exit v2
    :try_end_15e
    .catchall {:try_start_134 .. :try_end_15e} :catchall_18c

    .line 303
    if-eqz v7, :cond_179

    :try_start_160
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1500(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    :try_end_165
    .catchall {:try_start_160 .. :try_end_165} :catchall_166

    goto :goto_179

    .line 306
    :catchall_166
    move-exception v0

    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v2, :cond_178

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_170
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1610()I

    monitor-exit v2

    goto :goto_178

    :catchall_175
    move-exception v0

    monitor-exit v2
    :try_end_177
    .catchall {:try_start_170 .. :try_end_177} :catchall_175

    throw v0

    .line 307
    :cond_178
    :goto_178
    throw v0

    .line 306
    :cond_179
    :goto_179
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v0, :cond_18a

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_182
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1610()I

    monitor-exit v2

    goto :goto_18a

    :catchall_187
    move-exception v0

    monitor-exit v2
    :try_end_189
    .catchall {:try_start_182 .. :try_end_189} :catchall_187

    throw v0

    .line 308
    :cond_18a
    :goto_18a
    nop

    .line 309
    return-void

    .line 301
    :catchall_18c
    move-exception v0

    :try_start_18d
    monitor-exit v2
    :try_end_18e
    .catchall {:try_start_18d .. :try_end_18e} :catchall_18c

    throw v0

    .line 287
    :catchall_18f
    move-exception v0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const/4 v10, 0x5

    :try_start_195
    invoke-static/range {v8 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(JIJJ)V

    throw v0
    :try_end_199
    .catchall {:try_start_195 .. :try_end_199} :catchall_199

    .line 296
    :catchall_199
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1300()Ljava/lang/ThreadLocal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->remove()V

    .line 297
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v10

    monitor-enter v10

    .line 298
    if-eqz v7, :cond_1c1

    :try_start_1a8
    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v11, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$300()I

    move-result v12

    if-gt v12, v3, :cond_1bd

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$800()J

    move-result-wide v12

    cmp-long v4, v12, v4

    if-eqz v4, :cond_1bb

    goto :goto_1bd

    :cond_1bb
    move v4, v6

    goto :goto_1be

    :cond_1bd
    :goto_1bd
    move v4, v3

    :goto_1be
    or-int/2addr v4, v11

    iput-boolean v4, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    .line 299
    :cond_1c1
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$310()I

    .line 300
    if-eqz v7, :cond_1cd

    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    if-eqz v2, :cond_1cd

    goto :goto_1ce

    :cond_1cd
    move v3, v6

    :goto_1ce
    invoke-static {v8, v9, v3}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1400(JZ)V

    .line 301
    monitor-exit v10
    :try_end_1d2
    .catchall {:try_start_1a8 .. :try_end_1d2} :catchall_1ff

    .line 303
    if-eqz v7, :cond_1ed

    :try_start_1d4
    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1500(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    :try_end_1d9
    .catchall {:try_start_1d4 .. :try_end_1d9} :catchall_1da

    goto :goto_1ed

    .line 306
    :catchall_1da
    move-exception v0

    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v2, :cond_1ec

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_1e4
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1610()I

    monitor-exit v2

    goto :goto_1ec

    :catchall_1e9
    move-exception v0

    monitor-exit v2
    :try_end_1eb
    .catchall {:try_start_1e4 .. :try_end_1eb} :catchall_1e9

    throw v0

    .line 307
    :cond_1ec
    :goto_1ec
    throw v0

    .line 306
    :cond_1ed
    :goto_1ed
    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v2, :cond_1fe

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_1f6
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1610()I

    monitor-exit v2

    goto :goto_1fe

    :catchall_1fb
    move-exception v0

    monitor-exit v2
    :try_end_1fd
    .catchall {:try_start_1f6 .. :try_end_1fd} :catchall_1fb

    throw v0

    .line 308
    :cond_1fe
    :goto_1fe
    throw v0

    .line 301
    :catchall_1ff
    move-exception v0

    :try_start_200
    monitor-exit v10
    :try_end_201
    .catchall {:try_start_200 .. :try_end_201} :catchall_1ff

    throw v0

    .line 275
    :catchall_202
    move-exception v0

    :try_start_203
    monitor-exit v2
    :try_end_204
    .catchall {:try_start_203 .. :try_end_204} :catchall_202

    throw v0
.end method
