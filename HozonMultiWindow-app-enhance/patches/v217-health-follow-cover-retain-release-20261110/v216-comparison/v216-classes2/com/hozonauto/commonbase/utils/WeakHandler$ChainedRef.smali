.class Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;
.super Ljava/lang/Object;
.source "WeakHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/utils/WeakHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ChainedRef"
.end annotation


# instance fields
.field lock:Ljava/util/concurrent/locks/Lock;

.field next:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

.field prev:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

.field final wrapper:Lcom/hozonauto/commonbase/utils/WeakHandler$WeakRunnable;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/locks/Lock;Ljava/lang/Runnable;)V
    .registers 4

    .line 469
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 471
    iput-object p1, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->lock:Ljava/util/concurrent/locks/Lock;

    .line 472
    new-instance p1, Lcom/hozonauto/commonbase/utils/WeakHandler$WeakRunnable;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-direct {p1, v0, p2}, Lcom/hozonauto/commonbase/utils/WeakHandler$WeakRunnable;-><init>(Ljava/lang/ref/WeakReference;Ljava/lang/ref/WeakReference;)V

    iput-object p1, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->wrapper:Lcom/hozonauto/commonbase/utils/WeakHandler$WeakRunnable;

    return-void
.end method


# virtual methods
.method public remove()Lcom/hozonauto/commonbase/utils/WeakHandler$WeakRunnable;
    .registers 3

    .line 476
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 478
    :try_start_5
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->prev:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    if-eqz v0, :cond_f

    .line 479
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->prev:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    iget-object v1, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->next:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    iput-object v1, v0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->next:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    .line 481
    :cond_f
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->next:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    if-eqz v0, :cond_19

    .line 482
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->next:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    iget-object v1, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->prev:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    iput-object v1, v0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->prev:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    :cond_19
    const/4 v0, 0x0

    .line 484
    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->prev:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    .line 485
    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->next:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;
    :try_end_1e
    .catchall {:try_start_5 .. :try_end_1e} :catchall_26

    .line 487
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 489
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->wrapper:Lcom/hozonauto/commonbase/utils/WeakHandler$WeakRunnable;

    return-object v0

    :catchall_26
    move-exception v0

    .line 487
    iget-object v1, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 488
    throw v0
.end method
