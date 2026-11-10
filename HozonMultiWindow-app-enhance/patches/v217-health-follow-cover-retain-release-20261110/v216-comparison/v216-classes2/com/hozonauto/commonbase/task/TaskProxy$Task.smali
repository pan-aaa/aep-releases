.class Lcom/hozonauto/commonbase/task/TaskProxy$Task;
.super Ljava/util/concurrent/atomic/AtomicReference;
.source "TaskProxy.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lio/reactivex/disposables/Disposable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/task/TaskProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Task"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/atomic/AtomicReference<",
        "Lio/reactivex/disposables/Disposable;",
        ">;",
        "Ljava/lang/Runnable;",
        "Lio/reactivex/disposables/Disposable;"
    }
.end annotation


# instance fields
.field future:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field task:Ljava/lang/Runnable;

.field type:I


# direct methods
.method public constructor <init>(ILjava/lang/Runnable;)V
    .registers 3

    .line 151
    invoke-direct {p0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 152
    iput p1, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->type:I

    .line 153
    iput-object p2, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->task:Ljava/lang/Runnable;

    .line 154
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskProxy;->access$300()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    invoke-virtual {p1, p2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private done()V
    .registers 3

    .line 192
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskProxy;->access$300()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->task:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    invoke-static {p0}, Lio/reactivex/internal/disposables/DisposableHelper;->dispose(Ljava/util/concurrent/atomic/AtomicReference;)Z

    return-void
.end method


# virtual methods
.method public dispose()V
    .registers 4

    .line 179
    iget-object v0, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->future:Ljava/util/concurrent/Future;

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    .line 180
    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto :goto_30

    .line 181
    :cond_9
    iget v0, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->type:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_18

    .line 182
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->access$100()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->task:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_30

    :cond_18
    const/4 v2, 0x3

    if-ne v0, v2, :cond_25

    .line 184
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->access$200()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->task:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_30

    :cond_25
    if-ne v0, v1, :cond_30

    .line 186
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->access$000()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->task:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 188
    :cond_30
    :goto_30
    invoke-direct {p0}, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->done()V

    return-void
.end method

.method public isDisposed()Z
    .registers 2

    .line 198
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/reactivex/disposables/Disposable;

    invoke-static {v0}, Lio/reactivex/internal/disposables/DisposableHelper;->isDisposed(Lio/reactivex/disposables/Disposable;)Z

    move-result v0

    return v0
.end method

.method public run()V
    .registers 2

    .line 163
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->task:Ljava/lang/Runnable;

    if-eqz v0, :cond_16

    .line 165
    :try_start_a
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_11

    .line 167
    invoke-direct {p0}, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->done()V

    goto :goto_16

    :catchall_11
    move-exception v0

    invoke-direct {p0}, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->done()V

    .line 168
    throw v0

    :cond_16
    :goto_16
    return-void
.end method

.method public setFuture(Ljava/util/concurrent/Future;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "*>;)V"
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->future:Ljava/util/concurrent/Future;

    return-void
.end method
