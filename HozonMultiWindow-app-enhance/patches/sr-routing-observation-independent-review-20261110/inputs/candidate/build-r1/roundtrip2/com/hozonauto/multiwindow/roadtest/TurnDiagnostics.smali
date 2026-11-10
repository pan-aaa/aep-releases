.class public final Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;
.super Ljava/lang/Object;
.source "TurnDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;,
        Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;,
        Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;,
        Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;,
        Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrEntry;,
        Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;,
        Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;
    }
.end annotation


# static fields
.field private static volatile state:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bridge(ILjava/lang/String;Ljava/lang/Object;)V
    .registers 14

    .line 102
    :try_start_0
    const-string v0, "SR"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5f

    instance-of p1, p2, Lcom/hozonauto/bridge/bean/CarMapData;

    if-nez p1, :cond_d

    goto :goto_5f

    .line 103
    :cond_d
    check-cast p2, Lcom/hozonauto/bridge/bean/CarMapData;

    .line 104
    const-string p1, "ADAS_SIGNAL"

    iget-object v0, p2, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5e

    iget-object p1, p2, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    if-nez p1, :cond_1e

    goto :goto_5e

    .line 105
    :cond_1e
    iget-object p1, p2, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    .line 106
    iget p2, p1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    invoke-static {p2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->propertySlot(I)I

    move-result p2

    if-gez p2, :cond_29

    return-void

    .line 108
    :cond_29
    iget-object p2, p1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    .line 109
    const/4 v1, 0x0

    if-eqz p2, :cond_3e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_60

    const/16 v2, 0xb

    if-gt v0, v2, :cond_3e

    const/4 v0, 0x1

    goto :goto_3f

    :cond_3e
    move v0, v1

    .line 110
    :goto_3f
    nop

    .line 111
    if-eqz v0, :cond_4d

    .line 112
    :try_start_42
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_46
    .catch Ljava/lang/NumberFormatException; {:try_start_42 .. :try_end_46} :catch_49
    .catchall {:try_start_42 .. :try_end_46} :catchall_60

    .line 113
    move v7, v0

    move v8, v1

    goto :goto_4f

    :catch_49
    move-exception v0

    move v7, v1

    move v8, v7

    goto :goto_4f

    .line 111
    :cond_4d
    move v7, v0

    move v8, v1

    .line 115
    :goto_4f
    :try_start_4f
    iget v2, p1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    iget v3, p1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mAreaId:I

    iget v4, p1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mStatus:I

    iget-wide v5, p1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mTimestamp:J

    const/4 v9, -0x1

    const/4 v10, 0x1

    move v1, p0

    invoke-static/range {v1 .. v10}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->emit(IIIIJZIIZ)V
    :try_end_5d
    .catchall {:try_start_4f .. :try_end_5d} :catchall_60

    .line 117
    goto :goto_64

    .line 104
    :cond_5e
    :goto_5e
    return-void

    .line 102
    :cond_5f
    :goto_5f
    return-void

    .line 117
    :catchall_60
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->failed()V

    .line 118
    :goto_64
    return-void
.end method

.method public static card(II)V
    .registers 3

    .line 70
    const/4 v0, 0x0

    invoke-static {p0, v0, v0, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->scalar(IIII)V

    .line 71
    return-void
.end method

.method public static decision(Landroid/car/hardware/CarPropertyValue;ZZLjava/lang/Object;)V
    .registers 5

    .line 97
    const/4 v0, 0x0

    if-eqz p2, :cond_5

    const/4 p2, 0x2

    goto :goto_6

    :cond_5
    move p2, v0

    :goto_6
    or-int/2addr p1, p2

    if-eqz p3, :cond_a

    const/4 v0, 0x4

    :cond_a
    or-int/2addr p1, v0

    const/16 p2, 0xf

    invoke-static {p0, p2, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V

    .line 98
    return-void
.end method

.method private static emit(IIIIJZIIZ)V
    .registers 29

    .line 127
    move/from16 v2, p0

    move/from16 v4, p2

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state()Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    move-result-object v1

    .line 128
    if-ltz v2, :cond_fe

    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->stages:[Ljava/lang/String;

    array-length v0, v0

    if-lt v2, v0, :cond_11

    goto/16 :goto_fe

    .line 129
    :cond_11
    const/4 v0, 0x0

    if-nez p1, :cond_16

    move v3, v0

    goto :goto_1a

    :cond_16
    invoke-static/range {p1 .. p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->propertySlot(I)I

    move-result v3

    .line 130
    :goto_1a
    if-gez v3, :cond_1d

    return-void

    .line 131
    :cond_1d
    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->observed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 132
    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v5}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v5

    if-nez v5, :cond_30

    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    .line 134
    :cond_30
    :try_start_30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 136
    const/4 v5, 0x4

    if-nez v4, :cond_38

    :goto_37
    goto :goto_41

    :cond_38
    const/4 v0, 0x1

    if-ne v4, v0, :cond_3c

    goto :goto_37

    :cond_3c
    if-ne v4, v5, :cond_40

    const/4 v0, 0x2

    goto :goto_41

    :cond_40
    const/4 v0, 0x3

    .line 137
    :goto_41
    iget-object v6, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->stages:[Ljava/lang/String;

    array-length v6, v6

    mul-int/2addr v3, v6

    add-int/2addr v3, v2

    mul-int/2addr v3, v5

    add-int v18, v3, v0

    .line 138
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->last:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;

    aget-object v0, v0, v18

    .line 139
    if-eqz v0, :cond_86

    iget-wide v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->mono:J

    sub-long v5, v12, v5

    const-wide/16 v7, 0x1388

    cmp-long v3, v5, v7

    if-gez v3, :cond_86

    iget v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->area:I

    if-ne v3, v4, :cond_86

    iget v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->status:I

    move/from16 v5, p3

    if-ne v3, v5, :cond_88

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->known:Z

    move/from16 v8, p6

    if-ne v3, v8, :cond_8a

    iget v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->value:I

    move/from16 v9, p7

    if-ne v3, v9, :cond_8c

    iget v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->detail:I

    move/from16 v10, p8

    if-ne v3, v10, :cond_8e

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->tuple:Z

    move/from16 v11, p9

    if-ne v0, v11, :cond_90

    .line 142
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->suppressed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_80
    .catchall {:try_start_30 .. :try_end_80} :catchall_f7

    .line 155
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 142
    return-void

    .line 139
    :cond_86
    move/from16 v5, p3

    :cond_88
    move/from16 v8, p6

    :cond_8a
    move/from16 v9, p7

    :cond_8c
    move/from16 v10, p8

    :cond_8e
    move/from16 v11, p9

    .line 144
    :cond_90
    :try_start_90
    iget-wide v6, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->refilledAt:J

    sub-long v6, v12, v6

    const-wide/16 v14, 0x0

    invoke-static {v14, v15, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 145
    iget-wide v14, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->credit:J

    const-wide/16 v2, 0xfa0

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v6, 0x10

    mul-long/2addr v2, v6

    add-long/2addr v14, v2

    const-wide/32 v2, 0xfa00

    invoke-static {v2, v3, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->credit:J

    .line 146
    iput-wide v12, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->refilledAt:J

    .line 147
    iget-wide v2, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->credit:J

    const-wide/16 v6, 0x3e8

    cmp-long v0, v2, v6

    if-gez v0, :cond_c4

    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_be
    .catchall {:try_start_90 .. :try_end_be} :catchall_f7

    .line 155
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 147
    return-void

    .line 148
    :cond_c4
    :try_start_c4
    iget-wide v2, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->credit:J

    sub-long/2addr v2, v6

    iput-wide v2, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->credit:J

    .line 149
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;

    .line 150
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v16

    move/from16 v2, p0

    move/from16 v3, p1

    move-wide/from16 v6, p4

    invoke-direct/range {v0 .. v17}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;-><init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;IIIIJZIIZJJJ)V
    :try_end_e0
    .catchall {:try_start_c4 .. :try_end_e0} :catchall_f7

    .line 152
    :try_start_e0
    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->writer:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 153
    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->last:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;

    aput-object v0, v2, v18
    :try_end_e9
    .catchall {:try_start_e0 .. :try_end_e9} :catchall_ea

    goto :goto_f0

    .line 154
    :catchall_ea
    move-exception v0

    :try_start_eb
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_f0
    .catchall {:try_start_eb .. :try_end_f0} :catchall_f7

    :goto_f0
    nop

    .line 155
    iget-object v0, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 156
    return-void

    .line 155
    :catchall_f7
    move-exception v0

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    .line 128
    :cond_fe
    :goto_fe
    return-void
.end method

.method public static error(II)V
    .registers 4

    .line 77
    const/16 v0, 0x23

    const/4 v1, -0x1

    invoke-static {v0, p0, p1, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->scalar(IIII)V

    return-void
.end method

.method public static event(Landroid/car/hardware/CarPropertyValue;II)V
    .registers 14

    .line 49
    if-eqz p0, :cond_3c

    :try_start_2
    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->propertySlot(I)I

    move-result v0

    if-gez v0, :cond_d

    goto :goto_3c

    .line 50
    :cond_d
    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 51
    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v2

    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v3

    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyValue;->getStatus()I

    move-result v4

    .line 52
    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyValue;->getTimestamp()J

    move-result-wide v5

    instance-of v7, v0, Ljava/lang/Integer;

    instance-of p0, v0, Ljava/lang/Integer;

    if-eqz p0, :cond_2e

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_2f

    :cond_2e
    const/4 p0, 0x0

    :goto_2f
    move v8, p0

    .line 51
    const/4 v10, 0x1

    move v1, p1

    move v9, p2

    invoke-static/range {v1 .. v10}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->emit(IIIIJZIIZ)V
    :try_end_36
    .catchall {:try_start_2 .. :try_end_36} :catchall_37

    .line 54
    goto :goto_3b

    :catchall_37
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->failed()V

    .line 55
    :goto_3b
    return-void

    .line 49
    :cond_3c
    :goto_3c
    return-void
.end method

.method private static failed()V
    .registers 1

    .line 121
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    .line 122
    if-eqz v0, :cond_9

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->captureFailures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 123
    :cond_9
    return-void
.end method

.method public static manager(Ljava/lang/Object;)V
    .registers 2

    .line 73
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_5

    :cond_4
    const/4 p0, 0x1

    :goto_5
    const/4 v0, 0x3

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    return-void
.end method

.method public static present(Landroid/car/hardware/CarPropertyValue;ILjava/lang/Object;)V
    .registers 3

    .line 58
    if-nez p2, :cond_4

    const/4 p2, 0x0

    goto :goto_5

    :cond_4
    const/4 p2, 0x1

    :goto_5
    invoke-static {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V

    .line 59
    return-void
.end method

.method private static propertySlot(I)I
    .registers 1

    .line 31
    sparse-switch p0, :sswitch_data_20

    .line 43
    const/4 p0, -0x1

    return p0

    .line 39
    :sswitch_5
    const/16 p0, 0x8

    return p0

    .line 32
    :sswitch_8
    const/4 p0, 0x1

    return p0

    .line 42
    :sswitch_a
    const/16 p0, 0xb

    return p0

    .line 38
    :sswitch_d
    const/4 p0, 0x7

    return p0

    .line 41
    :sswitch_f
    const/16 p0, 0xa

    return p0

    .line 40
    :sswitch_12
    const/16 p0, 0x9

    return p0

    .line 36
    :sswitch_15
    const/4 p0, 0x5

    return p0

    .line 37
    :sswitch_17
    const/4 p0, 0x6

    return p0

    .line 35
    :sswitch_19
    const/4 p0, 0x4

    return p0

    .line 34
    :sswitch_1b
    const/4 p0, 0x3

    return p0

    .line 33
    :sswitch_1d
    const/4 p0, 0x2

    return p0

    nop

    :sswitch_data_20
    .sparse-switch
        0x21400825 -> :sswitch_1d
        0x21400827 -> :sswitch_1b
        0x214008c0 -> :sswitch_19
        0x214008e1 -> :sswitch_17
        0x214009f2 -> :sswitch_15
        0x21400c0b -> :sswitch_12
        0x21400c0c -> :sswitch_f
        0x21400c14 -> :sswitch_d
        0x21400c58 -> :sswitch_a
        0x26400826 -> :sswitch_8
        0x26400c15 -> :sswitch_5
    .end sparse-switch
.end method

.method public static registerCall(I)V
    .registers 4

    .line 75
    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x4

    invoke-static {v2, p0, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->scalar(IIII)V

    return-void
.end method

.method public static registerReturn(IZ)V
    .registers 4

    .line 76
    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->scalar(IIII)V

    return-void
.end method

.method public static registrationStart()V
    .registers 2

    .line 74
    const/4 v0, 0x2

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    return-void
.end method

.method public static requested([I)V
    .registers 12

    .line 82
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state()Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    move-result-object v0

    .line 83
    const/4 v1, -0x1

    if-nez p0, :cond_9

    move v2, v1

    goto :goto_a

    :cond_9
    array-length v2, p0

    .line 84
    :goto_a
    const/4 v3, 0x0

    invoke-static {v3, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    .line 85
    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->properties:[I

    array-length v4, v0

    move v5, v3

    :goto_12
    if-ge v5, v4, :cond_3a

    aget v6, v0, v5

    .line 86
    const/16 v7, 0x100

    if-ltz v2, :cond_1f

    if-le v2, v7, :cond_1d

    goto :goto_1f

    :cond_1d
    move v8, v3

    goto :goto_20

    :cond_1f
    :goto_1f
    move v8, v1

    .line 87
    :goto_20
    move v9, v3

    :goto_21
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-ge v9, v10, :cond_34

    .line 88
    aget v10, p0, v9

    if-ne v10, v6, :cond_31

    const/4 v8, 0x1

    goto :goto_34

    .line 87
    :cond_31
    add-int/lit8 v9, v9, 0x1

    goto :goto_21

    .line 90
    :cond_34
    :goto_34
    invoke-static {v3, v6, v3, v8}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->scalar(IIII)V
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_3b

    .line 85
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    .line 92
    :cond_3a
    goto :goto_3f

    :catchall_3b
    move-exception p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->failed()V

    .line 93
    :goto_3f
    return-void
.end method

.method public static scalar(IIII)V
    .registers 14

    .line 63
    if-eqz p1, :cond_9

    :try_start_2
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->propertySlot(I)I

    move-result v0

    if-gez v0, :cond_9

    return-void

    .line 64
    :cond_9
    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move v0, p0

    move v1, p1

    move v2, p2

    move v8, p3

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->emit(IIIIJZIIZ)V
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_17

    .line 65
    goto :goto_1b

    :catchall_17
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->failed()V

    .line 66
    :goto_1b
    return-void
.end method

.method public static srBoundary(IJ)V
    .registers 16

    .line 258
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_32

    const/16 v0, 0xa

    if-lt p0, v0, :cond_32

    const/16 v0, 0xc

    if-le p0, v0, :cond_f

    goto :goto_32

    .line 259
    :cond_f
    const/16 v0, 0x14

    ushr-long v0, p1, v0

    const-wide/16 v2, 0xf

    and-long/2addr v0, v2

    long-to-int v6, v0

    const/16 v0, 0x10

    ushr-long v0, p1, v0

    and-long/2addr v0, v2

    long-to-int v7, v0

    long-to-int v0, p1

    const v1, 0xffff

    and-int/2addr v0, v1

    add-int/lit8 v8, v0, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v4, 0x0

    move v5, p0

    move-wide v11, p1

    :try_start_29
    invoke-static/range {v4 .. v12}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srEmit(Ljava/lang/Object;IIIIIIJ)J
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    .line 261
    goto :goto_31

    :catchall_2d
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srFailed()V

    .line 262
    :goto_31
    return-void

    .line 258
    :cond_32
    :goto_32
    return-void
.end method

.method public static srCallback(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 12

    .line 230
    :try_start_0
    instance-of v0, p1, Lcom/hozonauto/bridge/bean/CarSettingData;

    if-nez v0, :cond_5

    return-void

    .line 231
    :cond_5
    check-cast p1, Lcom/hozonauto/bridge/bean/CarSettingData;

    .line 232
    const-string v0, "SHOW_STATE"

    iget-object v1, p1, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x4

    :goto_12
    move v3, v0

    goto :goto_22

    :cond_14
    const-string v0, "LOADING_STATE"

    iget-object v1, p1, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v0, 0x5

    goto :goto_12

    :cond_20
    const/4 v0, 0x0

    goto :goto_12

    .line 233
    :goto_22
    if-nez v3, :cond_25

    return-void

    .line 234
    :cond_25
    iget-object p1, p1, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    .line 235
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srParam(Ljava/lang/String;)I

    move-result v4

    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srLength(Ljava/lang/String;)I

    move-result v5

    const/4 v7, -0x1

    const-wide/16 v8, 0x0

    const/16 v2, 0x8

    const/4 v6, -0x1

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srEmit(Ljava/lang/Object;IIIIIIJ)J
    :try_end_39
    .catchall {:try_start_0 .. :try_end_39} :catchall_3a

    .line 236
    goto :goto_3e

    :catchall_3a
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srFailed()V

    .line 237
    :goto_3e
    return-void
.end method

.method private static srEmit(Ljava/lang/Object;IIIIIIJ)J
    .registers 42

    .line 292
    move-object/from16 v0, p0

    move/from16 v12, p1

    move/from16 v15, p2

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state()Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    move-result-object v5

    .line 293
    iget-object v6, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    .line 294
    iget-object v7, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 295
    iget-object v7, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v7}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v7

    const-wide/16 v8, 0x0

    if-nez v7, :cond_29

    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-wide v8

    .line 297
    :cond_29
    :try_start_29
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    .line 298
    const-wide/32 v13, 0xf4240

    div-long v13, v10, v13

    .line 299
    nop

    .line 300
    const/16 v7, 0x18

    ushr-long v16, p7, v7

    const-wide/32 v18, 0xffff

    move-wide/from16 v20, v8

    move v9, v7

    and-long v7, v16, v18

    long-to-int v7, v7

    .line 301
    nop

    .line 302
    const/4 v8, 0x0

    const/16 v16, 0x0

    move-object/from16 v17, v5

    if-eqz v0, :cond_113

    .line 303
    nop

    .line 304
    const/4 v7, -0x1

    :goto_4a
    move/from16 v18, v9

    iget-object v9, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slots:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    array-length v9, v9

    if-ge v8, v9, :cond_73

    .line 305
    iget-object v9, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slots:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    aget-object v9, v9, v8

    .line 306
    if-nez v9, :cond_5c

    move-object/from16 v5, v16

    const/16 v19, 0x1

    goto :goto_64

    :cond_5c
    const/16 v19, 0x1

    iget-object v5, v9, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->object:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    .line 307
    :goto_64
    if-ne v5, v0, :cond_69

    move-object/from16 v16, v9

    goto :goto_75

    .line 308
    :cond_69
    if-nez v5, :cond_6e

    if-gez v7, :cond_6e

    move v7, v8

    .line 304
    :cond_6e
    add-int/lit8 v8, v8, 0x1

    move/from16 v9, v18

    goto :goto_4a

    :cond_73
    const/16 v19, 0x1

    .line 310
    :goto_75
    if-nez v16, :cond_9c

    .line 311
    if-ltz v7, :cond_91

    iget v5, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->ownerSequence:I

    const v8, 0xffff

    if-ne v5, v8, :cond_81

    goto :goto_91

    .line 314
    :cond_81
    new-instance v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    iget v8, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->ownerSequence:I

    add-int/lit8 v8, v8, 0x1

    iput v8, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->ownerSequence:I

    invoke-direct {v5, v0, v8}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;-><init>(Ljava/lang/Object;I)V

    .line 315
    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slots:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    aput-object v5, v0, v7

    goto :goto_9e

    .line 312
    :cond_91
    :goto_91
    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slotDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_96
    .catchall {:try_start_29 .. :try_end_96} :catchall_214

    .line 355
    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 312
    return-wide v20

    .line 310
    :cond_9c
    move-object/from16 v5, v16

    .line 317
    :goto_9e
    :try_start_9e
    iget v7, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->id:I

    .line 318
    move/from16 v0, v19

    if-eq v12, v0, :cond_b0

    const/16 v0, 0xd

    if-eq v12, v0, :cond_b0

    const/16 v0, 0x1b

    if-ne v12, v0, :cond_ad

    goto :goto_b0

    :cond_ad
    const/16 v19, 0x1

    goto :goto_b8

    :cond_b0
    :goto_b0
    iget v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->epoch:I

    const/16 v19, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->epoch:I

    .line 319
    :goto_b8
    iget v8, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->epoch:I

    .line 321
    const/4 v0, 0x4

    if-eq v12, v0, :cond_c0

    const/4 v0, 0x5

    if-ne v12, v0, :cond_cf

    :cond_c0
    iget v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->stateBits:I

    if-ne v3, v0, :cond_cf

    .line 322
    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->suppressed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_c9
    .catchall {:try_start_9e .. :try_end_c9} :catchall_214

    .line 355
    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 322
    return-wide v20

    .line 324
    :cond_cf
    :try_start_cf
    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->seen:[Z

    aget-boolean v0, v0, v12

    if-eqz v0, :cond_110

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->time:[J

    aget-wide v22, v0, v12

    sub-long v22, v13, v22

    const-wide/16 v24, 0x1388

    cmp-long v0, v22, v24

    if-gez v0, :cond_110

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->action:[I

    aget v0, v0, v12

    if-ne v0, v15, :cond_110

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->value:[I

    aget v0, v0, v12

    if-ne v0, v1, :cond_110

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->length:[I

    aget v0, v0, v12

    if-ne v0, v2, :cond_110

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->bits:[I

    aget v0, v0, v12

    if-ne v0, v3, :cond_110

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->detail:[I

    aget v0, v0, v12

    if-ne v0, v4, :cond_110

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->lastEpoch:[I

    aget v0, v0, v12

    if-ne v0, v8, :cond_110

    .line 328
    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->suppressed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_10a
    .catchall {:try_start_cf .. :try_end_10a} :catchall_214

    .line 355
    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 328
    return-wide v20

    .line 331
    :cond_110
    move-object/from16 v16, v5

    goto :goto_117

    .line 302
    :cond_113
    move/from16 v18, v9

    const/16 v19, 0x1

    .line 331
    :goto_117
    :try_start_117
    iget-wide v2, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->attempts:J

    const-wide/16 v22, 0x1000

    cmp-long v0, v2, v22

    if-ltz v0, :cond_12a

    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->capDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_124
    .catchall {:try_start_117 .. :try_end_124} :catchall_214

    .line 355
    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 331
    return-wide v20

    .line 332
    :cond_12a
    :try_start_12a
    iget-wide v2, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->refilledAt:J

    sub-long v2, v13, v2

    move-wide/from16 v4, v20

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 333
    iget-wide v4, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    move-wide/from16 v22, v4

    const-wide/16 v4, 0xfa0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x4

    mul-long/2addr v2, v4

    add-long v4, v22, v2

    const-wide/16 v2, 0x3e80

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    iput-wide v2, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    .line 334
    iput-wide v13, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->refilledAt:J

    .line 335
    iget-wide v2, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    const-wide/16 v4, 0x3e8

    cmp-long v0, v2, v4

    if-gez v0, :cond_162

    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_15a
    .catchall {:try_start_12a .. :try_end_15a} :catchall_214

    .line 355
    iget-object v0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 335
    const-wide/16 v20, 0x0

    return-wide v20

    .line 336
    :cond_162
    const-wide/16 v20, 0x0

    :try_start_164
    iget-wide v2, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    sub-long/2addr v2, v4

    iput-wide v2, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    .line 337
    iget-wide v2, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->attempts:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->attempts:J

    .line 338
    const/16 v0, 0x9

    if-ne v12, v0, :cond_18d

    .line 340
    const/16 v0, 0x28

    shl-long v4, v2, v0

    move-wide/from16 v22, v2

    int-to-long v2, v7

    shl-long v2, v2, v18

    or-long/2addr v2, v4

    int-to-long v4, v15

    const/16 v0, 0x14

    shl-long/2addr v4, v0

    or-long/2addr v2, v4

    int-to-long v4, v1

    const/16 v0, 0x10

    shl-long/2addr v4, v0

    or-long/2addr v2, v4

    add-int/lit8 v0, p4, 0x1

    int-to-long v4, v0

    or-long/2addr v2, v4

    goto :goto_191

    .line 338
    :cond_18d
    move-wide/from16 v22, v2

    move-wide/from16 v2, p7

    .line 343
    :goto_191
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrEntry;
    :try_end_193
    .catchall {:try_start_164 .. :try_end_193} :catchall_214

    move-object v4, v6

    move-wide/from16 v24, v10

    move v10, v7

    :try_start_197
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 344
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->getId()J

    move-result-wide v26
    :try_end_1a3
    .catchall {:try_start_197 .. :try_end_1a3} :catchall_212

    move/from16 v18, p5

    move-object/from16 v28, v4

    move v11, v8

    move-object/from16 v29, v16

    move-wide/from16 v4, v24

    move-wide/from16 v8, v26

    move/from16 v16, v1

    move-object/from16 v1, v17

    move/from16 v17, p4

    move/from16 v30, v19

    move/from16 v19, p6

    move-wide/from16 v31, v22

    move/from16 v22, v30

    move-wide/from16 v23, v20

    move-wide/from16 v20, v13

    move-wide v13, v2

    move-wide/from16 v2, v31

    :try_start_1c3
    invoke-direct/range {v0 .. v19}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrEntry;-><init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;JJJJIIIJIIIII)V
    :try_end_1c6
    .catchall {:try_start_1c3 .. :try_end_1c6} :catchall_20e

    move/from16 v3, v18

    .line 346
    :try_start_1c8
    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->writer:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_1cd
    .catchall {:try_start_1c8 .. :try_end_1cd} :catchall_200

    .line 347
    nop

    .line 348
    move-object/from16 v5, v29

    if-eqz v5, :cond_1f7

    .line 349
    :try_start_1d2
    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->seen:[Z

    aput-boolean v22, v0, v12

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->time:[J

    aput-wide v20, v0, v12

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->action:[I

    aput p2, v0, v12

    .line 350
    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->value:[I

    aput p3, v0, v12

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->length:[I

    aput p4, v0, v12

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->bits:[I

    aput v3, v0, v12

    .line 351
    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->detail:[I

    aput p6, v0, v12

    iget-object v0, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->lastEpoch:[I

    aput v11, v0, v12

    .line 352
    const/4 v0, 0x7

    if-gt v12, v0, :cond_1f7

    iput v3, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->stateBits:I
    :try_end_1f7
    .catchall {:try_start_1d2 .. :try_end_1f7} :catchall_20e

    .line 354
    :cond_1f7
    nop

    .line 355
    move-object/from16 v4, v28

    iget-object v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 354
    return-wide v13

    .line 347
    :catchall_200
    move-exception v0

    move-object/from16 v4, v28

    :try_start_203
    iget-object v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_208
    .catchall {:try_start_203 .. :try_end_208} :catchall_212

    .line 355
    iget-object v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 347
    return-wide v23

    .line 355
    :catchall_20e
    move-exception v0

    move-object/from16 v4, v28

    goto :goto_216

    :catchall_212
    move-exception v0

    goto :goto_216

    :catchall_214
    move-exception v0

    move-object v4, v6

    :goto_216
    iget-object v1, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method

.method private static srFailed()V
    .registers 1

    .line 286
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    .line 287
    if-eqz v0, :cond_b

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->failures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 288
    :cond_b
    return-void
.end method

.method private static srLength(Ljava/lang/String;)I
    .registers 2

    .line 271
    if-nez p0, :cond_4

    const/4 p0, -0x1

    goto :goto_f

    :cond_4
    const v0, 0xfffe

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    :goto_f
    return p0
.end method

.method public static srObservationCommit(I[J[J)V
    .registers 20

    .line 518
    move/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    const/4 v0, 0x2

    const/4 v11, 0x1

    if-eq v8, v11, :cond_c

    if-ne v8, v0, :cond_fc

    :cond_c
    if-eqz v9, :cond_fc

    if-eqz v10, :cond_fc

    :try_start_10
    array-length v1, v10

    const/4 v2, 0x5

    if-ne v1, v2, :cond_fc

    array-length v1, v9

    const/16 v2, 0x18

    if-lt v1, v2, :cond_fc

    array-length v1, v9

    const/16 v3, 0x318

    if-gt v1, v3, :cond_fc

    if-ne v8, v11, :cond_23

    array-length v1, v9

    if-ne v1, v2, :cond_fc

    :cond_23
    if-ne v8, v0, :cond_2d

    array-length v0, v9

    sub-int/2addr v0, v2

    rem-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_2d

    goto/16 :goto_fc

    .line 521
    :cond_2d
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state()Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    move-result-object v1

    iget-object v12, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    .line 522
    iget-object v0, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 523
    iget-object v0, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0

    if-nez v0, :cond_46

    iget-object v0, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_45
    .catchall {:try_start_10 .. :try_end_45} :catchall_f7

    return-void

    .line 525
    :cond_46
    :try_start_46
    iget v0, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationAttempts:I

    const/16 v2, 0x200

    if-ge v0, v2, :cond_e1

    iget-wide v2, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->attempts:J

    const-wide/16 v4, 0x1000

    cmp-long v0, v2, v4

    if-ltz v0, :cond_57

    move-object v15, v12

    goto/16 :goto_e2

    .line 526
    :cond_57
    iget v0, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I

    const/16 v2, 0x8

    if-lt v0, v2, :cond_68

    iget-object v0, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_62
    .catchall {:try_start_46 .. :try_end_62} :catchall_ef

    .line 536
    :try_start_62
    iget-object v0, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_67
    .catchall {:try_start_62 .. :try_end_67} :catchall_f7

    .line 526
    return-void

    .line 527
    :cond_68
    :try_start_68
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v4

    const-wide/32 v2, 0xf4240

    div-long v2, v4, v2

    .line 528
    iget-wide v6, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->refilledAt:J

    sub-long v6, v2, v6

    const-wide/16 v13, 0x0

    invoke-static {v13, v14, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 529
    iget-wide v13, v12, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J
    :try_end_7d
    .catchall {:try_start_68 .. :try_end_7d} :catchall_ef

    move/from16 v16, v11

    move-object v15, v12

    const-wide/16 v11, 0xfa0

    :try_start_82
    invoke-static {v6, v7, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    const-wide/16 v11, 0x4

    mul-long/2addr v6, v11

    add-long/2addr v13, v6

    const-wide/16 v6, 0x3e80

    invoke-static {v6, v7, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    iput-wide v6, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    iput-wide v2, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->refilledAt:J

    .line 530
    iget-wide v2, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    const-wide/16 v6, 0x3e8

    cmp-long v0, v2, v6

    if-gez v0, :cond_a7

    iget-object v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_a1
    .catchall {:try_start_82 .. :try_end_a1} :catchall_ed

    .line 536
    :try_start_a1
    iget-object v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_a6
    .catchall {:try_start_a1 .. :try_end_a6} :catchall_f7

    .line 530
    return-void

    .line 531
    :cond_a7
    :try_start_a7
    iget-wide v2, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    sub-long/2addr v2, v6

    iput-wide v2, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    iget-wide v2, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->attempts:J

    const-wide/16 v6, 0x1

    add-long/2addr v2, v6

    iput-wide v2, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->attempts:J

    .line 532
    iget v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationAttempts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationAttempts:I

    iget v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I
    :try_end_bf
    .catchall {:try_start_a7 .. :try_end_bf} :catchall_ed

    .line 533
    :try_start_bf
    iget-object v11, v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->writer:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;

    .line 534
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-direct/range {v0 .. v10}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;-><init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;JJJI[J[J)V

    .line 533
    invoke-virtual {v11, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_cd
    .catchall {:try_start_bf .. :try_end_cd} :catchall_ce

    .line 535
    :goto_cd
    goto :goto_db

    :catchall_ce
    move-exception v0

    :try_start_cf
    iget v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I

    iget-object v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_da
    .catchall {:try_start_cf .. :try_end_da} :catchall_ed

    goto :goto_cd

    .line 536
    :goto_db
    :try_start_db
    iget-object v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_e0
    .catchall {:try_start_db .. :try_end_e0} :catchall_f7

    .line 537
    goto :goto_fb

    .line 525
    :cond_e1
    move-object v15, v12

    :goto_e2
    :try_start_e2
    iget-object v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->capDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_e7
    .catchall {:try_start_e2 .. :try_end_e7} :catchall_ed

    .line 536
    :try_start_e7
    iget-object v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 525
    return-void

    .line 536
    :catchall_ed
    move-exception v0

    goto :goto_f1

    :catchall_ef
    move-exception v0

    move-object v15, v12

    :goto_f1
    iget-object v1, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
    :try_end_f7
    .catchall {:try_start_e7 .. :try_end_f7} :catchall_f7

    .line 537
    :catchall_f7
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srFailed()V

    .line 538
    :goto_fb
    return-void

    .line 520
    :cond_fc
    :goto_fc
    return-void
.end method

.method private static srParam(Ljava/lang/String;)I
    .registers 2

    .line 273
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 274
    :cond_4
    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 p0, 0x1

    return p0

    .line 275
    :cond_e
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 p0, 0x2

    return p0

    .line 276
    :cond_18
    const-string v0, "0,0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 p0, 0x3

    return p0

    .line 277
    :cond_22
    const-string v0, "0,1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/4 p0, 0x4

    return p0

    .line 278
    :cond_2c
    const-string v0, "1,0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    const/4 p0, 0x5

    return p0

    .line 279
    :cond_36
    const-string v0, "1,1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    const/4 p0, 0x6

    return p0

    .line 280
    :cond_40
    const-string v0, "SR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    const/4 p0, 0x7

    return p0

    .line 281
    :cond_4a
    const-string v0, "VehicleSetting"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_55

    const/16 p0, 0x8

    return p0

    .line 282
    :cond_55
    const/16 p0, 0x9

    return p0
.end method

.method public static srPoint(Ljava/lang/Object;III)V
    .registers 14

    .line 266
    const/16 v0, 0xd

    if-lt p1, v0, :cond_1b

    const/16 v0, 0x20

    if-le p1, v0, :cond_9

    goto :goto_1b

    .line 267
    :cond_9
    const/4 v6, -0x1

    const-wide/16 v8, 0x0

    const/4 v3, 0x0

    const/4 v5, -0x1

    move-object v1, p0

    move v2, p1

    move v4, p2

    move v7, p3

    :try_start_12
    invoke-static/range {v1 .. v9}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srEmit(Ljava/lang/Object;IIIIIIJ)J
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    .line 268
    goto :goto_1a

    :catchall_16
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srFailed()V

    .line 269
    :goto_1a
    return-void

    .line 266
    :cond_1b
    :goto_1b
    return-void
.end method

.method public static srPositionBegin(Ljava/lang/Object;)J
    .registers 10

    .line 426
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    return-wide v0

    .line 427
    :cond_5
    :try_start_5
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state()Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    .line 428
    iget-object v3, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v3

    if-nez v3, :cond_19

    iget-object p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_b2

    return-wide v0

    .line 430
    :cond_19
    :try_start_19
    iget v3, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->positionOperations:I

    const/16 v4, 0x10

    if-lt v3, v4, :cond_2a

    iget-object p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->capDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_24
    .catchall {:try_start_19 .. :try_end_24} :catchall_ab

    .line 446
    :try_start_24
    iget-object p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_b2

    .line 430
    return-wide v0

    .line 431
    :cond_2a
    nop

    .line 432
    const/4 v3, -0x1

    const/4 v4, 0x0

    :goto_2d
    :try_start_2d
    iget-object v5, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slots:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    array-length v5, v5

    const/4 v6, 0x0

    if-ge v4, v5, :cond_4d

    .line 433
    iget-object v5, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slots:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    aget-object v5, v5, v4

    .line 434
    if-nez v5, :cond_3a

    :goto_39
    goto :goto_41

    :cond_3a
    iget-object v6, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->object:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    goto :goto_39

    .line 435
    :goto_41
    if-ne v6, p0, :cond_45

    move-object v6, v5

    goto :goto_4d

    .line 436
    :cond_45
    if-nez v6, :cond_4a

    if-gez v3, :cond_4a

    move v3, v4

    .line 432
    :cond_4a
    add-int/lit8 v4, v4, 0x1

    goto :goto_2d

    .line 438
    :cond_4d
    :goto_4d
    if-nez v6, :cond_74

    .line 439
    if-ltz v3, :cond_69

    iget v4, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->ownerSequence:I

    const v5, 0xffff

    if-ne v4, v5, :cond_59

    goto :goto_69

    .line 440
    :cond_59
    new-instance v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    iget v4, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->ownerSequence:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->ownerSequence:I

    invoke-direct {v6, p0, v4}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;-><init>(Ljava/lang/Object;I)V

    iget-object p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slots:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    aput-object v6, p0, v3

    goto :goto_74

    .line 439
    :cond_69
    :goto_69
    iget-object p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slotDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_6e
    .catchall {:try_start_2d .. :try_end_6e} :catchall_ab

    .line 446
    :try_start_6e
    iget-object p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_73
    .catchall {:try_start_6e .. :try_end_73} :catchall_b2

    .line 439
    return-wide v0

    .line 442
    :cond_74
    :goto_74
    :try_start_74
    iget p0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->positionOperations:I

    const/4 v3, 0x2

    if-lt p0, v3, :cond_84

    iget-object p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->capDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_7e
    .catchall {:try_start_74 .. :try_end_7e} :catchall_ab

    .line 446
    :try_start_7e
    iget-object p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_83
    .catchall {:try_start_7e .. :try_end_83} :catchall_b2

    .line 442
    return-wide v0

    .line 443
    :cond_84
    :try_start_84
    iget p0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->positionOperations:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->positionOperations:I

    .line 444
    iget p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->positionOperations:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->positionOperations:I

    .line 445
    int-to-long v3, p0

    const/16 p0, 0x30

    shl-long/2addr v3, p0

    iget p0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->id:I

    int-to-long v7, p0

    const/16 p0, 0x20

    shl-long/2addr v7, p0

    or-long/2addr v3, v7

    iget p0, v6, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->epoch:I
    :try_end_9d
    .catchall {:try_start_84 .. :try_end_9d} :catchall_ab

    int-to-long v5, p0

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    or-long/2addr v3, v5

    .line 446
    :try_start_a5
    iget-object p0, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 445
    return-wide v3

    .line 446
    :catchall_ab
    move-exception p0

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
    :try_end_b2
    .catchall {:try_start_a5 .. :try_end_b2} :catchall_b2

    .line 447
    :catchall_b2
    move-exception p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srFailed()V

    return-wide v0
.end method

.method public static srPositionCommit(J[JII)Z
    .registers 23

    .line 452
    move-object/from16 v12, p2

    move/from16 v13, p3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    const/4 v15, 0x0

    if-eqz v2, :cond_d9

    if-eqz v12, :cond_d9

    :try_start_d
    array-length v2, v12

    const/16 v3, 0x400

    if-ne v2, v3, :cond_d9

    const/4 v2, 0x1

    if-lt v13, v2, :cond_d9

    const/16 v3, 0x8

    if-le v13, v3, :cond_1d

    move/from16 v16, v15

    goto/16 :goto_db

    .line 453
    :cond_1d
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    if-nez v3, :cond_22

    return v15

    .line 454
    :cond_22
    iget-object v4, v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    iget-object v5, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 455
    iget-object v5, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v5}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v5

    if-nez v5, :cond_37

    iget-object v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_36
    .catchall {:try_start_d .. :try_end_36} :catchall_d2

    return v15

    .line 457
    :cond_37
    :try_start_37
    iget-wide v5, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->attempts:J

    const-wide/16 v7, 0x1000

    cmp-long v5, v5, v7

    if-ltz v5, :cond_4a

    iget-object v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->capDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_44
    .catchall {:try_start_37 .. :try_end_44} :catchall_c6

    .line 469
    :try_start_44
    iget-object v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_49
    .catchall {:try_start_44 .. :try_end_49} :catchall_d2

    .line 457
    return v15

    .line 458
    :cond_4a
    :try_start_4a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    const-wide/32 v8, 0xf4240

    div-long v8, v6, v8

    .line 459
    iget-wide v10, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->refilledAt:J

    sub-long v10, v8, v10

    invoke-static {v0, v1, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 460
    iget-wide v10, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    move-object v14, v3

    const-wide/16 v2, 0xfa0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x4

    mul-long/2addr v0, v2

    add-long/2addr v10, v0

    const-wide/16 v0, 0x3e80

    invoke-static {v0, v1, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    iput-wide v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    .line 461
    iput-wide v8, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->refilledAt:J

    .line 462
    iget-wide v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-gez v0, :cond_85

    iget-object v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_7f
    .catchall {:try_start_4a .. :try_end_7f} :catchall_c6

    .line 469
    :try_start_7f
    iget-object v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_84
    .catchall {:try_start_7f .. :try_end_84} :catchall_d2

    .line 462
    return v15

    .line 463
    :cond_85
    :try_start_85
    iget-wide v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    sub-long/2addr v0, v2

    iput-wide v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    .line 464
    iget-wide v0, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->attempts:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->attempts:J

    .line 465
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;

    .line 466
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v10
    :try_end_9f
    .catchall {:try_start_85 .. :try_end_9f} :catchall_c6

    move-object v1, v14

    move/from16 v16, v15

    const/16 v17, 0x1

    move/from16 v14, p4

    move-object v15, v4

    move-wide/from16 v4, p0

    :try_start_a9
    invoke-direct/range {v0 .. v14}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;-><init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;JJJJJ[JII)V
    :try_end_ac
    .catchall {:try_start_a9 .. :try_end_ac} :catchall_c4

    move-object v14, v1

    .line 467
    :try_start_ad
    iget-object v1, v14, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->writer:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_b2
    .catchall {:try_start_ad .. :try_end_b2} :catchall_b8

    .line 469
    :try_start_b2
    iget-object v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_b7
    .catchall {:try_start_b2 .. :try_end_b7} :catchall_d0

    .line 467
    return v17

    .line 468
    :catchall_b8
    move-exception v0

    :try_start_b9
    iget-object v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_be
    .catchall {:try_start_b9 .. :try_end_be} :catchall_c4

    .line 469
    :try_start_be
    iget-object v0, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 468
    return v16

    .line 469
    :catchall_c4
    move-exception v0

    goto :goto_ca

    :catchall_c6
    move-exception v0

    move/from16 v16, v15

    move-object v15, v4

    :goto_ca
    iget-object v1, v15, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
    :try_end_d0
    .catchall {:try_start_be .. :try_end_d0} :catchall_d0

    .line 470
    :catchall_d0
    move-exception v0

    goto :goto_d5

    :catchall_d2
    move-exception v0

    move/from16 v16, v15

    :goto_d5
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srFailed()V

    return v16

    .line 452
    :cond_d9
    move/from16 v16, v15

    :goto_db
    return v16
.end method

.method public static srRequest(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)J
    .registers 19

    .line 241
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 242
    nop

    .line 243
    const-wide/16 v2, 0x0

    :try_start_7
    const-string v4, "MultiWindow"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v4, :cond_27

    instance-of v4, v1, Lcom/hozonauto/bridge/bean/CarSettingData;

    if-eqz v4, :cond_27

    .line 244
    move-object v0, v1

    check-cast v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    .line 245
    const-string v1, "switchwindow"

    iget-object v4, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    iget-object v6, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    const/4 v5, 0x1

    .line 246
    :cond_25
    move v9, v5

    goto :goto_55

    :cond_27
    const-string v4, "SR"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    instance-of v0, v1, Lcom/hozonauto/bridge/bean/CarMapData;

    if-eqz v0, :cond_54

    .line 247
    move-object v0, v1

    check-cast v0, Lcom/hozonauto/bridge/bean/CarMapData;

    .line 248
    const-string v1, "ACTIVITY_STATE"

    iget-object v4, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v6, v0, Lcom/hozonauto/bridge/bean/CarMapData;->activityState:Ljava/lang/String;

    const/4 v5, 0x2

    move v9, v5

    goto :goto_55

    .line 249
    :cond_45
    const-string v1, "VIEW_STATE"

    iget-object v4, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_54

    iget-object v6, v0, Lcom/hozonauto/bridge/bean/CarMapData;->viewState:Ljava/lang/String;

    const/4 v5, 0x3

    move v9, v5

    goto :goto_55

    .line 251
    :cond_54
    move v9, v5

    :goto_55
    if-nez v9, :cond_58

    return-wide v2

    .line 252
    :cond_58
    invoke-static {v6}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srParam(Ljava/lang/String;)I

    move-result v10

    invoke-static {v6}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srLength(Ljava/lang/String;)I

    move-result v11

    const/4 v13, -0x1

    const-wide/16 v14, 0x0

    const/16 v8, 0x9

    const/4 v12, -0x1

    move-object/from16 v7, p0

    invoke-static/range {v7 .. v15}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srEmit(Ljava/lang/Object;IIIIIIJ)J

    move-result-wide v0
    :try_end_6c
    .catchall {:try_start_7 .. :try_end_6c} :catchall_6d

    return-wide v0

    .line 253
    :catchall_6d
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srFailed()V

    return-wide v2
.end method

.method public static srState(Ljava/lang/Object;ZZZI)V
    .registers 15

    .line 222
    const/4 v0, 0x1

    if-lt p4, v0, :cond_24

    const/4 v0, 0x7

    if-le p4, v0, :cond_7

    goto :goto_24

    .line 223
    :cond_7
    const/4 v0, 0x0

    if-eqz p2, :cond_c

    const/4 p2, 0x2

    goto :goto_d

    :cond_c
    move p2, v0

    :goto_d
    or-int/2addr p1, p2

    .line 224
    if-eqz p3, :cond_11

    const/4 v0, 0x4

    :cond_11
    or-int v6, p1, v0

    .line 223
    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v7, -0x1

    const-wide/16 v8, 0x0

    move-object v1, p0

    move v2, p4

    :try_start_1b
    invoke-static/range {v1 .. v9}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srEmit(Ljava/lang/Object;IIIIIIJ)J
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    .line 225
    goto :goto_23

    :catchall_1f
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srFailed()V

    .line 226
    :goto_23
    return-void

    .line 222
    :cond_24
    :goto_24
    return-void
.end method

.method private static state()Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;
    .registers 2

    .line 21
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    .line 22
    if-eqz v0, :cond_5

    return-object v0

    .line 23
    :cond_5
    const-class v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;

    monitor-enter v0

    .line 24
    :try_start_8
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    .line 25
    if-nez v1, :cond_13

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;-><init>()V

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->state:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    .line 26
    :cond_13
    monitor-exit v0

    .line 27
    return-object v1

    .line 26
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_8 .. :try_end_17} :catchall_15

    throw v1
.end method

.method public static view(Ljava/lang/Object;)V
    .registers 2

    .line 78
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_5

    :cond_4
    const/4 p0, 0x1

    :goto_5
    const/16 v0, 0x17

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    return-void
.end method
