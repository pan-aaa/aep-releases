.class public Lcom/hozonauto/sr/util/LooperUnityThread;
.super Ljava/lang/Object;
.source "LooperUnityThread.java"


# instance fields
.field private carPropertyValues:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroid/car/hardware/CarPropertyValue;",
            ">;"
        }
    .end annotation
.end field

.field private mCondition:Ljava/util/concurrent/locks/Condition;

.field private volatile mIsLooperQuit:Z

.field private mLock:Ljava/util/concurrent/locks/Lock;

.field protected mLooperRunnable:Ljava/lang/Runnable;

.field private mThread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mIsLooperQuit:Z

    .line 18
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mLock:Ljava/util/concurrent/locks/Lock;

    .line 19
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mCondition:Ljava/util/concurrent/locks/Condition;

    .line 21
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->carPropertyValues:Ljava/util/Queue;

    .line 41
    new-instance v0, Lcom/hozonauto/sr/util/LooperUnityThread$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/sr/util/LooperUnityThread$1;-><init>(Lcom/hozonauto/sr/util/LooperUnityThread;)V

    iput-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mLooperRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/sr/util/LooperUnityThread;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mIsLooperQuit:Z

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/concurrent/locks/Lock;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mLock:Ljava/util/concurrent/locks/Lock;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/Queue;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->carPropertyValues:Ljava/util/Queue;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/concurrent/locks/Condition;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mCondition:Ljava/util/concurrent/locks/Condition;

    return-object p0
.end method


# virtual methods
.method public sendMessage(Landroid/car/hardware/CarPropertyValue;)V
    .locals 2

    .line 66
    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mThread:Ljava/lang/Thread;
    # turn_diag_begin
    const/16 v1, 0x19
    invoke-static {p1, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->present(Landroid/car/hardware/CarPropertyValue;ILjava/lang/Object;)V
    # turn_diag_end

    if-nez v0, :cond_0

    return-void

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 70
    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->carPropertyValues:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z
    # turn_diag_begin
    move-result v0
    const/16 v1, 0x1a
    invoke-static {p1, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V
    # turn_diag_end

    .line 71
    iget-object p1, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mCondition:Ljava/util/concurrent/locks/Condition;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Condition;->signal()V

    .line 72
    iget-object p1, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void
.end method

.method public start()V
    .locals 2

    const-string v0, "LooperUnityThread"

    const-string v1, "start()"

    .line 24
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mIsLooperQuit:Z

    .line 29
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mLooperRunnable:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mThread:Ljava/lang/Thread;

    .line 30
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
