.class final Lics/com/runtime/utils/concurrent/Promise$LeanCancellationException;
.super Ljava/util/concurrent/CancellationException;
.source "Promise.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lics/com/runtime/utils/concurrent/Promise;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LeanCancellationException"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 92
    invoke-direct {p0}, Ljava/util/concurrent/CancellationException;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lics/com/runtime/utils/concurrent/Promise$1;)V
    .registers 2

    .line 92
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise$LeanCancellationException;-><init>()V

    return-void
.end method


# virtual methods
.method public fillInStackTrace()Ljava/lang/Throwable;
    .registers 2

    .line 98
    invoke-static {}, Lics/com/runtime/utils/concurrent/Promise;->access$000()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CancellationException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 104
    const-class v0, Ljava/util/concurrent/CancellationException;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
