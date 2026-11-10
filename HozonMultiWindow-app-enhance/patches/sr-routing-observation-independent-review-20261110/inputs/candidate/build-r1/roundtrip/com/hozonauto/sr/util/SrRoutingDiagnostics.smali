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

.method static synthetic access$100(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIII)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    .registers 8

    .line 16
    invoke-static/range {p0 .. p7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->open(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIII)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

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

    .line 212
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public static capture(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;I)V
    .registers 26

    .line 137
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move/from16 v1, p3

    const/4 v7, 0x1

    if-lt v1, v7, :cond_1e7

    const/4 v8, 0x2

    if-gt v1, v8, :cond_1e7

    if-eqz v2, :cond_1e7

    :try_start_e
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    if-eq v3, v4, :cond_1a

    goto/16 :goto_1e7

    .line 138
    :cond_1a
    invoke-static {}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    move-result-object v9

    .line 140
    nop

    .line 141
    const/4 v3, -0x1

    const/4 v10, 0x0

    move v5, v3

    move v4, v10

    :goto_23
    const/16 v11, 0x10

    if-ge v4, v11, :cond_45

    .line 142
    iget-object v6, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->owners:[Ljava/lang/ref/WeakReference;

    aget-object v6, v6, v4

    if-nez v6, :cond_2f

    const/4 v6, 0x0

    goto :goto_39

    :cond_2f
    iget-object v6, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->owners:[Ljava/lang/ref/WeakReference;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 143
    :goto_39
    if-ne v6, v2, :cond_3d

    move v3, v4

    goto :goto_45

    .line 144
    :cond_3d
    if-nez v6, :cond_42

    if-gez v5, :cond_42

    move v5, v4

    .line 141
    :cond_42
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    .line 146
    :cond_45
    :goto_45
    if-gez v3, :cond_65

    .line 147
    if-gez v5, :cond_4f

    iget-object v0, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    .line 148
    :cond_4f
    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->owners:[Ljava/lang/ref/WeakReference;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    aput-object v4, v3, v5

    .line 149
    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v3, v3, v5

    iget-object v4, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v4, v4, v5

    aput v10, v4, v7

    aput v10, v3, v10

    goto :goto_66

    .line 146
    :cond_65
    move v5, v3

    .line 151
    :goto_66
    iget v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    if-ge v3, v11, :cond_1d6

    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v3, v3, v5

    add-int/lit8 v4, v1, -0x1

    aget v3, v3, v4

    if-lt v3, v8, :cond_76

    goto/16 :goto_1d6

    .line 154
    :cond_76
    iget v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    add-int/2addr v3, v7

    iput v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v3, v3, v5

    aget v5, v3, v4

    add-int/2addr v5, v7

    aput v5, v3, v4

    .line 155
    if-ne v1, v7, :cond_8d

    instance-of v3, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    if-eqz v3, :cond_8d

    check-cast v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    goto :goto_8e

    :cond_8d
    const/4 v0, 0x0

    .line 156
    :goto_8e
    if-eqz v0, :cond_9a

    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v0, :cond_9a

    const/4 v14, 0x0

    goto :goto_9b

    .line 157
    :cond_9a
    move-object v14, v0

    :goto_9b
    if-nez v14, :cond_9f

    const/4 v13, 0x0

    goto :goto_a2

    :cond_9f
    iget-object v0, v14, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    move-object v13, v0

    .line 158
    :goto_a2
    const-wide/high16 v18, -0x8000000000000000L

    const/16 v20, 0x318

    const/16 v15, 0x11

    const-wide/high16 v16, -0x8000000000000000L

    invoke-static/range {v13 .. v20}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->header(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJI)[J

    move-result-object v3

    .line 159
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

    .line 160
    iget v1, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    int-to-long v4, v1

    const/16 v1, 0x13

    aput-wide v4, v3, v1

    .line 161
    new-instance v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;

    const/16 v1, 0x8

    aget-wide v4, v3, v1

    const-wide/32 v14, 0x1e8480

    add-long/2addr v4, v14

    invoke-direct {v13, v4, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;-><init>(J)V
    :try_end_d3
    .catchall {:try_start_e .. :try_end_d3} :catchall_1dc

    .line 162
    nop

    .line 164
    const/16 v14, 0x9

    const/16 v15, 0x18

    move-object/from16 v1, p2

    :try_start_da
    invoke-static {v1, v13, v10}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->find(Landroid/view/View;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;I)Landroid/view/SurfaceView;

    move-result-object v1
    :try_end_de
    .catchall {:try_start_da .. :try_end_de} :catchall_191

    .line 165
    if-nez v1, :cond_f5

    :try_start_e0
    iget v1, v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I
    :try_end_e2
    .catchall {:try_start_e0 .. :try_end_e2} :catchall_ed

    if-eqz v1, :cond_e5

    const/4 v0, 0x5

    :cond_e5
    move v7, v0

    move v0, v10

    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_190

    .line 185
    :catchall_ed
    move-exception v0

    move v7, v10

    :goto_ef
    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_198

    .line 167
    :cond_f5
    :try_start_f5
    new-array v0, v15, [Landroid/view/View;

    .line 168
    new-array v5, v14, [F

    new-array v6, v8, [I
    :try_end_fb
    .catchall {:try_start_f5 .. :try_end_fb} :catchall_191

    .line 169
    move v4, v10

    move v7, v4

    .line 170
    :goto_fd
    if-eqz v1, :cond_189

    .line 171
    if-ne v4, v15, :cond_10a

    move v10, v4

    move v0, v7

    move v7, v8

    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_190

    .line 172
    :cond_10a
    :try_start_10a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v17

    move/from16 v20, v11

    iget-wide v10, v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->deadline:J
    :try_end_112
    .catchall {:try_start_10a .. :try_end_112} :catchall_182

    cmp-long v10, v17, v10

    if-ltz v10, :cond_123

    const/4 v0, 0x3

    move/from16 p0, v7

    move v7, v0

    move/from16 v0, p0

    move v10, v4

    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_190

    .line 173
    :cond_123
    nop

    .line 174
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_126
    if-ge v10, v4, :cond_133

    :try_start_128
    aget-object v12, v0, v10
    :try_end_12a
    .catchall {:try_start_128 .. :try_end_12a} :catchall_130

    if-ne v12, v1, :cond_12d

    const/4 v11, 0x1

    :cond_12d
    add-int/lit8 v10, v10, 0x1

    goto :goto_126

    .line 185
    :catchall_130
    move-exception v0

    move v10, v4

    goto :goto_ef

    .line 175
    :cond_133
    if-eqz v11, :cond_142

    const/4 v0, 0x7

    move/from16 p0, v7

    move v7, v0

    move/from16 v0, p0

    move v10, v4

    move/from16 p0, v14

    move/from16 p3, v15

    goto/16 :goto_190

    .line 176
    :cond_142
    mul-int/lit8 v10, v4, 0x20

    add-int/2addr v10, v15

    .line 177
    add-int/lit8 v11, v4, 0x1

    :try_start_147
    aput-object v1, v0, v4

    .line 178
    move-object v4, v0

    move-object v0, v1

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 179
    move/from16 v21, v10

    move-object v10, v4

    move/from16 v4, v21

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->node(Landroid/view/View;Landroid/view/ViewParent;Landroid/view/View;[JI[F[I)V
    :try_end_157
    .catchall {:try_start_147 .. :try_end_157} :catchall_17b

    .line 180
    if-ne v0, v2, :cond_161

    move/from16 p0, v14

    move/from16 p3, v15

    int-to-long v14, v7

    :try_start_15e
    aput-wide v14, v3, v20

    goto :goto_165

    :cond_161
    move/from16 p0, v14

    move/from16 p3, v15

    .line 181
    :goto_165
    add-int/lit8 v7, v7, 0x1

    .line 182
    instance-of v0, v1, Landroid/view/View;

    if-eqz v0, :cond_16e

    check-cast v1, Landroid/view/View;
    :try_end_16d
    .catchall {:try_start_15e .. :try_end_16d} :catchall_179

    goto :goto_16f

    :cond_16e
    const/4 v1, 0x0

    .line 183
    :goto_16f
    move/from16 v14, p0

    move/from16 v15, p3

    move-object v0, v10

    move v4, v11

    move/from16 v11, v20

    const/4 v10, 0x0

    goto :goto_fd

    .line 185
    :catchall_179
    move-exception v0

    goto :goto_180

    :catchall_17b
    move-exception v0

    move/from16 p0, v14

    move/from16 p3, v15

    :goto_180
    move v10, v11

    goto :goto_198

    :catchall_182
    move-exception v0

    move/from16 p0, v14

    move/from16 p3, v15

    move v10, v4

    goto :goto_198

    .line 170
    :cond_189
    move/from16 p0, v14

    move/from16 p3, v15

    move v10, v4

    move v0, v7

    const/4 v7, 0x1

    .line 185
    :goto_190
    goto :goto_1a3

    :catchall_191
    move-exception v0

    move/from16 p0, v14

    move/from16 p3, v15

    const/4 v7, 0x0

    const/4 v10, 0x0

    :goto_198
    :try_start_198
    iget-object v0, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureFailed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v0, 0x6

    move/from16 v21, v7

    move v7, v0

    move/from16 v0, v21

    .line 186
    :goto_1a3
    const/16 v1, 0xd

    int-to-long v4, v10

    aput-wide v4, v3, v1

    const/16 v1, 0xe

    int-to-long v4, v0

    aput-wide v4, v3, v1

    const/16 v0, 0xf

    int-to-long v1, v7

    aput-wide v1, v3, v0

    .line 187
    iget v0, v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    int-to-long v0, v0

    const/16 v2, 0x11

    aput-wide v0, v3, v2

    iget v0, v13, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    int-to-long v0, v0

    const/16 v2, 0x12

    aput-wide v0, v3, v2

    .line 188
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    aput-wide v0, v3, p0

    .line 189
    mul-int/lit8 v10, v10, 0x20

    add-int/lit8 v10, v10, 0x18

    invoke-static {v3, v10}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    invoke-static {v9}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->losses(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;)[J

    move-result-object v1

    invoke-static {v8, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srObservationCommit(I[J[J)V

    .line 192
    goto :goto_1e6

    .line 152
    :cond_1d6
    :goto_1d6
    iget-object v0, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_1db
    .catchall {:try_start_198 .. :try_end_1db} :catchall_1dc

    return-void

    .line 190
    :catchall_1dc
    move-exception v0

    .line 191
    sget-object v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-eqz v0, :cond_1e6

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureFailed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 193
    :cond_1e6
    :goto_1e6
    return-void

    .line 137
    :cond_1e7
    :goto_1e7
    return-void
.end method

.method public static dispatched(Ljava/lang/Runnable;I)V
    .registers 10

    .line 53
    :try_start_0
    instance-of v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;

    if-nez v0, :cond_5

    return-void

    .line 54
    :cond_5
    check-cast p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;

    .line 56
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

    .line 57
    :catchall_19
    move-exception v0

    :goto_1a
    nop

    .line 58
    return-void
.end method

.method private static emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    .registers 17

    .line 126
    :try_start_0
    iget-object v0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->events:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0x20

    invoke-static {v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I

    move-result v0

    .line 127
    if-nez v0, :cond_10

    iget-object p1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->eventDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    .line 128
    :cond_10
    const/16 v8, 0x18

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    move-wide v6, p6

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->header(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJI)[J

    move-result-object p1

    .line 129
    const/16 p2, 0x15

    int-to-long p3, v0

    aput-wide p3, p1, p2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide p2

    const/16 p4, 0x9

    aput-wide p2, p1, p4

    .line 130
    invoke-static {p0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->losses(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;)[J

    move-result-object p2

    const/4 p3, 0x1

    invoke-static {p3, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srObservationCommit(I[J[J)V
    :try_end_30
    .catchall {:try_start_0 .. :try_end_30} :catchall_31

    .line 131
    goto :goto_37

    :catchall_31
    move-exception v0

    iget-object p0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->eventDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 132
    :goto_37
    return-void
.end method

.method public static enter(Ljava/lang/Object;III)Ljava/lang/Object;
    .registers 14

    .line 61
    const/4 v0, 0x4

    const/4 v1, 0x0

    if-lt p1, v0, :cond_2b

    const/4 v0, 0x7

    if-le p1, v0, :cond_8

    goto :goto_2b

    .line 62
    :cond_8
    :try_start_8
    invoke-static {}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    move-result-object v2

    iget-object v0, v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 63
    if-nez v4, :cond_1c

    invoke-static {v2, p0, p1, p2, p3}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->request(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Object;III)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    move-result-object v0

    goto :goto_1e

    :cond_1c
    iget-object v0, v4, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    :goto_1e
    move-object v3, v0

    .line 64
    const/4 v7, 0x7

    move-object v5, p0

    move v6, p1

    move v8, p2

    move v9, p3

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->open(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIII)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    move-result-object p0
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_29

    return-object p0

    .line 65
    :catchall_29
    move-exception v0

    return-object v1

    .line 61
    :cond_2b
    :goto_2b
    return-object v1
.end method

.method public static exit(Ljava/lang/Object;I)V
    .registers 11

    .line 82
    :try_start_0
    instance-of v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    if-nez v0, :cond_5

    return-void

    .line 83
    :cond_5
    sget-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-nez v1, :cond_a

    return-void

    .line 84
    :cond_a
    move-object v3, p0

    check-cast v3, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_2f

    .line 86
    :try_start_d
    iget-object p0, v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v3, :cond_25

    .line 87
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

    .line 88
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

    .line 89
    :catchall_2f
    move-exception v0

    :goto_30
    nop

    .line 90
    return-void
.end method

.method private static find(Landroid/view/View;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;I)Landroid/view/SurfaceView;
    .registers 11

    .line 195
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 196
    :cond_4
    const/16 v1, 0x8

    if-le p2, v1, :cond_f

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x2

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    return-object v0

    .line 197
    :cond_f
    iget v1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    const/16 v2, 0x40

    if-lt v1, v2, :cond_1c

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    return-object v0

    .line 198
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

    .line 199
    :cond_2d
    iget v1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    .line 200
    instance-of v1, p0, Landroid/view/SurfaceView;

    if-eqz v1, :cond_3a

    check-cast p0, Landroid/view/SurfaceView;

    return-object p0

    .line 201
    :cond_3a
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_73

    .line 202
    check-cast p0, Landroid/view/ViewGroup;

    .line 203
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v3, 0x0

    :goto_45
    if-ge v3, v1, :cond_73

    .line 204
    iget v4, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    if-lt v4, v2, :cond_52

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    goto :goto_73

    .line 205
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

    .line 206
    :cond_63
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    add-int/lit8 v5, p2, 0x1

    invoke-static {v4, p1, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->find(Landroid/view/View;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;I)Landroid/view/SurfaceView;

    move-result-object v4

    .line 207
    if-eqz v4, :cond_70

    return-object v4

    .line 203
    :cond_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_45

    .line 210
    :cond_73
    :goto_73
    return-object v0
.end method

.method private static header(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJI)[J
    .registers 16

    .line 111
    new-array p7, p7, [J

    const-wide/high16 v0, -0x8000000000000000L

    invoke-static {p7, v0, v1}, Ljava/util/Arrays;->fill([JJ)V

    .line 112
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

    .line 113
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

    .line 114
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

    .line 115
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

    .line 116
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

    .line 117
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

    .line 118
    return-object p7
.end method

.method private static losses(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;)[J
    .registers 12

    .line 121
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

    .line 122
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

    .line 121
    return-object p0
.end method

.method private static node(Landroid/view/View;Landroid/view/ViewParent;Landroid/view/View;[JI[F[I)V
    .registers 14

    .line 215
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    int-to-long v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 v0, p4, 0x1

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p3, v0

    .line 216
    add-int/lit8 v0, p4, 0x2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p3, v0

    .line 217
    add-int/lit8 v0, p4, 0x3

    instance-of v1, p1, Landroid/view/View;

    if-eqz v1, :cond_2d

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    int-to-long v1, p1

    goto :goto_2f

    :cond_2d
    const-wide/high16 v1, -0x8000000000000000L

    :goto_2f
    aput-wide v1, p3, v0

    .line 218
    add-int/lit8 p1, p4, 0x4

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-long v0, v0

    aput-wide v0, p3, p1

    add-int/lit8 p1, p4, 0x5

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v0

    int-to-long v0, v0

    aput-wide v0, p3, p1

    add-int/lit8 p1, p4, 0x6

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-long v0, v0

    aput-wide v0, p3, p1

    add-int/lit8 p1, p4, 0x7

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v0

    int-to-long v0, v0

    aput-wide v0, p3, p1

    .line 219
    add-int/lit8 p1, p4, 0x8

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    int-to-long v0, v0

    aput-wide v0, p3, p1

    add-int/lit8 p1, p4, 0x9

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    int-to-long v0, v0

    aput-wide v0, p3, p1

    .line 220
    add-int/lit8 p1, p4, 0xa

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    aput-wide v0, p3, p1

    add-int/lit8 p1, p4, 0xb

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    aput-wide v0, p3, p1

    .line 221
    add-int/lit8 p1, p4, 0xc

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    aput-wide v0, p3, p1

    add-int/lit8 p1, p4, 0xd

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    aput-wide v0, p3, p1

    .line 222
    add-int/lit8 p1, p4, 0xe

    invoke-virtual {p0}, Landroid/view/View;->getRotation()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    aput-wide v0, p3, p1

    add-int/lit8 p1, p4, 0xf

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v0

    aput-wide v0, p3, p1

    .line 223
    add-int/lit8 p1, p4, 0x10

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    int-to-long v0, v0

    aput-wide v0, p3, p1

    add-int/lit8 p1, p4, 0x11

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    const-wide/16 v1, 0x1

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_c6

    move-wide v5, v1

    goto :goto_c7

    :cond_c6
    move-wide v5, v3

    :goto_c7
    aput-wide v5, p3, p1

    .line 224
    add-int/lit8 p1, p4, 0x12

    invoke-virtual {p0}, Landroid/view/View;->isLayoutRequested()Z

    move-result v0

    if-eqz v0, :cond_d3

    move-wide v5, v1

    goto :goto_d4

    :cond_d3
    move-wide v5, v3

    :goto_d4
    aput-wide v5, p3, p1

    add-int/lit8 p1, p4, 0x13

    if-ne p0, p2, :cond_db

    goto :goto_dc

    :cond_db
    move-wide v1, v3

    :goto_dc
    aput-wide v1, p3, p1

    .line 225
    invoke-virtual {p0}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    invoke-virtual {p1, p5}, Landroid/graphics/Matrix;->getValues([F)V

    .line 226
    const/4 p1, 0x0

    move p2, p1

    :goto_e7
    const/16 v0, 0x9

    if-ge p2, v0, :cond_f9

    add-int/lit8 v0, p4, 0x14

    add-int/2addr v0, p2

    aget v1, p5, p2

    invoke-static {v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->bits(F)J

    move-result-wide v1

    aput-wide v1, p3, v0

    add-int/lit8 p2, p2, 0x1

    goto :goto_e7

    .line 227
    :cond_f9
    invoke-virtual {p0, p6}, Landroid/view/View;->getLocationInWindow([I)V

    add-int/lit8 p2, p4, 0x1d

    aget p1, p6, p1

    int-to-long v0, p1

    aput-wide v0, p3, p2

    add-int/lit8 p1, p4, 0x1e

    const/4 p2, 0x1

    aget p2, p6, p2

    int-to-long p5, p2

    aput-wide p5, p3, p1

    .line 228
    add-int/lit8 p4, p4, 0x1f

    invoke-virtual {p0}, Landroid/view/View;->getWindowVisibility()I

    move-result p0

    int-to-long p0, p0

    aput-wide p0, p3, p4

    .line 229
    return-void
.end method

.method private static open(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIII)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    .registers 16

    .line 69
    const/4 v2, 0x0

    if-nez p1, :cond_4

    return-object v2

    .line 70
    :cond_4
    const/4 v4, 0x1

    if-nez p2, :cond_8

    goto :goto_b

    :cond_8
    iget v5, p2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->depth:I

    add-int/2addr v4, v5

    :goto_b
    move v7, v4

    .line 71
    const/16 v4, 0x8

    if-le v7, v4, :cond_16

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->scopeDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-object v2

    .line 72
    :cond_16
    iget-object v4, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->calls:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v5, 0x10

    invoke-static {v4, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I

    move-result v6

    .line 73
    if-nez v6, :cond_26

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->scopeDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-object v2

    .line 74
    :cond_26
    new-instance v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    move-object v3, p2

    move v4, p4

    move-object v1, v2

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;-><init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IIII)V

    .line 76
    int-to-long v4, p6

    int-to-long v6, p7

    move-object v0, p0

    move v3, p5

    move-object v2, v1

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V

    .line 77
    move-object v1, v2

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 78
    return-object v1
.end method

.method public static page(Ljava/lang/Object;II)V
    .registers 12

    .line 97
    :try_start_0
    instance-of v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    if-eqz v0, :cond_27

    const/16 v0, 0xa

    if-lt p1, v0, :cond_27

    const/16 v0, 0xc

    if-le p1, v0, :cond_d

    goto :goto_27

    .line 98
    :cond_d
    sget-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-nez v1, :cond_12

    return-void

    .line 99
    :cond_12
    move-object v3, p0

    check-cast v3, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 100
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

    .line 97
    :cond_27
    :goto_27
    return-void

    .line 101
    :catchall_28
    move-exception v0

    :cond_29
    :goto_29
    nop

    .line 102
    return-void
.end method

.method public static point(II)V
    .registers 10

    .line 105
    :try_start_0
    sget-object v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-nez v0, :cond_5

    return-void

    .line 106
    :cond_5
    iget-object v1, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 107
    if-eqz v2, :cond_1b

    iget-object v1, v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    int-to-long v4, p0

    int-to-long v6, p1

    const/16 v3, 0xf

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    goto :goto_1b

    .line 108
    :catchall_1a
    move-exception v0

    :cond_1b
    :goto_1b
    nop

    .line 109
    return-void
.end method

.method private static request(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Object;III)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;
    .registers 13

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
    int-to-long v4, p3

    int-to-long v6, p4

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V

    .line 41
    return-object v1
.end method

.method private static restore(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;)V
    .registers 3

    .line 92
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_9

    return-void

    .line 93
    :cond_9
    iget-object v0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->previous:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    iget-object p0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    if-nez v0, :cond_13

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_18

    :cond_13
    iget-object p1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->previous:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 94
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

    .line 259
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
    .registers 6

    .line 45
    if-eqz p0, :cond_1d

    const/4 v0, 0x1

    if-lt p2, v0, :cond_1d

    const/4 v0, 0x3

    if-le p2, v0, :cond_9

    goto :goto_1d

    .line 46
    :cond_9
    :try_start_9
    invoke-static {}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    move-result-object v0

    .line 47
    invoke-static {v0, p1, p2, p3, p4}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->request(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Object;III)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    move-result-object p1

    .line 48
    if-nez p1, :cond_14

    goto :goto_1a

    :cond_14
    new-instance p2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;

    invoke-direct {p2, v0, p0, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;-><init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Runnable;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;)V
    :try_end_19
    .catchall {:try_start_9 .. :try_end_19} :catchall_1b

    move-object p0, p2

    :goto_1a
    return-object p0

    .line 49
    :catchall_1b
    move-exception p1

    return-object p0

    .line 45
    :cond_1d
    :goto_1d
    return-object p0
.end method
