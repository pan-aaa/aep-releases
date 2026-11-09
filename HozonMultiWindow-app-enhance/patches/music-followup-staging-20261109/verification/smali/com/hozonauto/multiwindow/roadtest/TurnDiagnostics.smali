.class public final Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;
.super Ljava/lang/Object;
.source "TurnDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;,
        Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;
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
