.class Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$3;
.super Ljava/lang/Object;
.source "OemPackageDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 145
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access$200()[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    move-result-object v1

    invoke-virtual {v1}, [Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access$200()[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access$200()[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    move-result-object v2

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access$302(Z)Z

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_37

    .line 146
    array-length v0, v1

    :goto_21
    if-ge v4, v0, :cond_36

    aget-object v2, v1, v4

    if-eqz v2, :cond_33

    :try_start_27
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;)V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    goto :goto_33

    :catchall_2b
    move-exception v2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access$100()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    :cond_33
    :goto_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    .line 147
    :cond_36
    return-void

    .line 145
    :catchall_37
    move-exception v1

    :try_start_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_37

    throw v1
.end method
