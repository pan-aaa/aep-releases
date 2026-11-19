.class Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$2;
.super Ljava/lang/Object;
.source "OemPackageDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->warm(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 53
    :try_start_0
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;-><init>()V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access$002(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;)Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    goto :goto_11

    :catchall_9
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access$100()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 54
    :goto_11
    return-void
.end method
