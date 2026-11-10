.class public final Lcom/hozonauto/sr/util/SrRoutingDiagnostics;
.super Ljava/lang/Object;
.source "SrRoutingDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;,
        Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;,
        Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;,
        Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;,
        Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;
    }
.end annotation


# static fields
.field private static final M:J = -0x8000000000000000L

.field private static volatile state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    .registers 10

    .line 16
    invoke-static/range {p0 .. p9}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->open(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    .registers 8

    .line 16
    invoke-static/range {p0 .. p7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Throwable;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 16
    invoke-static {p0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->rethrow(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static bits(F)J
    .registers 3

    .line 219
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public static capture(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;I)V
    .registers 28

    .line 143
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move/from16 v1, p3

    const/4 v7, 0x1

    if-lt v1, v7, :cond_1ea

    const/4 v8, 0x2

    if-gt v1, v8, :cond_1ea

    if-eqz v2, :cond_1ea

    :try_start_e
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    if-eq v3, v4, :cond_1a

    goto/16 :goto_1ea

    .line 144
    :cond_1a
    invoke-static {}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    move-result-object v9

    .line 146
    nop

    .line 147
    const/4 v3, -0x1

    const/4 v10, 0x0

    move v5, v3

    move v4, v10

    :goto_23
    const/16 v11, 0x10

    const/4 v12, 0x0

    if-ge v4, v11, :cond_46

    .line 148
    iget-object v6, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->owners:[Ljava/lang/ref/WeakReference;

    aget-object v6, v6, v4

    if-nez v6, :cond_30

    move-object v6, v12

    goto :goto_3a

    :cond_30
    iget-object v6, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->owners:[Ljava/lang/ref/WeakReference;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 149
    :goto_3a
    if-ne v6, v2, :cond_3e

    move v3, v4

    goto :goto_46

    .line 150
    :cond_3e
    if-nez v6, :cond_43

    if-gez v5, :cond_43

    move v5, v4

    .line 147
    :cond_43
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    .line 152
    :cond_46
    :goto_46
    if-gez v3, :cond_66

    .line 153
    if-gez v5, :cond_50

    iget-object v0, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    .line 154
    :cond_50
    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->owners:[Ljava/lang/ref/WeakReference;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    aput-object v4, v3, v5

    .line 155
    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v3, v3, v5

    iget-object v4, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v4, v4, v5

    aput v10, v4, v7

    aput v10, v3, v10

    goto :goto_67

    .line 152
    :cond_66
    move v5, v3

    .line 157
    :goto_67
    iget v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    if-ge v3, v11, :cond_1d9

    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v3, v3, v5

    add-int/lit8 v4, v1, -0x1

    aget v3, v3, v4

    if-lt v3, v8, :cond_77

    goto/16 :goto_1d9

    .line 160
    :cond_77
    iget v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    add-int/2addr v3, v7

    iput v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v3, v3, v5

    aget v5, v3, v4

    add-int/2addr v5, v7

    aput v5, v3, v4

    .line 161
    if-ne v1, v7, :cond_8e

    instance-of v3, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    if-eqz v3, :cond_8e

    check-cast v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    goto :goto_8f

    :cond_8e
    move-object v0, v12

    .line 162
    :goto_8f
    if-eqz v0, :cond_9b

    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v0, :cond_9b

    move-object v14, v12

    goto :goto_9c

    .line 163
    :cond_9b
    move-object v14, v0

    :goto_9c
    if-nez v14, :cond_a0

    move-object v13, v12

    goto :goto_a3

    :cond_a0
    iget-object v0, v14, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    move-object v13, v0

    .line 164
    :goto_a3
    const-wide/high16 v18, -0x8000000000000000L

    const/16 v20, 0x348

    const/16 v15, 0x11

    const-wide/high16 v16, -0x8000000000000000L

    invoke-static/range {v13 .. v20}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->header(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJI)[J

    move-result-object v3

    .line 165
    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    int-to-long v4, v0

    const/4 v0, 0x4

    aput-wide v4, v3, v0

    const/16 v4, 0xc

    int-to-long v5, v1

    aput-wide v5, v3, v4

    const-wide/16 v4, -0x1

    aput-wide v4, v3, v11

    .line 166
    iget v1, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    int-to-long v4, v1

    const/16 v1, 0x13

    aput-wide v4, v3, v1

    .line 167
    new-instance v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;

    const/16 v1, 0x8

    aget-wide v4, v3, v1

    const-wide/32 v14, 0x1e8480

    add-long/2addr v4, v14

    invoke-direct {v13, v4, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;-><init>(J)V
    :try_end_d4
    .catchall {:try_start_e .. :try_end_d4} :catchall_1df

    .line 168
    nop

    .line 170
    const/16 v14, 0x9

    const/16 v15, 0x18

    move-object/from16 v1, p2

    :try_start_db
    invoke-static {v1, v13, v10}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->find(Landroid/view/View;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;I)Landroid/view/SurfaceView;

    move-result-object v1
    :try_end_df
    .catchall {:try_start_db .. :try_end_df} :catchall_196

    .line 171
    if-nez v1, :cond_f8

    :try_start_e1
    iget v1, v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I
    :try_end_e3
    .catchall {:try_start_e1 .. :try_end_e3} :catchall_ef

    if-eqz v1, :cond_e6

    const/4 v0, 0x5

    :cond_e6
    move v7, v0

    move/from16 v16, v10

    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_195

    .line 192
    :catchall_ef
    move-exception v0

    move/from16 v16, v10

    :goto_f2
    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_19e

    .line 173
    :cond_f8
    :try_start_f8
    new-array v0, v15, [Landroid/view/View;

    .line 174
    new-array v5, v14, [F

    new-array v6, v8, [I
    :try_end_fe
    .catchall {:try_start_f8 .. :try_end_fe} :catchall_196

    .line 175
    move v4, v10

    move/from16 v16, v4

    .line 176
    :goto_101
    if-eqz v1, :cond_18f

    .line 177
    if-ne v4, v15, :cond_10d

    move v10, v4

    move v7, v8

    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_195

    .line 178
    :cond_10d
    :try_start_10d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v17

    move/from16 v20, v11

    iget-wide v10, v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->deadline:J
    :try_end_115
    .catchall {:try_start_10d .. :try_end_115} :catchall_188

    cmp-long v10, v17, v10

    if-ltz v10, :cond_121

    const/4 v7, 0x3

    move v10, v4

    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_195

    .line 179
    :cond_121
    nop

    .line 180
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_124
    if-ge v10, v4, :cond_132

    :try_start_126
    aget-object v7, v0, v10
    :try_end_128
    .catchall {:try_start_126 .. :try_end_128} :catchall_12f

    if-ne v7, v1, :cond_12b

    const/4 v11, 0x1

    :cond_12b
    add-int/lit8 v10, v10, 0x1

    const/4 v7, 0x1

    goto :goto_124

    .line 192
    :catchall_12f
    move-exception v0

    move v10, v4

    goto :goto_f2

    .line 181
    :cond_132
    if-eqz v11, :cond_13c

    const/4 v7, 0x7

    move v10, v4

    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_195

    .line 182
    :cond_13c
    mul-int/lit8 v7, v4, 0x22

    add-int/2addr v7, v15

    .line 183
    add-int/lit8 v10, v7, 0x20

    const-wide/16 v21, 0x0

    :try_start_143
    aput-wide v21, v3, v10

    add-int/lit8 v10, v7, 0x21

    aput-wide v21, v3, v10
    :try_end_149
    .catchall {:try_start_143 .. :try_end_149} :catchall_188

    .line 184
    add-int/lit8 v10, v4, 0x1

    :try_start_14b
    aput-object v1, v0, v4
    :try_end_14d
    .catchall {:try_start_14b .. :try_end_14d} :catchall_185

    .line 185
    if-ne v1, v2, :cond_159

    add-int/lit8 v4, v10, -0x1

    move/from16 p0, v14

    move/from16 p3, v15

    int-to-long v14, v4

    :try_start_156
    aput-wide v14, v3, v20

    goto :goto_15d

    :cond_159
    move/from16 p0, v14

    move/from16 p3, v15

    .line 186
    :goto_15d
    move-object v4, v0

    move-object v0, v1

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 187
    move/from16 v23, v7

    move-object v7, v4

    move/from16 v4, v23

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->node(Landroid/view/View;Landroid/view/ViewParent;Landroid/view/View;[JI[F[I)V

    .line 188
    add-int/lit8 v16, v16, 0x1

    .line 189
    instance-of v0, v1, Landroid/view/View;

    if-eqz v0, :cond_174

    check-cast v1, Landroid/view/View;
    :try_end_173
    .catchall {:try_start_156 .. :try_end_173} :catchall_183

    goto :goto_175

    :cond_174
    move-object v1, v12

    .line 190
    :goto_175
    move/from16 v14, p0

    move-object/from16 v2, p1

    move/from16 v15, p3

    move-object v0, v7

    move v4, v10

    move/from16 v11, v20

    const/4 v7, 0x1

    const/4 v10, 0x0

    goto/16 :goto_101

    .line 192
    :catchall_183
    move-exception v0

    goto :goto_19e

    :catchall_185
    move-exception v0

    goto/16 :goto_f2

    :catchall_188
    move-exception v0

    move/from16 p0, v14

    move/from16 p3, v15

    move v10, v4

    goto :goto_19e

    .line 176
    :cond_18f
    move/from16 p0, v14

    move/from16 p3, v15

    move v10, v4

    const/4 v7, 0x1

    .line 192
    :goto_195
    goto :goto_1a4

    :catchall_196
    move-exception v0

    move/from16 p0, v14

    move/from16 p3, v15

    const/4 v10, 0x0

    const/16 v16, 0x0

    :goto_19e
    :try_start_19e
    iget-object v0, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureFailed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v7, 0x6

    :goto_1a4
    move/from16 v0, v16

    .line 193
    const/16 v1, 0xd

    int-to-long v4, v10

    aput-wide v4, v3, v1

    const/16 v1, 0xe

    int-to-long v4, v0

    aput-wide v4, v3, v1

    const/16 v0, 0xf

    int-to-long v1, v7

    aput-wide v1, v3, v0

    .line 194
    iget v0, v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    int-to-long v0, v0

    const/16 v2, 0x11

    aput-wide v0, v3, v2

    iget v0, v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    int-to-long v0, v0

    const/16 v2, 0x12

    aput-wide v0, v3, v2

    .line 195
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    aput-wide v0, v3, p0

    .line 196
    mul-int/lit8 v10, v10, 0x22

    add-int/lit8 v10, v10, 0x18

    invoke-static {v3, v10}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    invoke-static {v9}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->losses(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;)[J

    move-result-object v1

    invoke-static {v8, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srObservationCommit(I[J[J)V

    .line 199
    goto :goto_1e9

    .line 158
    :cond_1d9
    :goto_1d9
    iget-object v0, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_1de
    .catchall {:try_start_19e .. :try_end_1de} :catchall_1df

    return-void

    .line 197
    :catchall_1df
    move-exception v0

    .line 198
    sget-object v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-eqz v0, :cond_1e9

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureFailed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 200
    :cond_1e9
    :goto_1e9
    return-void

    .line 143
    :cond_1ea
    :goto_1ea
    return-void
.end method

.method public static dispatched(Ljava/lang/Runnable;I)V
    .registers 10

    .line 55
    :try_start_0
    instance-of v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;

    if-nez v0, :cond_5

    return-void

    .line 56
    :cond_5
    check-cast p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;

    .line 58
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->s:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    iget-object v1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    if-nez p1, :cond_f

    const/4 p0, 0x2

    goto :goto_10

    :cond_f
    const/4 p0, 0x3

    :goto_10
    move v3, p0

    int-to-long v4, p1

    const-wide/high16 v6, -0x8000000000000000L

    const/4 v2, 0x0

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    goto :goto_1a

    .line 59
    :catchall_19
    move-exception v0

    :goto_1a
    nop

    .line 60
    return-void
.end method

.method private static emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    .registers 17

    .line 131
    if-nez p1, :cond_3

    return-void

    .line 132
    :cond_3
    :try_start_3
    iget-object v0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->events:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0x20

    invoke-static {v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I

    move-result v0

    .line 133
    if-nez v0, :cond_13

    iget-object p1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->eventDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    .line 134
    :cond_13
    const/16 v8, 0x18

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    move-wide v6, p6

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->header(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJI)[J

    move-result-object p1

    .line 135
    const/16 p2, 0x15

    int-to-long p3, v0

    aput-wide p3, p1, p2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide p2

    const/16 p4, 0x9

    aput-wide p2, p1, p4

    .line 136
    invoke-static {p0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->losses(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;)[J

    move-result-object p2

    const/4 p3, 0x1

    invoke-static {p3, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srObservationCommit(I[J[J)V
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_34

    .line 137
    goto :goto_3a

    :catchall_34
    move-exception v0

    iget-object p0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->eventDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 138
    :goto_3a
    return-void
.end method

.method public static enter(Ljava/lang/Object;III)Ljava/lang/Object;
    .registers 16

    .line 63
    const/4 v0, 0x4

    const/4 v1, 0x0

    if-lt p1, v0, :cond_41

    const/4 v0, 0x7

    if-le p1, v0, :cond_8

    goto :goto_41

    .line 64
    :cond_8
    :try_start_8
    invoke-static {}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    move-result-object v2

    iget-object v0, v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 65
    const-wide/high16 v3, -0x8000000000000000L

    const/4 v5, 0x6

    if-lt p1, v5, :cond_1b

    move-wide v8, v3

    goto :goto_1d

    :cond_1b
    int-to-long v6, p2

    move-wide v8, v6

    :goto_1d
    if-lt p1, v5, :cond_20

    goto :goto_21

    :cond_20
    int-to-long v3, p3

    :goto_21
    move-wide v10, v3

    .line 66
    if-nez v0, :cond_2d

    move-object v3, p0

    move v4, p1

    move-wide v5, v8

    move-wide v7, v10

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->request(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Object;IJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    move-result-object p0

    goto :goto_33

    :cond_2d
    move-object v3, p0

    move v4, p1

    move-wide v5, v8

    move-wide v7, v10

    iget-object p0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    .line 67
    :goto_33
    move-wide v10, v7

    const/4 v7, 0x7

    move-wide v8, v5

    move-object v5, v3

    move v6, v4

    move-object v3, p0

    move-object v4, v0

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->open(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    move-result-object p0
    :try_end_3e
    .catchall {:try_start_8 .. :try_end_3e} :catchall_3f

    return-object p0

    .line 68
    :catchall_3f
    move-exception v0

    return-object v1

    .line 63
    :cond_41
    :goto_41
    return-object v1
.end method

.method public static exit(Ljava/lang/Object;I)V
    .registers 11

    .line 86
    :try_start_0
    instance-of v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    if-nez v0, :cond_5

    return-void

    .line 87
    :cond_5
    sget-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-nez v1, :cond_a

    return-void

    .line 88
    :cond_a
    move-object v3, p0

    check-cast v3, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_2f

    .line 90
    :try_start_d
    iget-object p0, v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v3, :cond_25

    .line 91
    iget-object v2, v3, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    if-gez p1, :cond_1c

    const/16 p0, 0x9

    goto :goto_1e

    :cond_1c
    const/16 p0, 0x8

    :goto_1e
    move v4, p0

    int-to-long v5, p1

    const-wide/high16 v7, -0x8000000000000000L

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    :try_end_25
    .catchall {:try_start_d .. :try_end_25} :catchall_29

    .line 92
    :cond_25
    :try_start_25
    invoke-static {v1, v3}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->restore(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;)V

    goto :goto_30

    :catchall_29
    move-exception v0

    move-object p0, v0

    invoke-static {v1, v3}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->restore(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;)V

    throw p0
    :try_end_2f
    .catchall {:try_start_25 .. :try_end_2f} :catchall_2f

    .line 93
    :catchall_2f
    move-exception v0

    :goto_30
    nop

    .line 94
    return-void
.end method

.method private static find(Landroid/view/View;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;I)Landroid/view/SurfaceView;
    .registers 11

    .line 202
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 203
    :cond_4
    const/16 v1, 0x8

    if-le p2, v1, :cond_f

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x2

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    return-object v0

    .line 204
    :cond_f
    iget v1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    const/16 v2, 0x40

    if-lt v1, v2, :cond_1c

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    return-object v0

    .line 205
    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    iget-wide v5, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->deadline:J

    cmp-long v1, v3, v5

    if-ltz v1, :cond_2d

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x4

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    return-object v0

    .line 206
    :cond_2d
    iget v1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    .line 207
    instance-of v1, p0, Landroid/view/SurfaceView;

    if-eqz v1, :cond_3a

    check-cast p0, Landroid/view/SurfaceView;

    return-object p0

    .line 208
    :cond_3a
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_73

    .line 209
    check-cast p0, Landroid/view/ViewGroup;

    .line 210
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v3, 0x0

    :goto_45
    if-ge v3, v1, :cond_73

    .line 211
    iget v4, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    if-lt v4, v2, :cond_52

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    goto :goto_73

    .line 212
    :cond_52
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v4

    iget-wide v6, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->deadline:J

    cmp-long v4, v4, v6

    if-ltz v4, :cond_63

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x4

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    goto :goto_73

    .line 213
    :cond_63
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    add-int/lit8 v5, p2, 0x1

    invoke-static {v4, p1, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->find(Landroid/view/View;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;I)Landroid/view/SurfaceView;

    move-result-object v4

    .line 214
    if-eqz v4, :cond_70

    return-object v4

    .line 210
    :cond_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_45

    .line 217
    :cond_73
    :goto_73
    return-object v0
.end method

.method private static header(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJI)[J
    .registers 16

    .line 116
    new-array p7, p7, [J

    const-wide/high16 v0, -0x8000000000000000L

    invoke-static {p7, v0, v1}, Ljava/util/Arrays;->fill([JJ)V

    .line 117
    const-wide/16 v2, 0x0

    if-nez p0, :cond_d

    move-wide v4, v2

    goto :goto_10

    :cond_d
    iget v4, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->id:I

    int-to-long v4, v4

    :goto_10
    const/4 v6, 0x0

    aput-wide v4, p7, v6

    if-nez p1, :cond_17

    move-wide v4, v2

    goto :goto_1a

    :cond_17
    iget v4, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->call:I

    int-to-long v4, v4

    :goto_1a
    const/4 v7, 0x1

    aput-wide v4, p7, v7

    .line 118
    if-nez p1, :cond_26

    if-nez p0, :cond_22

    goto :goto_24

    :cond_22
    iget v6, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->source:I

    :goto_24
    int-to-long v4, v6

    goto :goto_29

    :cond_26
    iget v4, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->source:I

    int-to-long v4, v4

    :goto_29
    const/4 v6, 0x2

    aput-wide v4, p7, v6

    .line 119
    const/4 v4, 0x3

    int-to-long v5, p2

    aput-wide v5, p7, v4

    if-nez p1, :cond_38

    if-nez p0, :cond_35

    goto :goto_3b

    :cond_35
    iget p2, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->owner:I

    goto :goto_3a

    :cond_38
    iget p2, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->owner:I

    :goto_3a
    int-to-long v0, p2

    :goto_3b
    const/4 p2, 0x4

    aput-wide v0, p7, p2

    .line 120
    const/4 p2, 0x5

    aput-wide p3, p7, p2

    const/4 p2, 0x6

    aput-wide p5, p7, p2

    if-nez p1, :cond_48

    move-wide p1, v2

    goto :goto_4b

    :cond_48
    iget p1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->depth:I

    int-to-long p1, p1

    :goto_4b
    const/4 p3, 0x7

    aput-wide p1, p7, p3

    .line 121
    const/16 p1, 0x8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide p2

    aput-wide p2, p7, p1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getId()J

    move-result-wide p1

    const/16 p3, 0xa

    aput-wide p1, p7, p3

    .line 122
    if-nez p0, :cond_66

    move-wide p1, v2

    goto :goto_69

    :cond_66
    iget p1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->source:I

    int-to-long p1, p1

    :goto_69
    const/16 p3, 0xb

    aput-wide p1, p7, p3

    if-nez p0, :cond_70

    goto :goto_72

    :cond_70
    const-wide/16 v2, 0x1

    :goto_72
    const/16 p0, 0x14

    aput-wide v2, p7, p0

    .line 123
    return-object p7
.end method

.method private static losses(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;)[J
    .registers 12

    .line 126
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->requestDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iget-object v2, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->eventDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    iget-object v4, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->scopeDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    iget-object v6, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureDropped:Ljava/util/concurrent/atomic/AtomicLong;

    .line 127
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    iget-object p0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureFailed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v8

    const/4 p0, 0x5

    new-array p0, p0, [J

    const/4 v10, 0x0

    aput-wide v0, p0, v10

    const/4 v0, 0x1

    aput-wide v2, p0, v0

    const/4 v0, 0x2

    aput-wide v4, p0, v0

    const/4 v0, 0x3

    aput-wide v6, p0, v0

    const/4 v0, 0x4

    aput-wide v8, p0, v0

    .line 126
    return-object p0
.end method

.method private static node(Landroid/view/View;Landroid/view/ViewParent;Landroid/view/View;[JI[F[I)V
    .registers 16

    .line 225
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x0

    invoke-static {p3, p4, v2, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    int-to-long v0, v0

    const/4 v3, 0x1

    invoke-static {p3, p4, v3, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 226
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    int-to-long v0, v0

    const/4 v4, 0x2

    invoke-static {p3, p4, v4, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 227
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_2d

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    int-to-long v0, p1

    goto :goto_2f

    :cond_2d
    const-wide/high16 v0, -0x8000000000000000L

    :goto_2f
    const/4 p1, 0x3

    invoke-static {p3, p4, p1, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 228
    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result p1

    int-to-long v0, p1

    const/4 p1, 0x4

    invoke-static {p3, p4, p1, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result p1

    int-to-long v0, p1

    const/4 p1, 0x5

    invoke-static {p3, p4, p1, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result p1

    int-to-long v0, p1

    const/4 p1, 0x6

    invoke-static {p3, p4, p1, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result p1

    int-to-long v0, p1

    const/4 p1, 0x7

    invoke-static {p3, p4, p1, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 229
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result p1

    int-to-long v0, p1

    const/16 p1, 0x8

    invoke-static {p3, p4, p1, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p1

    int-to-long v0, p1

    const/16 p1, 0x9

    invoke-static {p3, p4, p1, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 230
    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    const/16 v4, 0xa

    invoke-static {p3, p4, v4, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    const/16 v4, 0xb

    invoke-static {p3, p4, v4, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 231
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    const/16 v4, 0xc

    invoke-static {p3, p4, v4, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    const/16 v4, 0xd

    invoke-static {p3, p4, v4, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 232
    invoke-virtual {p0}, Landroid/view/View;->getRotation()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    const/16 v4, 0xe

    invoke-static {p3, p4, v4, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    const/16 v4, 0xf

    invoke-static {p3, p4, v4, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 233
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    int-to-long v0, v0

    const/16 v4, 0x10

    invoke-static {p3, p4, v4, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1

    if-eqz v0, :cond_cf

    move-wide v0, v6

    goto :goto_d0

    :cond_cf
    move-wide v0, v4

    :goto_d0
    const/16 v8, 0x11

    invoke-static {p3, p4, v8, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 234
    invoke-virtual {p0}, Landroid/view/View;->isLayoutRequested()Z

    move-result v0

    if-eqz v0, :cond_dd

    move-wide v0, v6

    goto :goto_de

    :cond_dd
    move-wide v0, v4

    :goto_de
    const/16 v8, 0x12

    invoke-static {p3, p4, v8, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    if-ne p0, p2, :cond_e6

    move-wide v4, v6

    :cond_e6
    const/16 p2, 0x13

    invoke-static {p3, p4, p2, v4, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 235
    invoke-virtual {p0}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p2

    invoke-virtual {p2, p5}, Landroid/graphics/Matrix;->getValues([F)V

    .line 236
    move p2, v2

    :goto_f3
    if-ge p2, p1, :cond_103

    add-int/lit8 v0, p2, 0x14

    aget v1, p5, p2

    invoke-static {v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v4

    invoke-static {p3, p4, v0, v4, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_f3

    .line 237
    :cond_103
    invoke-virtual {p0, p6}, Landroid/view/View;->getLocationInWindow([I)V

    aget p1, p6, v2

    int-to-long p1, p1

    const/16 p5, 0x1d

    invoke-static {p3, p4, p5, p1, p2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    aget p1, p6, v3

    int-to-long p1, p1

    const/16 p5, 0x1e

    invoke-static {p3, p4, p5, p1, p2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 238
    invoke-virtual {p0}, Landroid/view/View;->getWindowVisibility()I

    move-result p0

    int-to-long p0, p0

    const/16 p2, 0x1f

    invoke-static {p3, p4, p2, p0, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    add-int/lit8 p4, p4, 0x21

    aput-wide v6, p3, p4

    .line 239
    return-void
.end method

.method private static open(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    .registers 18

    .line 72
    const/4 v2, 0x0

    if-nez p1, :cond_4

    return-object v2

    .line 73
    :cond_4
    const/4 v4, 0x1

    if-nez p2, :cond_8

    goto :goto_b

    :cond_8
    iget v5, p2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->depth:I

    add-int/2addr v4, v5

    :goto_b
    move v7, v4

    .line 74
    const/16 v4, 0x8

    if-le v7, v4, :cond_16

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->scopeDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-object v2

    .line 75
    :cond_16
    iget-object v4, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->calls:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v5, 0x10

    invoke-static {v4, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I

    move-result v6

    .line 76
    if-nez v6, :cond_26

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->scopeDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-object v2

    .line 77
    :cond_26
    new-instance v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 78
    if-nez p3, :cond_2d

    iget v4, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->owner:I

    goto :goto_31

    :cond_2d
    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    :goto_31
    move v5, v4

    move-object v3, p2

    move v4, p4

    move-object v1, v2

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;-><init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IIII)V

    .line 80
    move-object v0, p0

    move v3, p5

    move-wide v4, p6

    move-wide/from16 v6, p8

    move-object v2, v1

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V

    .line 81
    move-object v1, v2

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 82
    return-object v1
.end method

.method public static page(Ljava/lang/Object;II)V
    .registers 12

    .line 101
    :try_start_0
    instance-of v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    if-eqz v0, :cond_27

    const/16 v0, 0xa

    if-lt p1, v0, :cond_27

    const/16 v0, 0xc

    if-le p1, v0, :cond_d

    goto :goto_27

    .line 102
    :cond_d
    sget-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-nez v1, :cond_12

    return-void

    .line 103
    :cond_12
    move-object v3, p0

    check-cast v3, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 104
    iget-object p0, v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v3, :cond_29

    iget-object v2, v3, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    int-to-long v5, p2

    const-wide/high16 v7, -0x8000000000000000L

    move v4, p1

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_28

    goto :goto_29

    .line 101
    :cond_27
    :goto_27
    return-void

    .line 105
    :catchall_28
    move-exception v0

    :cond_29
    :goto_29
    nop

    .line 106
    return-void
.end method

.method public static point(II)V
    .registers 10

    .line 109
    :try_start_0
    sget-object v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-nez v0, :cond_5

    return-void

    .line 110
    :cond_5
    iget-object v1, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 111
    if-eqz v2, :cond_23

    iget-object v1, v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    int-to-long v4, p0

    .line 112
    const/16 v3, 0x64

    if-lt p0, v3, :cond_1a

    const-wide/high16 p0, -0x8000000000000000L

    goto :goto_1b

    :cond_1a
    int-to-long p0, p1

    :goto_1b
    move-wide v6, p0

    .line 111
    const/16 v3, 0xf

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    goto :goto_23

    .line 113
    :catchall_22
    move-exception v0

    :cond_23
    :goto_23
    nop

    .line 114
    return-void
.end method

.method private static put([JIIJ)V
    .registers 7

    .line 221
    add-int v0, p1, p2

    aput-wide p3, p0, v0

    add-int/lit8 p1, p1, 0x20

    aget-wide p3, p0, p1

    const-wide/16 v0, 0x1

    shl-long/2addr v0, p2

    or-long p2, p3, v0

    aput-wide p2, p0, p1

    .line 222
    return-void
.end method

.method private static request(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Object;IJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;
    .registers 15

    .line 37
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->requests:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0x80

    invoke-static {v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I

    move-result v0

    .line 38
    if-nez v0, :cond_11

    iget-object p0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->requestDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 p0, 0x0

    return-object p0

    .line 39
    :cond_11
    new-instance v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-direct {v1, v0, p2, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;-><init>(III)V

    .line 40
    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v0, p0

    move-wide v4, p3

    move-wide v6, p5

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V

    .line 41
    return-object v1
.end method

.method private static restore(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;)V
    .registers 3

    .line 96
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_9

    return-void

    .line 97
    :cond_9
    iget-object v0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->previous:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    iget-object p0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    if-nez v0, :cond_13

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_18

    :cond_13
    iget-object p1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->previous:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 98
    :goto_18
    return-void
.end method

.method private static rethrow(Ljava/lang/Throwable;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Throwable;",
            ">(",
            "Ljava/lang/Throwable;",
            ")V^TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 269
    throw p0
.end method

.method private static state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;
    .registers 3

    .line 21
    sget-object v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    .line 22
    if-eqz v0, :cond_5

    return-object v0

    .line 23
    :cond_5
    const-class v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;

    monitor-enter v0

    .line 24
    :try_start_8
    sget-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    .line 25
    if-nez v1, :cond_14

    new-instance v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;-><init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$1;)V

    sput-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    .line 26
    :cond_14
    monitor-exit v0

    .line 27
    return-object v1

    .line 26
    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_16

    throw v1
.end method

.method private static ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I
    .registers 4

    .line 31
    nop

    :goto_1
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 32
    if-lt v0, p1, :cond_9

    const/4 p0, 0x0

    return p0

    .line 33
    :cond_9
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v0

    if-eqz v0, :cond_12

    return v1

    .line 34
    :cond_12
    goto :goto_1
.end method

.method public static wrap(Ljava/lang/Runnable;Ljava/lang/Object;III)Ljava/lang/Runnable;
    .registers 13

    .line 45
    if-eqz p0, :cond_24

    const/4 v0, 0x1

    if-lt p2, v0, :cond_24

    const/4 v0, 0x3

    if-le p2, v0, :cond_9

    goto :goto_24

    .line 46
    :cond_9
    :try_start_9
    invoke-static {}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    move-result-object v1

    .line 47
    int-to-long v4, p3

    const/4 p3, 0x2

    if-ne p2, p3, :cond_13

    int-to-long p3, p4

    goto :goto_15

    :cond_13
    const-wide/high16 p3, -0x8000000000000000L

    :goto_15
    move-wide v6, p3

    move-object v2, p1

    move v3, p2

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->request(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Object;IJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    move-result-object p1

    .line 50
    new-instance p2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;

    invoke-direct {p2, v1, p0, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;-><init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Runnable;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;)V
    :try_end_21
    .catchall {:try_start_9 .. :try_end_21} :catchall_22

    return-object p2

    .line 51
    :catchall_22
    move-exception v0

    return-object p0

    .line 45
    :cond_24
    :goto_24
    return-object p0
.end method
