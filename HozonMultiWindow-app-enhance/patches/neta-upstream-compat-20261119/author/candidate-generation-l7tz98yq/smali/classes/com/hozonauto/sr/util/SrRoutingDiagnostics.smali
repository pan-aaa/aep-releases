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

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    .registers 10

    .line 17
    invoke-static/range {p0 .. p9}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->open(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    .registers 8

    .line 17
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

    .line 17
    invoke-static {p0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->rethrow(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static bits(F)J
    .registers 3

    .line 234
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public static capture(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;I)V
    .registers 27

    .line 147
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move/from16 v1, p3

    const/4 v7, 0x1

    if-lt v1, v7, :cond_256

    const/4 v8, 0x2

    if-gt v1, v8, :cond_256

    if-eqz v2, :cond_256

    :try_start_e
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    if-eq v3, v4, :cond_1a

    goto/16 :goto_256

    .line 148
    :cond_1a
    invoke-static {}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    move-result-object v9

    .line 150
    nop

    .line 151
    const/4 v3, -0x1

    const/4 v10, 0x0

    move v5, v3

    move v4, v10

    :goto_23
    const/16 v11, 0x10

    if-ge v4, v11, :cond_45

    .line 152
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

    .line 153
    :goto_39
    if-ne v6, v2, :cond_3d

    move v3, v4

    goto :goto_45

    .line 154
    :cond_3d
    if-nez v6, :cond_42

    if-gez v5, :cond_42

    move v5, v4

    .line 151
    :cond_42
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    .line 156
    :cond_45
    :goto_45
    if-gez v3, :cond_65

    .line 157
    if-gez v5, :cond_4f

    iget-object v0, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    .line 158
    :cond_4f
    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->owners:[Ljava/lang/ref/WeakReference;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    aput-object v4, v3, v5

    .line 159
    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v3, v3, v5

    iget-object v4, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v4, v4, v5

    aput v10, v4, v7

    aput v10, v3, v10

    goto :goto_66

    .line 156
    :cond_65
    move v5, v3

    .line 161
    :goto_66
    iget v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    if-ge v3, v11, :cond_245

    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v3, v3, v5

    add-int/lit8 v4, v1, -0x1

    aget v3, v3, v4

    if-lt v3, v8, :cond_76

    goto/16 :goto_245

    .line 164
    :cond_76
    iget v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    add-int/2addr v3, v7

    iput v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captures:[[I

    aget-object v3, v3, v5

    aget v5, v3, v4

    add-int/2addr v5, v7

    aput v5, v3, v4

    .line 165
    if-ne v1, v7, :cond_8d

    instance-of v3, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    if-eqz v3, :cond_8d

    check-cast v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    goto :goto_8e

    :cond_8d
    const/4 v0, 0x0

    .line 166
    :goto_8e
    if-eqz v0, :cond_9a

    iget-object v3, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v0, :cond_9a

    const/4 v14, 0x0

    goto :goto_9b

    .line 167
    :cond_9a
    move-object v14, v0

    :goto_9b
    if-nez v14, :cond_9f

    const/4 v13, 0x0

    goto :goto_a2

    :cond_9f
    iget-object v0, v14, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    move-object v13, v0

    .line 168
    :goto_a2
    const-wide/high16 v18, -0x8000000000000000L

    const/16 v20, 0x350

    const/16 v15, 0x11

    const-wide/high16 v16, -0x8000000000000000L

    invoke-static/range {v13 .. v20}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->header(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJI)[J

    move-result-object v3

    .line 169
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

    .line 170
    iget v1, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureCount:I

    int-to-long v4, v1

    const/16 v1, 0x13

    aput-wide v4, v3, v1

    const/16 v1, 0x16

    const-wide/16 v13, 0x0

    aput-wide v13, v3, v1

    .line 171
    new-instance v15, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;

    const/16 v1, 0x8

    aget-wide v4, v3, v1

    const-wide/32 v16, 0x1e8480

    add-long v4, v4, v16

    invoke-direct {v15, v4, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;-><init>(J)V
    :try_end_da
    .catchall {:try_start_e .. :try_end_da} :catchall_24b

    .line 172
    nop

    .line 174
    const/16 v4, 0x9

    const/4 v5, 0x6

    move-object/from16 v6, p2

    :try_start_e0
    invoke-static {v6, v15, v10}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->find(Landroid/view/View;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;I)Landroid/view/SurfaceView;

    move-result-object v6
    :try_end_e4
    .catchall {:try_start_e0 .. :try_end_e4} :catchall_201

    .line 175
    move/from16 v16, v11

    const/4 v11, 0x5

    if-nez v6, :cond_fe

    :try_start_e9
    iget v1, v15, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I
    :try_end_eb
    .catchall {:try_start_e9 .. :try_end_eb} :catchall_f5

    if-eqz v1, :cond_ef

    move v7, v11

    goto :goto_f0

    :cond_ef
    move v7, v0

    :goto_f0
    move v11, v4

    move/from16 v18, v10

    goto/16 :goto_1fb

    .line 207
    :catchall_f5
    move-exception v0

    move v11, v4

    move/from16 v18, v10

    move/from16 v20, v18

    move v10, v5

    goto/16 :goto_208

    .line 177
    :cond_fe
    :try_start_fe
    new-instance v12, Landroid/graphics/Rect;

    invoke-direct {v12}, Landroid/graphics/Rect;-><init>()V

    .line 178
    invoke-virtual {v6, v12}, Landroid/view/SurfaceView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v18

    .line 179
    const-wide/16 v19, 0x1

    if-eqz v18, :cond_110

    move-wide/from16 v21, v13

    move-wide/from16 v13, v19

    goto :goto_112

    :cond_110
    move-wide/from16 v21, v13

    :goto_112
    invoke-static {v3, v10, v13, v14}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->geo([JIJ)V
    :try_end_115
    .catchall {:try_start_fe .. :try_end_115} :catchall_201

    .line 180
    const/4 v13, 0x3

    if-eqz v18, :cond_130

    .line 181
    :try_start_118
    iget v14, v12, Landroid/graphics/Rect;->left:I

    int-to-long v1, v14

    invoke-static {v3, v7, v1, v2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->geo([JIJ)V

    iget v1, v12, Landroid/graphics/Rect;->top:I

    int-to-long v1, v1

    invoke-static {v3, v8, v1, v2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->geo([JIJ)V

    .line 182
    iget v1, v12, Landroid/graphics/Rect;->right:I

    int-to-long v1, v1

    invoke-static {v3, v13, v1, v2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->geo([JIJ)V

    iget v1, v12, Landroid/graphics/Rect;->bottom:I

    int-to-long v1, v1

    invoke-static {v3, v0, v1, v2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->geo([JIJ)V
    :try_end_130
    .catchall {:try_start_118 .. :try_end_130} :catchall_f5

    .line 184
    :cond_130
    :try_start_130
    new-array v0, v8, [I

    invoke-virtual {v6, v0}, Landroid/view/SurfaceView;->getLocationOnScreen([I)V

    .line 185
    aget v1, v0, v10

    int-to-long v1, v1

    invoke-static {v3, v11, v1, v2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->geo([JIJ)V

    aget v0, v0, v7

    int-to-long v0, v0

    invoke-static {v3, v5, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->geo([JIJ)V

    .line 186
    invoke-virtual {v6}, Landroid/view/SurfaceView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_14a

    move-wide/from16 v0, v19

    goto :goto_14c

    :cond_14a
    move-wide/from16 v0, v21

    :goto_14c
    const/4 v11, 0x7

    invoke-static {v3, v11, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->geo([JIJ)V

    .line 187
    invoke-virtual {v6}, Landroid/view/SurfaceView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_159

    move-wide/from16 v0, v19

    goto :goto_15b

    :cond_159
    move-wide/from16 v0, v21

    :goto_15b
    const/16 v2, 0x8

    invoke-static {v3, v2, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->geo([JIJ)V

    .line 188
    const/16 v12, 0x18

    new-array v14, v12, [Landroid/view/View;
    :try_end_164
    .catchall {:try_start_130 .. :try_end_164} :catchall_201

    .line 189
    move v1, v5

    :try_start_165
    new-array v5, v4, [F

    move-object v0, v6

    new-array v6, v8, [I
    :try_end_16a
    .catchall {:try_start_165 .. :try_end_16a} :catchall_1fd

    .line 190
    move v2, v10

    move/from16 v18, v2

    .line 191
    :goto_16d
    if-eqz v0, :cond_1f9

    .line 192
    if-ne v2, v12, :cond_176

    move v10, v2

    move v11, v4

    move v7, v8

    goto/16 :goto_1fb

    .line 193
    :cond_176
    :try_start_176
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v19
    :try_end_17a
    .catchall {:try_start_176 .. :try_end_17a} :catchall_1f3

    move-object/from16 p2, v5

    :try_start_17c
    iget-wide v4, v15, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->deadline:J
    :try_end_17e
    .catchall {:try_start_17c .. :try_end_17e} :catchall_1ee

    cmp-long v4, v19, v4

    if-ltz v4, :cond_188

    move v10, v2

    move v7, v13

    const/16 v11, 0x9

    goto/16 :goto_1fb

    .line 194
    :cond_188
    nop

    .line 195
    move v4, v10

    move v5, v4

    :goto_18b
    if-ge v4, v2, :cond_19e

    :try_start_18d
    aget-object v1, v14, v4
    :try_end_18f
    .catchall {:try_start_18d .. :try_end_18f} :catchall_196

    if-ne v1, v0, :cond_192

    move v5, v7

    :cond_192
    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x6

    goto :goto_18b

    .line 207
    :catchall_196
    move-exception v0

    move/from16 v20, v2

    :goto_199
    const/4 v10, 0x6

    const/16 v11, 0x9

    goto/16 :goto_208

    .line 196
    :cond_19e
    if-eqz v5, :cond_1a6

    move v10, v2

    move v7, v11

    const/16 v11, 0x9

    goto/16 :goto_1fb

    .line 197
    :cond_1a6
    mul-int/lit8 v1, v2, 0x22

    add-int/lit8 v4, v1, 0x20

    .line 198
    add-int/lit8 v1, v4, 0x20

    :try_start_1ac
    aput-wide v21, v3, v1

    add-int/lit8 v1, v4, 0x21

    aput-wide v21, v3, v1
    :try_end_1b2
    .catchall {:try_start_1ac .. :try_end_1b2} :catchall_1eb

    .line 199
    add-int/lit8 v19, v2, 0x1

    :try_start_1b4
    aput-object v0, v14, v2
    :try_end_1b6
    .catchall {:try_start_1b4 .. :try_end_1b6} :catchall_1e4

    .line 200
    move-object/from16 v2, p1

    if-ne v0, v2, :cond_1c4

    add-int/lit8 v1, v19, -0x1

    int-to-long v10, v1

    :try_start_1bd
    aput-wide v10, v3, v16
    :try_end_1bf
    .catchall {:try_start_1bd .. :try_end_1bf} :catchall_1c0

    goto :goto_1c4

    .line 207
    :catchall_1c0
    move-exception v0

    move/from16 v20, v19

    goto :goto_199

    .line 201
    :cond_1c4
    :goto_1c4
    :try_start_1c4
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1
    :try_end_1c8
    .catchall {:try_start_1c4 .. :try_end_1c8} :catchall_1e4

    .line 202
    move-object/from16 v5, p2

    const/4 v10, 0x6

    const/16 v11, 0x9

    :try_start_1cd
    invoke-static/range {v0 .. v6}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->node(Landroid/view/View;Landroid/view/ViewParent;Landroid/view/View;[JI[F[I)V

    .line 203
    add-int/lit8 v18, v18, 0x1

    .line 204
    instance-of v0, v1, Landroid/view/View;

    if-eqz v0, :cond_1da

    check-cast v1, Landroid/view/View;
    :try_end_1d8
    .catchall {:try_start_1cd .. :try_end_1d8} :catchall_1e2

    move-object v0, v1

    goto :goto_1db

    :cond_1da
    const/4 v0, 0x0

    .line 205
    :goto_1db
    move v1, v10

    move v4, v11

    move/from16 v2, v19

    const/4 v10, 0x0

    const/4 v11, 0x7

    goto :goto_16d

    .line 207
    :catchall_1e2
    move-exception v0

    goto :goto_1e8

    :catchall_1e4
    move-exception v0

    const/4 v10, 0x6

    const/16 v11, 0x9

    :goto_1e8
    move/from16 v20, v19

    goto :goto_208

    :catchall_1eb
    move-exception v0

    const/4 v10, 0x6

    goto :goto_1f0

    :catchall_1ee
    move-exception v0

    move v10, v1

    :goto_1f0
    const/16 v11, 0x9

    goto :goto_1f6

    :catchall_1f3
    move-exception v0

    move v10, v1

    move v11, v4

    :goto_1f6
    move/from16 v20, v2

    goto :goto_208

    .line 191
    :cond_1f9
    move v11, v4

    move v10, v2

    .line 207
    :goto_1fb
    move v5, v7

    goto :goto_210

    :catchall_1fd
    move-exception v0

    move v10, v1

    move v11, v4

    goto :goto_204

    :catchall_201
    move-exception v0

    move v11, v4

    move v10, v5

    :goto_204
    const/16 v18, 0x0

    const/16 v20, 0x0

    :goto_208
    :try_start_208
    iget-object v0, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureFailed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move v5, v10

    move/from16 v10, v20

    :goto_210
    move/from16 v0, v18

    .line 208
    const/16 v1, 0xd

    int-to-long v6, v10

    aput-wide v6, v3, v1

    const/16 v1, 0xe

    int-to-long v6, v0

    aput-wide v6, v3, v1

    const/16 v0, 0xf

    int-to-long v1, v5

    aput-wide v1, v3, v0

    .line 209
    iget v0, v15, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    int-to-long v0, v0

    const/16 v2, 0x11

    aput-wide v0, v3, v2

    iget v0, v15, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    int-to-long v0, v0

    const/16 v2, 0x12

    aput-wide v0, v3, v2

    .line 210
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    aput-wide v0, v3, v11

    .line 211
    mul-int/lit8 v10, v10, 0x22

    add-int/lit8 v10, v10, 0x20

    invoke-static {v3, v10}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    invoke-static {v9}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->losses(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;)[J

    move-result-object v1

    invoke-static {v8, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srObservationCommit(I[J[J)V

    .line 214
    goto :goto_255

    .line 162
    :cond_245
    :goto_245
    iget-object v0, v9, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_24a
    .catchall {:try_start_208 .. :try_end_24a} :catchall_24b

    return-void

    .line 212
    :catchall_24b
    move-exception v0

    .line 213
    sget-object v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-eqz v0, :cond_255

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->captureFailed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 215
    :cond_255
    :goto_255
    return-void

    .line 147
    :cond_256
    :goto_256
    return-void
.end method

.method public static dispatched(Ljava/lang/Runnable;I)V
    .registers 10

    .line 57
    :try_start_0
    instance-of v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;

    if-nez v0, :cond_5

    return-void

    .line 58
    :cond_5
    check-cast p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;

    .line 60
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

    .line 61
    :catchall_19
    move-exception v0

    :goto_1a
    nop

    .line 62
    return-void
.end method

.method private static emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    .registers 17

    .line 133
    if-nez p1, :cond_3

    return-void

    .line 134
    :cond_3
    :try_start_3
    iget-object v0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->events:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0x20

    invoke-static {v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I

    move-result v0

    .line 135
    if-nez v0, :cond_13

    iget-object p1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->eventDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    .line 136
    :cond_13
    const/16 v8, 0x20

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    move-wide v6, p6

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->header(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJI)[J

    move-result-object p1

    .line 137
    const/16 p2, 0x15

    int-to-long p3, v0

    aput-wide p3, p1, p2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide p2

    const/16 p4, 0x9

    aput-wide p2, p1, p4

    .line 138
    invoke-static {p0}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->losses(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;)[J

    move-result-object p2

    const/4 p3, 0x1

    invoke-static {p3, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srObservationCommit(I[J[J)V
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_34

    .line 141
    goto :goto_3c

    .line 139
    :catchall_34
    move-exception v0

    .line 140
    :try_start_35
    iget-object p0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->eventDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_3a
    .catchall {:try_start_35 .. :try_end_3a} :catchall_3b

    goto :goto_3c

    :catchall_3b
    move-exception v0

    .line 142
    :goto_3c
    return-void
.end method

.method public static enter(Ljava/lang/Object;III)Ljava/lang/Object;
    .registers 16

    .line 65
    const/4 v0, 0x4

    const/4 v1, 0x0

    if-lt p1, v0, :cond_41

    const/4 v0, 0x7

    if-le p1, v0, :cond_8

    goto :goto_41

    .line 66
    :cond_8
    :try_start_8
    invoke-static {}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    move-result-object v2

    iget-object v0, v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 67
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

    .line 68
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

    .line 69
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

    .line 70
    :catchall_3f
    move-exception v0

    return-object v1

    .line 65
    :cond_41
    :goto_41
    return-object v1
.end method

.method public static exit(Ljava/lang/Object;I)V
    .registers 11

    .line 88
    :try_start_0
    instance-of v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    if-nez v0, :cond_5

    return-void

    .line 89
    :cond_5
    sget-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-nez v1, :cond_a

    return-void

    .line 90
    :cond_a
    move-object v3, p0

    check-cast v3, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_2f

    .line 92
    :try_start_d
    iget-object p0, v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v3, :cond_25

    .line 93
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

    .line 94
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

    .line 95
    :catchall_2f
    move-exception v0

    :goto_30
    nop

    .line 96
    return-void
.end method

.method private static find(Landroid/view/View;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;I)Landroid/view/SurfaceView;
    .registers 11

    .line 217
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 218
    :cond_4
    const/16 v1, 0x8

    if-le p2, v1, :cond_f

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x2

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    return-object v0

    .line 219
    :cond_f
    iget v1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    const/16 v2, 0x40

    if-lt v1, v2, :cond_1c

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    return-object v0

    .line 220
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

    .line 221
    :cond_2d
    iget v1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    .line 222
    instance-of v1, p0, Landroid/view/SurfaceView;

    if-eqz v1, :cond_3a

    check-cast p0, Landroid/view/SurfaceView;

    return-object p0

    .line 223
    :cond_3a
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_73

    .line 224
    check-cast p0, Landroid/view/ViewGroup;

    .line 225
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v3, 0x0

    :goto_45
    if-ge v3, v1, :cond_73

    .line 226
    iget v4, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->visited:I

    if-lt v4, v2, :cond_52

    iget p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    or-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;->flags:I

    goto :goto_73

    .line 227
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

    .line 228
    :cond_63
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    add-int/lit8 v5, p2, 0x1

    invoke-static {v4, p1, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->find(Landroid/view/View;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Search;I)Landroid/view/SurfaceView;

    move-result-object v4

    .line 229
    if-eqz v4, :cond_70

    return-object v4

    .line 225
    :cond_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_45

    .line 232
    :cond_73
    :goto_73
    return-object v0
.end method

.method private static geo([JIJ)V
    .registers 8

    .line 236
    add-int/lit8 v0, p1, 0x17

    aput-wide p2, p0, v0

    const/16 p2, 0x16

    aget-wide v0, p0, p2

    const-wide/16 v2, 0x1

    shl-long/2addr v2, p1

    or-long/2addr v0, v2

    aput-wide v0, p0, p2

    .line 237
    return-void
.end method

.method private static header(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJI)[J
    .registers 16

    .line 118
    new-array p7, p7, [J

    const-wide/high16 v0, -0x8000000000000000L

    invoke-static {p7, v0, v1}, Ljava/util/Arrays;->fill([JJ)V

    .line 119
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

    .line 120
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

    .line 121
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

    .line 122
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

    .line 123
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

    .line 124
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

    .line 125
    return-object p7
.end method

.method private static losses(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;)[J
    .registers 12

    .line 128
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

    .line 129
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

    .line 128
    return-object p0
.end method

.method private static node(Landroid/view/View;Landroid/view/ViewParent;Landroid/view/View;[JI[F[I)V
    .registers 16

    .line 243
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

    .line 244
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    int-to-long v0, v0

    const/4 v4, 0x2

    invoke-static {p3, p4, v4, v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    .line 245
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

    .line 246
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

    .line 247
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

    .line 248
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

    .line 249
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

    .line 250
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

    .line 251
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

    .line 252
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

    .line 253
    invoke-virtual {p0}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p2

    invoke-virtual {p2, p5}, Landroid/graphics/Matrix;->getValues([F)V

    .line 254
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

    .line 255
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

    .line 256
    invoke-virtual {p0}, Landroid/view/View;->getWindowVisibility()I

    move-result p0

    int-to-long p0, p0

    const/16 p2, 0x1f

    invoke-static {p3, p4, p2, p0, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->put([JIIJ)V

    add-int/lit8 p4, p4, 0x21

    aput-wide v6, p3, p4

    .line 257
    return-void
.end method

.method private static open(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;Ljava/lang/Object;IIJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;
    .registers 18

    .line 74
    const/4 v2, 0x0

    if-nez p1, :cond_4

    return-object v2

    .line 75
    :cond_4
    const/4 v4, 0x1

    if-nez p2, :cond_8

    goto :goto_b

    :cond_8
    iget v5, p2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->depth:I

    add-int/2addr v4, v5

    :goto_b
    move v7, v4

    .line 76
    const/16 v4, 0x8

    if-le v7, v4, :cond_16

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->scopeDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-object v2

    .line 77
    :cond_16
    iget-object v4, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->calls:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v5, 0x10

    invoke-static {v4, v5}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I

    move-result v6

    .line 78
    if-nez v6, :cond_26

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->scopeDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-object v2

    .line 79
    :cond_26
    new-instance v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 80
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

    .line 82
    move-object v0, p0

    move v3, p5

    move-wide v4, p6

    move-wide/from16 v6, p8

    move-object v2, v1

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V

    .line 83
    move-object v1, v2

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 84
    return-object v1
.end method

.method public static page(Ljava/lang/Object;II)V
    .registers 12

    .line 103
    :try_start_0
    instance-of v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    if-eqz v0, :cond_27

    const/16 v0, 0xa

    if-lt p1, v0, :cond_27

    const/16 v0, 0xc

    if-le p1, v0, :cond_d

    goto :goto_27

    .line 104
    :cond_d
    sget-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-nez v1, :cond_12

    return-void

    .line 105
    :cond_12
    move-object v3, p0

    check-cast v3, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 106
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

    .line 103
    :cond_27
    :goto_27
    return-void

    .line 107
    :catchall_28
    move-exception v0

    :cond_29
    :goto_29
    nop

    .line 108
    return-void
.end method

.method public static point(II)V
    .registers 10

    .line 111
    :try_start_0
    sget-object v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    if-nez v0, :cond_5

    return-void

    .line 112
    :cond_5
    iget-object v1, v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    .line 113
    if-eqz v2, :cond_23

    iget-object v1, v2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->r:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    int-to-long v4, p0

    .line 114
    const/16 v3, 0x64

    if-lt p0, v3, :cond_1a

    const-wide/high16 p0, -0x8000000000000000L

    goto :goto_1b

    :cond_1a
    int-to-long p0, p1

    :goto_1b
    move-wide v6, p0

    .line 113
    const/16 v3, 0xf

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    goto :goto_23

    .line 115
    :catchall_22
    move-exception v0

    :cond_23
    :goto_23
    nop

    .line 116
    return-void
.end method

.method private static put([JIIJ)V
    .registers 7

    .line 239
    add-int v0, p1, p2

    aput-wide p3, p0, v0

    add-int/lit8 p1, p1, 0x20

    aget-wide p3, p0, p1

    const-wide/16 v0, 0x1

    shl-long/2addr v0, p2

    or-long p2, p3, v0

    aput-wide p2, p0, p1

    .line 240
    return-void
.end method

.method private static request(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Object;IJJ)Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;
    .registers 15

    .line 38
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->requests:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0x80

    invoke-static {v0, v1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I

    move-result v0

    .line 39
    if-nez v0, :cond_11

    iget-object p0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->requestDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 p0, 0x0

    return-object p0

    .line 40
    :cond_11
    new-instance v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-direct {v1, v0, p2, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;-><init>(III)V

    .line 41
    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v0, p0

    move-wide v4, p3

    move-wide v6, p5

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->emit(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;IJJ)V

    .line 42
    return-object v1
.end method

.method private static restore(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;)V
    .registers 3

    .line 98
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_9

    return-void

    .line 99
    :cond_9
    iget-object v0, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->previous:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    iget-object p0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    if-nez v0, :cond_13

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_18

    :cond_13
    iget-object p1, p1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;->previous:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Scope;

    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 100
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

    .line 287
    throw p0
.end method

.method private static state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;
    .registers 3

    .line 22
    sget-object v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    .line 23
    if-eqz v0, :cond_5

    return-object v0

    .line 24
    :cond_5
    const-class v0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;

    monitor-enter v0

    .line 25
    :try_start_8
    sget-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    .line 26
    if-nez v1, :cond_14

    new-instance v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;-><init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$1;)V

    sput-object v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state:Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    .line 27
    :cond_14
    monitor-exit v0

    .line 28
    return-object v1

    .line 27
    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_16

    throw v1
.end method

.method private static ticket(Ljava/util/concurrent/atomic/AtomicInteger;I)I
    .registers 4

    .line 32
    nop

    :goto_1
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 33
    if-lt v0, p1, :cond_9

    const/4 p0, 0x0

    return p0

    .line 34
    :cond_9
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v0

    if-eqz v0, :cond_12

    return v1

    .line 35
    :cond_12
    goto :goto_1
.end method

.method public static wrap(Ljava/lang/Runnable;Ljava/lang/Object;III)Ljava/lang/Runnable;
    .registers 13

    .line 46
    if-eqz p0, :cond_2f

    const/4 v0, 0x1

    if-lt p2, v0, :cond_2f

    const/4 v0, 0x3

    if-le p2, v0, :cond_9

    goto :goto_2f

    .line 47
    :cond_9
    :try_start_9
    invoke-static {}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->state()Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;

    move-result-object v1

    .line 48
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

    .line 51
    if-nez p1, :cond_27

    iget-object p2, v1, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_27

    return-object p0

    .line 52
    :cond_27
    new-instance p2, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;

    invoke-direct {p2, v1, p0, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Envelope;-><init>(Lcom/hozonauto/sr/util/SrRoutingDiagnostics$State;Ljava/lang/Runnable;Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;)V
    :try_end_2c
    .catchall {:try_start_9 .. :try_end_2c} :catchall_2d

    return-object p2

    .line 53
    :catchall_2d
    move-exception v0

    return-object p0

    .line 46
    :cond_2f
    :goto_2f
    return-object p0
.end method
