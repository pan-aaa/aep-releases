.class public Lcom/hozonauto/commonbase/utils/WeakHandler;
.super Ljava/lang/Object;
.source "WeakHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;,
        Lcom/hozonauto/commonbase/utils/WeakHandler$WeakRunnable;,
        Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;
    }
.end annotation


# instance fields
.field private final mCallback:Landroid/os/Handler$Callback;

.field private final mExec:Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

.field private mLock:Ljava/util/concurrent/locks/Lock;

.field final mRunnables:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mLock:Ljava/util/concurrent/locks/Lock;

    .line 21
    new-instance v1, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;-><init>(Ljava/util/concurrent/locks/Lock;Ljava/lang/Runnable;)V

    iput-object v1, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mRunnables:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    .line 32
    iput-object v2, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mCallback:Landroid/os/Handler$Callback;

    .line 33
    new-instance v0, Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;-><init>(Lcom/hozonauto/commonbase/utils/WeakHandler;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mExec:Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .registers 5

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mLock:Ljava/util/concurrent/locks/Lock;

    .line 21
    new-instance v1, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;-><init>(Ljava/util/concurrent/locks/Lock;Ljava/lang/Runnable;)V

    iput-object v1, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mRunnables:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    .line 57
    iput-object v2, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mCallback:Landroid/os/Handler$Callback;

    .line 58
    new-instance v0, Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;-><init>(Lcom/hozonauto/commonbase/utils/WeakHandler;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mExec:Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/commonbase/utils/WeakHandler;)Landroid/os/Handler$Callback;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mCallback:Landroid/os/Handler$Callback;

    return-object p0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 2

    return-void
.end method

.method public final removeCallbacksAndMessages(Ljava/lang/Object;)V
    .registers 3

    .line 314
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mRunnables:Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/utils/WeakHandler$ChainedRef;->remove()Lcom/hozonauto/commonbase/utils/WeakHandler$WeakRunnable;

    .line 315
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mExec:Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public final removeMessages(I)V
    .registers 3

    .line 296
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mExec:Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public final sendEmptyMessage(I)Z
    .registers 3

    .line 209
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mExec:Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    move-result p1

    return p1
.end method

.method public final sendEmptyMessageDelayed(IJ)Z
    .registers 5

    .line 222
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mExec:Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    move-result p1

    return p1
.end method

.method public final sendMessage(Landroid/os/Message;)Z
    .registers 3

    .line 198
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler;->mExec:Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    move-result p1

    return p1
.end method
