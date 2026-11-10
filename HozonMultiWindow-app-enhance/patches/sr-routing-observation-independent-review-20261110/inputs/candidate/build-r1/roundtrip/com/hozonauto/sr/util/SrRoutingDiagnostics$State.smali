.class final Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;
.super Ljava/lang/Object;
.source "SrRoutingDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrRoutingDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field captureCount:I

.field final captureDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field final captureFailed:Ljava/util/concurrent/atomic/AtomicLong;

.field final captures:[[I

.field final eventDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field final local:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;",
            ">;"
        }
    .end annotation
.end field

.field final owners:[Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final requestDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field final requests:Ljava/util/concurrent/atomic/AtomicInteger;

.field final scopeDropped:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method private constructor <init>()V
    .registers 5

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    .line 277
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->requests:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 278
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->requestDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->eventDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->scopeDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureFailed:Ljava/util/concurrent/atomic/AtomicLong;

    .line 280
    const/16 v0, 0x10

    new-array v1, v0, [Ljava/lang/ref/WeakReference;

    iput-object v1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->owners:[Ljava/lang/ref/WeakReference;

    .line 281
    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput v1, v2, v3

    const/4 v1, 0x0

    aput v0, v2, v1

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$1;)V
    .registers 2

    .line 275
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;-><init>()V

    return-void
.end method
