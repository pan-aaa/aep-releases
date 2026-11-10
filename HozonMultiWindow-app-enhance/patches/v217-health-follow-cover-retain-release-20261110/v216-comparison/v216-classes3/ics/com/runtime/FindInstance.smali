.class public Lics/com/runtime/FindInstance;
.super Ljava/lang/Object;
.source "FindInstance.java"

# interfaces
.implements Lics/com/runtime/FindHandleCallback;


# static fields
.field private static final MSG_ID_STATE_CHANGE:I


# instance fields
.field private mCallback:Lics/com/runtime/FindHandleCallback;

.field private mHandler:Landroid/os/Handler;

.field private mInstanceID:[Ljava/lang/String;

.field private mLooper:Landroid/os/Looper;

.field private mMonitor:Lics/com/runtime/ComTransportMonitor;


# direct methods
.method public constructor <init>(Lics/com/runtime/ComTransportMonitor;)V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lics/com/runtime/FindInstance;->mMonitor:Lics/com/runtime/ComTransportMonitor;

    .line 10
    iput-object v0, p0, Lics/com/runtime/FindInstance;->mCallback:Lics/com/runtime/FindHandleCallback;

    .line 11
    iput-object v0, p0, Lics/com/runtime/FindInstance;->mLooper:Landroid/os/Looper;

    .line 12
    iput-object v0, p0, Lics/com/runtime/FindInstance;->mHandler:Landroid/os/Handler;

    .line 13
    iput-object v0, p0, Lics/com/runtime/FindInstance;->mInstanceID:[Ljava/lang/String;

    .line 16
    iput-object p1, p0, Lics/com/runtime/FindInstance;->mMonitor:Lics/com/runtime/ComTransportMonitor;

    return-void
.end method

.method static synthetic access$000(Lics/com/runtime/FindInstance;)Lics/com/runtime/FindHandleCallback;
    .registers 1

    .line 7
    iget-object p0, p0, Lics/com/runtime/FindInstance;->mCallback:Lics/com/runtime/FindHandleCallback;

    return-object p0
.end method


# virtual methods
.method public onChanged([Ljava/lang/String;)V
    .registers 4

    .line 34
    iget-object v0, p0, Lics/com/runtime/FindInstance;->mHandler:Landroid/os/Handler;

    new-instance v1, Lics/com/runtime/FindInstance$1;

    invoke-direct {v1, p0, p1}, Lics/com/runtime/FindInstance$1;-><init>(Lics/com/runtime/FindInstance;[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public start(Lics/com/runtime/FindHandleCallback;Landroid/os/Looper;)I
    .registers 3

    .line 20
    iput-object p1, p0, Lics/com/runtime/FindInstance;->mCallback:Lics/com/runtime/FindHandleCallback;

    .line 21
    iput-object p2, p0, Lics/com/runtime/FindInstance;->mLooper:Landroid/os/Looper;

    if-eqz p2, :cond_f

    .line 23
    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, Lics/com/runtime/FindInstance;->mLooper:Landroid/os/Looper;

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lics/com/runtime/FindInstance;->mHandler:Landroid/os/Handler;

    .line 26
    :cond_f
    iget-object p1, p0, Lics/com/runtime/FindInstance;->mMonitor:Lics/com/runtime/ComTransportMonitor;

    invoke-virtual {p1, p0}, Lics/com/runtime/ComTransportMonitor;->start(Lics/com/runtime/FindHandleCallback;)I

    move-result p1

    return p1
.end method

.method public stop()V
    .registers 2

    .line 30
    iget-object v0, p0, Lics/com/runtime/FindInstance;->mMonitor:Lics/com/runtime/ComTransportMonitor;

    invoke-virtual {v0}, Lics/com/runtime/ComTransportMonitor;->stop()V

    return-void
.end method
