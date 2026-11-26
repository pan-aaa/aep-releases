.class Lcom/hozonauto/multiwindow/collection/NavCollector$3;
.super Ljava/lang/Object;
.source "NavCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;J)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$original:Ljava/lang/Runnable;

.field final synthetic val$perfCallbackNs:J

.field final synthetic val$perfPreparedNs:J

.field final synthetic val$raw:Ljava/lang/Object;

.field final synthetic val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;


# direct methods
.method constructor <init>(JJLcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;Ljava/lang/Runnable;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 318
    iput-wide p1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$perfCallbackNs:J

    iput-wide p3, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$perfPreparedNs:J

    iput-object p5, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iput-object p6, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$raw:Ljava/lang/Object;

    iput-object p7, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$original:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 22

    .line 320
    move-object/from16 v1, p0

    iget-wide v2, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$perfCallbackNs:J

    iget-wide v4, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$perfPreparedNs:J

    invoke-static {v2, v3, v4, v5}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfWorker(JJ)J

    move-result-wide v2

    .line 321
    nop

    .line 326
    const/4 v4, 0x0

    :try_start_c
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$000()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_21e

    .line 327
    :try_start_11
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$408()I

    .line 328
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$500()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$600()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$700()Z

    move-result v0

    if-nez v0, :cond_29

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$808()J

    .line 329
    :cond_29
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$400()I

    move-result v0

    const/4 v6, 0x1

    if-le v0, v6, :cond_33

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$908()J

    .line 330
    :cond_33
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$900()J

    move-result-wide v7

    .line 331
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v0, :cond_5b

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$500()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$600()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$700()Z

    move-result v0

    if-nez v0, :cond_5b

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1000()J

    move-result-wide v9

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-wide v11, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    cmp-long v0, v9, v11

    if-nez v0, :cond_5b

    move v9, v6

    goto :goto_5c

    :cond_5b
    move v9, v4

    .line 332
    :goto_5c
    if-eqz v9, :cond_6b

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$400()I

    move-result v10

    if-le v10, v6, :cond_68

    move v10, v6

    goto :goto_69

    :cond_68
    move v10, v4

    :goto_69
    iput-boolean v10, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    .line 333
    :cond_6b
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)J

    move-result-wide v10

    .line 334
    if-eqz v9, :cond_77

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iput-wide v10, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->diagnosticWorkerToken:J

    .line 335
    :cond_77
    monitor-exit v5
    :try_end_78
    .catchall {:try_start_11 .. :try_end_78} :catchall_21b

    .line 337
    const-wide/16 v17, 0x1

    const-wide/16 v19, 0x0

    if-eqz v9, :cond_d5

    .line 338
    :try_start_7e
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    iput-wide v12, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerMs:J

    .line 339
    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/4 v12, 0x2

    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(JIJJ)V
    :try_end_8e
    .catchall {:try_start_7e .. :try_end_8e} :catchall_1b3

    .line 340
    :try_start_8e
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$raw:Ljava/lang/Object;

    invoke-static {v0, v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1300(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V
    :try_end_95
    .catchall {:try_start_8e .. :try_end_95} :catchall_b9

    .line 341
    :try_start_95
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v0, :cond_9e

    move-wide/from16 v13, v17

    goto :goto_a0

    :cond_9e
    move-wide/from16 v13, v19

    :goto_a0
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    if-eqz v0, :cond_a9

    move-wide/from16 v15, v17

    goto :goto_ab

    :cond_a9
    move-wide/from16 v15, v19

    :goto_ab
    const/4 v12, 0x3

    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(JIJJ)V

    .line 342
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1400()Ljava/lang/ThreadLocal;

    move-result-object v0

    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-virtual {v0, v5}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_d5

    .line 341
    :catchall_b9
    move-exception v0

    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v5, v5, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v5, :cond_c3

    move-wide/from16 v13, v17

    goto :goto_c5

    :cond_c3
    move-wide/from16 v13, v19

    :goto_c5
    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v5, v5, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    if-eqz v5, :cond_ce

    move-wide/from16 v15, v17

    goto :goto_d0

    :cond_ce
    move-wide/from16 v15, v19

    :goto_d0
    const/4 v12, 0x3

    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(JIJJ)V

    throw v0

    .line 344
    :cond_d5
    :goto_d5
    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/4 v12, 0x4

    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(JIJJ)V
    :try_end_dd
    .catchall {:try_start_95 .. :try_end_dd} :catchall_1b3

    .line 345
    nop

    .line 346
    :try_start_de
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$original:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_e3
    .catchall {:try_start_de .. :try_end_e3} :catchall_1a9

    .line 348
    const-wide/16 v13, 0x1

    const-wide/16 v15, 0x0

    const/4 v12, 0x5

    :try_start_e8
    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(JIJJ)V

    .line 349
    nop

    .line 350
    if-eqz v9, :cond_138

    .line 351
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iput-boolean v6, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerReturned:Z

    .line 352
    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/4 v12, 0x6

    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(JIJJ)V
    :try_end_fa
    .catchall {:try_start_e8 .. :try_end_fa} :catchall_1b3

    .line 353
    :try_start_fa
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$raw:Ljava/lang/Object;

    invoke-static {v0, v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1300(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V
    :try_end_101
    .catchall {:try_start_fa .. :try_end_101} :catchall_11c

    .line 354
    :try_start_101
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v0, :cond_10a

    move-wide/from16 v13, v17

    goto :goto_10c

    :cond_10a
    move-wide/from16 v13, v19

    :goto_10c
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    if-eqz v0, :cond_115

    move-wide/from16 v15, v17

    goto :goto_117

    :cond_115
    move-wide/from16 v15, v19

    :goto_117
    const/4 v12, 0x7

    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(JIJJ)V

    goto :goto_138

    :catchall_11c
    move-exception v0

    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v5, v5, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    if-eqz v5, :cond_126

    move-wide/from16 v13, v17

    goto :goto_128

    :cond_126
    move-wide/from16 v13, v19

    :goto_128
    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v5, v5, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerInputMatched:Z

    if-eqz v5, :cond_131

    move-wide/from16 v15, v17

    goto :goto_133

    :cond_131
    move-wide/from16 v15, v19

    :goto_133
    const/4 v12, 0x7

    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(JIJJ)V

    throw v0
    :try_end_138
    .catchall {:try_start_101 .. :try_end_138} :catchall_1b3

    .line 358
    :cond_138
    :goto_138
    :try_start_138
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1400()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 359
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$000()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_144
    .catchall {:try_start_138 .. :try_end_144} :catchall_21e

    .line 360
    if-eqz v9, :cond_15f

    :try_start_146
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v12, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$400()I

    move-result v13

    if-gt v13, v6, :cond_15b

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$900()J

    move-result-wide v13

    cmp-long v7, v13, v7

    if-eqz v7, :cond_159

    goto :goto_15b

    :cond_159
    move v7, v4

    goto :goto_15c

    :cond_15b
    :goto_15b
    move v7, v6

    :goto_15c
    or-int/2addr v7, v12

    iput-boolean v7, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    .line 361
    :cond_15f
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$410()I

    .line 362
    if-eqz v9, :cond_16c

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    if-eqz v0, :cond_16c

    move v0, v6

    goto :goto_16d

    :cond_16c
    move v0, v4

    :goto_16d
    invoke-static {v10, v11, v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1500(JZ)V

    .line 363
    monitor-exit v5
    :try_end_171
    .catchall {:try_start_146 .. :try_end_171} :catchall_1a6

    .line 365
    if-eqz v9, :cond_18d

    :try_start_173
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1600(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    :try_end_178
    .catchall {:try_start_173 .. :try_end_178} :catchall_179

    goto :goto_18d

    .line 368
    :catchall_179
    move-exception v0

    :try_start_17a
    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v5, :cond_18c

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$000()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_183
    .catchall {:try_start_17a .. :try_end_183} :catchall_21e

    :try_start_183
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1710()I

    monitor-exit v5

    goto :goto_18c

    :catchall_188
    move-exception v0

    monitor-exit v5
    :try_end_18a
    .catchall {:try_start_183 .. :try_end_18a} :catchall_188

    goto/16 :goto_216

    .line 369
    :cond_18c
    :goto_18c
    :try_start_18c
    throw v0

    .line 368
    :cond_18d
    :goto_18d
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v0, :cond_19f

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$000()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_196
    .catchall {:try_start_18c .. :try_end_196} :catchall_21e

    :try_start_196
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1710()I

    monitor-exit v5

    goto :goto_19f

    :catchall_19b
    move-exception v0

    monitor-exit v5
    :try_end_19d
    .catchall {:try_start_196 .. :try_end_19d} :catchall_19b

    goto/16 :goto_216

    .line 370
    :cond_19f
    :goto_19f
    nop

    .line 371
    nop

    .line 373
    invoke-static {v2, v3, v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfWorkerEnd(JZ)V

    .line 374
    nop

    .line 375
    return-void

    .line 363
    :catchall_1a6
    move-exception v0

    :try_start_1a7
    monitor-exit v5
    :try_end_1a8
    .catchall {:try_start_1a7 .. :try_end_1a8} :catchall_1a6

    :goto_1a8
    :try_start_1a8
    throw v0
    :try_end_1a9
    .catchall {:try_start_1a8 .. :try_end_1a9} :catchall_21e

    .line 348
    :catchall_1a9
    move-exception v0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/4 v12, 0x5

    :try_start_1af
    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(JIJJ)V

    .line 349
    throw v0
    :try_end_1b3
    .catchall {:try_start_1af .. :try_end_1b3} :catchall_1b3

    .line 358
    :catchall_1b3
    move-exception v0

    :try_start_1b4
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1400()Ljava/lang/ThreadLocal;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/ThreadLocal;->remove()V

    .line 359
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$000()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_1c0
    .catchall {:try_start_1b4 .. :try_end_1c0} :catchall_21e

    .line 360
    if-eqz v9, :cond_1db

    :try_start_1c2
    iget-object v12, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v13, v12, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$400()I

    move-result v14

    if-gt v14, v6, :cond_1d7

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$900()J

    move-result-wide v14

    cmp-long v7, v14, v7

    if-eqz v7, :cond_1d5

    goto :goto_1d7

    :cond_1d5
    move v7, v4

    goto :goto_1d8

    :cond_1d7
    :goto_1d7
    move v7, v6

    :goto_1d8
    or-int/2addr v7, v13

    iput-boolean v7, v12, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    .line 361
    :cond_1db
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$410()I

    .line 362
    if-eqz v9, :cond_1e7

    iget-object v7, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v7, v7, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    if-eqz v7, :cond_1e7

    goto :goto_1e8

    :cond_1e7
    move v6, v4

    :goto_1e8
    invoke-static {v10, v11, v6}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1500(JZ)V

    .line 363
    monitor-exit v5
    :try_end_1ec
    .catchall {:try_start_1c2 .. :try_end_1ec} :catchall_218

    .line 365
    if-eqz v9, :cond_206

    :try_start_1ee
    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1600(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    :try_end_1f3
    .catchall {:try_start_1ee .. :try_end_1f3} :catchall_1f4

    goto :goto_206

    .line 368
    :catchall_1f4
    move-exception v0

    :try_start_1f5
    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v5, :cond_18c

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$000()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_1fe
    .catchall {:try_start_1f5 .. :try_end_1fe} :catchall_21e

    :try_start_1fe
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1710()I

    monitor-exit v5

    goto :goto_18c

    :catchall_203
    move-exception v0

    monitor-exit v5
    :try_end_205
    .catchall {:try_start_1fe .. :try_end_205} :catchall_203

    goto :goto_216

    :cond_206
    :goto_206
    :try_start_206
    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavCollector$3;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v5, :cond_217

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$000()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_20f
    .catchall {:try_start_206 .. :try_end_20f} :catchall_21e

    :try_start_20f
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1710()I

    monitor-exit v5

    goto :goto_217

    :catchall_214
    move-exception v0

    monitor-exit v5
    :try_end_216
    .catchall {:try_start_20f .. :try_end_216} :catchall_214

    :goto_216
    :try_start_216
    throw v0

    .line 370
    :cond_217
    :goto_217
    throw v0
    :try_end_218
    .catchall {:try_start_216 .. :try_end_218} :catchall_21e

    .line 363
    :catchall_218
    move-exception v0

    :try_start_219
    monitor-exit v5
    :try_end_21a
    .catchall {:try_start_219 .. :try_end_21a} :catchall_218

    goto :goto_1a8

    .line 335
    :catchall_21b
    move-exception v0

    :try_start_21c
    monitor-exit v5
    :try_end_21d
    .catchall {:try_start_21c .. :try_end_21d} :catchall_21b

    :try_start_21d
    throw v0
    :try_end_21e
    .catchall {:try_start_21d .. :try_end_21e} :catchall_21e

    .line 373
    :catchall_21e
    move-exception v0

    invoke-static {v2, v3, v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfWorkerEnd(JZ)V

    .line 374
    throw v0
.end method
