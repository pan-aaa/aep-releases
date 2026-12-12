.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;
.super Ljava/lang/Object;
.source "FaultCallEpoch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Registry;,
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;,
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;,
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized enter(Ljava/lang/Object;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;
    .locals 9

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;

    monitor-enter v0

    .line 22
    const/4 v1, 0x0

    if-nez p0, :cond_8

    monitor-exit v0

    return-object v1

    .line 23
    :cond_8
    :try_start_8
    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Registry;->ENTRIES:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    .line 24
    if-nez v2, :cond_1c

    new-instance v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    invoke-direct {v2, v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;-><init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$1;)V

    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Registry;->ENTRIES:Ljava/util/WeakHashMap;

    invoke-virtual {v3, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    :cond_1c
    iget-boolean p0, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->failed:Z
    :try_end_1e
    .catchall {:try_start_8 .. :try_end_1e} :catchall_60

    if-eqz p0, :cond_22

    monitor-exit v0

    return-object v1

    .line 26
    :cond_22
    :try_start_22
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    iget-object v3, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->active:Ljava/util/IdentityHashMap;

    invoke-virtual {v3, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;

    .line 27
    const/4 v4, 0x1

    if-nez v3, :cond_52

    .line 28
    iget-wide v5, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->generation:J

    const-wide v7, 0x7fffffffffffffffL

    cmp-long v3, v5, v7

    if-nez v3, :cond_40

    iput-boolean v4, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->failed:Z
    :try_end_3e
    .catchall {:try_start_22 .. :try_end_3e} :catchall_60

    monitor-exit v0

    return-object v1

    .line 29
    :cond_40
    :try_start_40
    new-instance v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;

    iget-wide v4, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->generation:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->generation:J

    invoke-direct {v3, v4, v5}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;-><init>(J)V

    iget-object v4, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->active:Ljava/util/IdentityHashMap;

    invoke-virtual {v4, p0, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_57

    .line 30
    :cond_52
    iget v5, v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;->depth:I

    add-int/2addr v5, v4

    iput v5, v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;->depth:I

    .line 31
    :goto_57
    new-instance v4, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    iget-wide v5, v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;->generation:J

    invoke-direct {v4, v2, p0, v5, v6}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;-><init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;Ljava/lang/Thread;J)V
    :try_end_5e
    .catchall {:try_start_40 .. :try_end_5e} :catchall_60

    monitor-exit v0

    return-object v4

    .line 32
    :catchall_60
    move-exception p0

    monitor-exit v0

    return-object v1
.end method

.method public static declared-synchronized isCurrent(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)Z
    .locals 8

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;

    monitor-enter v0

    .line 44
    const/4 v1, 0x0

    if-eqz p0, :cond_4e

    :try_start_6
    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->failed:Z

    if-nez v2, :cond_4e

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iget-wide v2, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->generation:J

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->generation:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_17

    goto :goto_4e

    .line 45
    :cond_17
    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->active:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v2
    :try_end_1f
    .catchall {:try_start_6 .. :try_end_1f} :catchall_4b

    const/4 v3, 0x1

    if-eqz v2, :cond_24

    monitor-exit v0

    return v3

    .line 46
    :cond_24
    :try_start_24
    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->active:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->size()I

    move-result v2
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_4b

    if-eq v2, v3, :cond_30

    monitor-exit v0

    return v1

    .line 47
    :cond_30
    :try_start_30
    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->active:Ljava/util/IdentityHashMap;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;

    .line 48
    if-eqz v2, :cond_49

    iget-wide v4, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;->generation:J

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->generation:J
    :try_end_44
    .catchall {:try_start_30 .. :try_end_44} :catchall_4b

    cmp-long p0, v4, v6

    if-nez p0, :cond_49

    move v1, v3

    :cond_49
    monitor-exit v0

    return v1

    .line 49
    :catchall_4b
    move-exception p0

    monitor-exit v0

    return v1

    .line 44
    :cond_4e
    :goto_4e
    monitor-exit v0

    return v1
.end method

.method public static declared-synchronized leave(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)V
    .locals 7

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;

    monitor-enter v0

    .line 36
    if-eqz p0, :cond_49

    const/4 v1, 0x1

    :try_start_6
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->left:Z

    if-eqz v2, :cond_b

    goto :goto_49

    .line 37
    :cond_b
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->left:Z

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->active:Ljava/util/IdentityHashMap;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->owner:Ljava/lang/Thread;

    invoke-virtual {v2, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;

    .line 38
    if-eqz v2, :cond_35

    iget-wide v3, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;->generation:J

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->generation:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_24

    goto :goto_35

    .line 39
    :cond_24
    iget v3, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;->depth:I

    sub-int/2addr v3, v1

    iput v3, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;->depth:I

    if-nez v3, :cond_46

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->active:Ljava/util/IdentityHashMap;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->owner:Ljava/lang/Thread;

    invoke-virtual {v2, v3}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_46

    .line 38
    :cond_35
    :goto_35
    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iput-boolean v1, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->failed:Z
    :try_end_39
    .catchall {:try_start_6 .. :try_end_39} :catchall_3b

    monitor-exit v0

    return-void

    .line 40
    :catchall_3b
    move-exception v2

    if-eqz p0, :cond_46

    :try_start_3e
    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->failed:Z

    goto :goto_46

    .line 35
    :catchall_43
    move-exception p0

    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3e .. :try_end_45} :catchall_43

    throw p0

    .line 40
    :cond_46
    :goto_46
    nop

    .line 41
    monitor-exit v0

    return-void

    .line 36
    :cond_49
    :goto_49
    monitor-exit v0

    return-void
.end method
