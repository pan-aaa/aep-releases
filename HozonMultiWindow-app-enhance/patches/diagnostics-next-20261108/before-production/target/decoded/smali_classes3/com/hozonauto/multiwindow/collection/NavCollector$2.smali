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

    .line 237
    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$raw:Ljava/lang/Object;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$original:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 241
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 242
    :try_start_5
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$308()I

    .line 243
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$400()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$500()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$600()Z

    move-result v1

    if-nez v1, :cond_1d

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$708()J

    .line 244
    :cond_1d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$300()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_27

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$808()J

    .line 245
    :cond_27
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$800()J

    move-result-wide v3

    .line 246
    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    const/4 v5, 0x0

    if-eqz v1, :cond_50

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$400()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$500()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$600()Z

    move-result v1

    if-nez v1, :cond_50

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$900()J

    move-result-wide v6

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-wide v8, v1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    cmp-long v1, v6, v8

    if-nez v1, :cond_50

    move v1, v2

    goto :goto_51

    :cond_50
    move v1, v5

    .line 247
    :goto_51
    if-eqz v1, :cond_60

    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$300()I

    move-result v7

    if-le v7, v2, :cond_5d

    move v7, v2

    goto :goto_5e

    :cond_5d
    move v7, v5

    :goto_5e
    iput-boolean v7, v6, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    .line 248
    :cond_60
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_5 .. :try_end_61} :catchall_141

    .line 250
    if-eqz v1, :cond_7b

    .line 251
    :try_start_63
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iput-wide v6, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerMs:J

    .line 252
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$raw:Ljava/lang/Object;

    invoke-static {v0, v6}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1000(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V

    .line 253
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100()Ljava/lang/ThreadLocal;

    move-result-object v0

    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-virtual {v0, v6}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 255
    :cond_7b
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$original:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 256
    if-eqz v1, :cond_8d

    .line 257
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerReturned:Z

    .line 258
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$raw:Ljava/lang/Object;

    invoke-static {v0, v6}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1000(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V
    :try_end_8d
    .catchall {:try_start_63 .. :try_end_8d} :catchall_e7

    .line 262
    :cond_8d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 263
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 264
    if-eqz v1, :cond_b2

    :try_start_9b
    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v7, v6, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$300()I

    move-result v8

    if-gt v8, v2, :cond_af

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$800()J

    move-result-wide v8

    cmp-long v3, v8, v3

    if-eqz v3, :cond_ae

    goto :goto_af

    :cond_ae
    move v2, v5

    :cond_af
    :goto_af
    or-int/2addr v2, v7

    iput-boolean v2, v6, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    .line 265
    :cond_b2
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$310()I

    .line 266
    monitor-exit v0
    :try_end_b6
    .catchall {:try_start_9b .. :try_end_b6} :catchall_e4

    .line 268
    if-eqz v1, :cond_d1

    :try_start_b8
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    :try_end_bd
    .catchall {:try_start_b8 .. :try_end_bd} :catchall_be

    goto :goto_d1

    .line 271
    :catchall_be
    move-exception v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v1, :cond_d0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_c8
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1310()I

    monitor-exit v1

    goto :goto_d0

    :catchall_cd
    move-exception v0

    monitor-exit v1
    :try_end_cf
    .catchall {:try_start_c8 .. :try_end_cf} :catchall_cd

    throw v0

    .line 272
    :cond_d0
    :goto_d0
    throw v0

    .line 271
    :cond_d1
    :goto_d1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v0, :cond_e2

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_da
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1310()I

    monitor-exit v0

    goto :goto_e2

    :catchall_df
    move-exception v1

    monitor-exit v0
    :try_end_e1
    .catchall {:try_start_da .. :try_end_e1} :catchall_df

    throw v1

    .line 273
    :cond_e2
    :goto_e2
    nop

    .line 274
    return-void

    .line 266
    :catchall_e4
    move-exception v1

    :try_start_e5
    monitor-exit v0
    :try_end_e6
    .catchall {:try_start_e5 .. :try_end_e6} :catchall_e4

    throw v1

    .line 262
    :catchall_e7
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1100()Ljava/lang/ThreadLocal;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->remove()V

    .line 263
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6

    .line 264
    if-eqz v1, :cond_10d

    :try_start_f6
    iget-object v7, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    iget-boolean v8, v7, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$300()I

    move-result v9

    if-gt v9, v2, :cond_10a

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$800()J

    move-result-wide v9

    cmp-long v3, v9, v3

    if-eqz v3, :cond_109

    goto :goto_10a

    :cond_109
    move v2, v5

    :cond_10a
    :goto_10a
    or-int/2addr v2, v8

    iput-boolean v2, v7, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->workerOverlap:Z

    .line 265
    :cond_10d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$310()I

    .line 266
    monitor-exit v6
    :try_end_111
    .catchall {:try_start_f6 .. :try_end_111} :catchall_13e

    .line 268
    if-eqz v1, :cond_12c

    :try_start_113
    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1200(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    :try_end_118
    .catchall {:try_start_113 .. :try_end_118} :catchall_119

    goto :goto_12c

    .line 271
    :catchall_119
    move-exception v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v1, :cond_12b

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_123
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1310()I

    monitor-exit v1

    goto :goto_12b

    :catchall_128
    move-exception v0

    monitor-exit v1
    :try_end_12a
    .catchall {:try_start_123 .. :try_end_12a} :catchall_128

    throw v0

    .line 272
    :cond_12b
    :goto_12b
    throw v0

    .line 271
    :cond_12c
    :goto_12c
    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;->val$snapshot:Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    if-eqz v1, :cond_13d

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$200()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_135
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->access$1310()I

    monitor-exit v1

    goto :goto_13d

    :catchall_13a
    move-exception v0

    monitor-exit v1
    :try_end_13c
    .catchall {:try_start_135 .. :try_end_13c} :catchall_13a

    throw v0

    .line 273
    :cond_13d
    :goto_13d
    throw v0

    .line 266
    :catchall_13e
    move-exception v0

    :try_start_13f
    monitor-exit v6
    :try_end_140
    .catchall {:try_start_13f .. :try_end_140} :catchall_13e

    throw v0

    .line 248
    :catchall_141
    move-exception v1

    :try_start_142
    monitor-exit v0
    :try_end_143
    .catchall {:try_start_142 .. :try_end_143} :catchall_141

    throw v1
.end method
