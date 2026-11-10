.class final Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;
.super Ljava/lang/Object;
.source "TurnDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field final captureFailures:Ljava/util/concurrent/atomic/AtomicLong;

.field credit:J

.field final last:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;

.field final lock:Ljava/util/concurrent/locks/ReentrantLock;

.field final lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field final observed:Ljava/util/concurrent/atomic/AtomicLong;

.field final process:Ljava/lang/String;

.field final properties:[I

.field final queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field final rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field refilledAt:J

.field final sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

.field final stages:[Ljava/lang/String;

.field final suppressed:Ljava/util/concurrent/atomic/AtomicLong;

.field final writer:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method constructor <init>()V
    .registers 43

    .line 179
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 159
    const/16 v1, 0xb

    new-array v1, v1, [I

    fill-array-data v1, :array_fc

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->properties:[I

    .line 161
    const-string v40, "switch_map_presence"

    const-string v41, "switch_map_member"

    const-string v2, "subscription_list"

    const-string v3, "subscription_post"

    const-string v4, "registration_start"

    const-string v5, "manager_available"

    const-string v6, "register_call"

    const-string v7, "register_return"

    const-string v8, "registration_exception"

    const-string v9, "service_connected"

    const-string v10, "service_disconnected"

    const-string v11, "service_event"

    const-string v12, "helper_event"

    const-string v13, "map_presence"

    const-string v14, "map_size"

    const-string v15, "map_member"

    const-string v16, "sr_gate"

    const-string v17, "switch_decision"

    const-string v18, "switch_call"

    const-string v19, "switch_return"

    const-string v20, "card_dispatch"

    const-string v21, "card_dispatch_return"

    const-string v22, "card_fault"

    const-string v23, "card_ep40_41"

    const-string v24, "card_ep32"

    const-string v25, "card_view"

    const-string v26, "card_page_return"

    const-string v27, "queue_thread"

    const-string v28, "queue_add_return"

    const-string v29, "queue_poll"

    const-string v30, "unity_initialized"

    const-string v31, "bridge_schedule_call"

    const-string v32, "bridge_schedule_return"

    const-string v33, "bridge_call"

    const-string v34, "bridge_return"

    const-string v35, "registration_lambda_enter"

    const-string v36, "registration_lambda_return"

    const-string v37, "property_error"

    const-string v38, "card_hide_return"

    const-string v39, "card_execute"

    filled-new-array/range {v2 .. v41}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->stages:[Ljava/lang/String;

    .line 171
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->process:Ljava/lang/String;

    .line 172
    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 173
    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->observed:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->suppressed:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->captureFailures:Ljava/util/concurrent/atomic/AtomicLong;

    .line 175
    iget-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->properties:[I

    array-length v1, v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iget-object v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->stages:[Ljava/lang/String;

    array-length v3, v3

    mul-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x4

    new-array v1, v1, [Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->last:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;

    .line 176
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;-><init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$1;)V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    .line 178
    const-wide/32 v3, 0xfa00

    iput-wide v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->credit:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->refilledAt:J

    .line 180
    new-instance v5, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v10, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v11, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x40

    invoke-direct {v11, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State$1;

    invoke-direct {v12, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State$1;-><init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;)V

    new-instance v13, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v13}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    const/4 v6, 0x1

    const/4 v7, 0x1

    const-wide/16 v8, 0x1e

    invoke-direct/range {v5 .. v13}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    iput-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->writer:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 186
    iget-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->writer:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 187
    return-void

    :array_fc
    .array-data 4
        0x26400826
        0x21400825
        0x21400827
        0x214008c0
        0x214009f2
        0x214008e1
        0x21400c14
        0x26400c15
        0x21400c0b
        0x21400c0c
        0x21400c58
    .end array-data
.end method
