.class final Lics/com/runtime/utils/concurrent/Promise$StacklessCancellationException;
.super Ljava/util/concurrent/CancellationException;
.source "Promise.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lics/com/runtime/utils/concurrent/Promise;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StacklessCancellationException"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 603
    invoke-direct {p0}, Ljava/util/concurrent/CancellationException;-><init>()V

    return-void
.end method

.method static newInstance(Ljava/lang/Class;Ljava/lang/String;)Lics/com/runtime/utils/concurrent/Promise$StacklessCancellationException;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Lics/com/runtime/utils/concurrent/Promise$StacklessCancellationException;"
        }
    .end annotation

    .line 613
    new-instance v0, Lics/com/runtime/utils/concurrent/Promise$StacklessCancellationException;

    invoke-direct {v0}, Lics/com/runtime/utils/concurrent/Promise$StacklessCancellationException;-><init>()V

    invoke-static {v0, p0, p1}, Lics/com/runtime/utils/concurrent/ThrowableUtil;->unknownStackTrace(Ljava/lang/Throwable;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Throwable;

    check-cast v0, Lics/com/runtime/utils/concurrent/Promise$StacklessCancellationException;

    return-object v0
.end method


# virtual methods
.method public fillInStackTrace()Ljava/lang/Throwable;
    .registers 1

    return-object p0
.end method
