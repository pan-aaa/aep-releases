.class final Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;
.super Ljava/lang/Object;
.source "AnonymousOemDiagnostics.java"


# static fields
.field private static final BUSY:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final COUNTS:[J

.field private static final LAST:[J

.field private static final LOCK:Ljava/util/concurrent/locks/ReentrantLock;

.field private static final OMITTED:[J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 12
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    .line 13
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    .line 14
    const/4 v0, 0x6

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->COUNTS:[J

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->LAST:[J

    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->OMITTED:[J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static record(IJLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IJJJZ)V
    .registers 25

    .line 22
    move-object/from16 v0, p3

    const/4 v1, 0x1

    if-lt p0, v1, :cond_18b

    const/4 v2, 0x5

    if-le p0, v2, :cond_a

    goto/16 :goto_18b

    .line 23
    :cond_a
    :try_start_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 24
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v4

    if-nez v4, :cond_1c

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_1b
    .catchall {:try_start_a .. :try_end_1b} :catchall_189

    return-void

    .line 27
    :cond_1c
    :try_start_1c
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->COUNTS:[J

    aget-wide v5, v4, p0

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    aput-wide v5, v4, p0

    .line 28
    cmp-long v4, v5, v7

    if-lez v4, :cond_4a

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->LAST:[J

    aget-wide v9, v4, p0

    cmp-long v4, v2, v9

    if-ltz v4, :cond_4a

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->LAST:[J

    aget-wide v9, v4, p0

    sub-long v9, v2, v9

    const-wide/16 v11, 0x3e8

    cmp-long v4, v9, v11

    if-gez v4, :cond_4a

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->OMITTED:[J

    aget-wide v1, v0, p0

    add-long/2addr v1, v7

    aput-wide v1, v0, p0
    :try_end_44
    .catchall {:try_start_1c .. :try_end_44} :catchall_181

    .line 48
    :try_start_44
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_49
    .catchall {:try_start_44 .. :try_end_49} :catchall_189

    .line 29
    return-void

    .line 31
    :cond_4a
    :try_start_4a
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->LAST:[J

    aput-wide v2, v4, p0

    .line 32
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    .line 35
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "v=1 phase="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " producer=-1 pid="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " caller_uid="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 36
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " binder_remote="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 37
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v8

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v9

    const/4 v10, 0x0

    if-eq v8, v9, :cond_90

    move v8, v1

    goto :goto_91

    :cond_90
    move v8, v10

    :goto_91
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " selected_ui="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " selection="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v8, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " connection="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v8, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " ingress="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " track_ui="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 40
    if-nez v0, :cond_cd

    move v7, v10

    goto :goto_cf

    :cond_cd
    iget v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    :goto_cf
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " track_generation="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 41
    const-wide/16 v7, -0x1

    if-nez v0, :cond_df

    move-wide v11, v7

    goto :goto_e1

    :cond_df
    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    :goto_e1
    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " duration_ms="

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 42
    if-nez v0, :cond_ee

    goto :goto_f0

    :cond_ee
    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    :goto_f0
    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " row_index="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v4, p4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " raw_ms="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v7, p5

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " expected_ms="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v7, p7

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " receipt_ms="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v7, p9

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " mono_ms="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " wall_ms="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 45
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " clears_window="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p11, :cond_145

    goto :goto_146

    :cond_145
    move v1, v10

    :goto_146
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " phase_count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " phase_omitted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->OMITTED:[J

    aget-wide v1, v1, p0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " lock_busy="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    .line 47
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_176
    .catchall {:try_start_4a .. :try_end_176} :catchall_181

    .line 48
    :try_start_176
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 49
    const-string v0, "music_anon_clock"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    goto :goto_18a

    .line 48
    :catchall_181
    move-exception v0

    move-object p0, v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
    :try_end_189
    .catchall {:try_start_176 .. :try_end_189} :catchall_189

    .line 50
    :catchall_189
    move-exception v0

    .line 53
    :goto_18a
    return-void

    .line 22
    :cond_18b
    :goto_18b
    return-void
.end method
