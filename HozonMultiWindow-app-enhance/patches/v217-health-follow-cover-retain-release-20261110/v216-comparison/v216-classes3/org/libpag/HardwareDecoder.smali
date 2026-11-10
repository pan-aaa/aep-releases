.class Lorg/libpag/HardwareDecoder;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final f:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private a:Lorg/libpag/VideoSurface;

.field private b:Landroid/media/MediaCodec;

.field private c:Z

.field private d:Landroid/media/MediaCodec$BufferInfo;

.field private e:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lorg/libpag/HardwareDecoder;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lorg/libpag/HardwareDecoder;->a:Lorg/libpag/VideoSurface;

    const/4 v0, 0x1

    .line 17
    iput-boolean v0, p0, Lorg/libpag/HardwareDecoder;->c:Z

    .line 98
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lorg/libpag/HardwareDecoder;->d:Landroid/media/MediaCodec$BufferInfo;

    const/4 v0, -0x1

    .line 142
    iput v0, p0, Lorg/libpag/HardwareDecoder;->e:I

    return-void
.end method

.method private static Create(Landroid/media/MediaFormat;)Lorg/libpag/HardwareDecoder;
    .registers 10

    .line 1
    sget-object v0, Lorg/libpag/HardwareDecoder;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0xa

    if-ge v1, v3, :cond_69

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-ge v1, v3, :cond_12

    goto :goto_69

    :cond_12
    const-string v1, "width"

    .line 4
    invoke-virtual {p0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    const-string v3, "height"

    .line 5
    invoke-virtual {p0, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    .line 6
    invoke-static {v1, v3}, Lorg/libpag/VideoSurface;->a(II)Lorg/libpag/VideoSurface;

    move-result-object v1

    if-nez v1, :cond_25

    return-object v2

    .line 10
    :cond_25
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    .line 11
    new-instance v0, Landroid/os/HandlerThread;

    const-string v3, "libpag_GPUDecoder_init_decoder"

    invoke-direct {v0, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 13
    :try_start_2f
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_32} :catch_60
    .catch Ljava/lang/Error; {:try_start_2f .. :try_end_32} :catch_5e

    .line 19
    new-instance v3, Lorg/libpag/d;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/libpag/d;-><init>(Landroid/os/Looper;)V

    const/4 v4, 0x1

    new-array v4, v4, [Landroid/media/MediaCodec;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    .line 21
    new-instance v6, Lorg/libpag/HardwareDecoder$a;

    invoke-direct {v6, p0, v1, v4}, Lorg/libpag/HardwareDecoder$a;-><init>(Landroid/media/MediaFormat;Lorg/libpag/VideoSurface;[Landroid/media/MediaCodec;)V

    const-wide/16 v7, 0x7d0

    invoke-virtual {v3, v6, v7, v8}, Lorg/libpag/d;->a(Lorg/libpag/d$b;J)Z

    move-result p0

    .line 65
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    if-eqz p0, :cond_5d

    .line 67
    new-instance p0, Lorg/libpag/HardwareDecoder;

    invoke-direct {p0}, Lorg/libpag/HardwareDecoder;-><init>()V

    .line 68
    iput-object v1, p0, Lorg/libpag/HardwareDecoder;->a:Lorg/libpag/VideoSurface;

    .line 69
    aget-object v0, v4, v5

    iput-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    return-object p0

    :cond_5d
    return-object v2

    :catch_5e
    move-exception p0

    goto :goto_61

    :catch_60
    move-exception p0

    .line 70
    :goto_61
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 71
    sget-object p0, Lorg/libpag/HardwareDecoder;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndDecrement()I

    :cond_69
    :goto_69
    return-object v2
.end method

.method static synthetic access$000()Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    .line 1
    sget-object v0, Lorg/libpag/HardwareDecoder;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method private dequeueInputBuffer()I
    .registers 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_b
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_8} :catch_9

    return v0

    :catch_9
    move-exception v0

    goto :goto_c

    :catch_b
    move-exception v0

    .line 3
    :goto_c
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, -0x1

    return v0
.end method

.method private dequeueOutputBuffer()I
    .registers 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    iget-object v1, p0, Lorg/libpag/HardwareDecoder;->d:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    return v0

    :catch_b
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, -0x1

    return v0
.end method

.method private getInputBuffer(I)Ljava/nio/ByteBuffer;
    .registers 4

    .line 1
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_d

    .line 2
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1

    .line 4
    :cond_d
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    aget-object p1, v0, p1
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_18
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_15} :catch_16

    return-object p1

    :catch_16
    move-exception p1

    goto :goto_19

    :catch_18
    move-exception p1

    .line 6
    :goto_19
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private getVideoSurface()Lorg/libpag/VideoSurface;
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->a:Lorg/libpag/VideoSurface;

    return-object v0
.end method

.method private onDecodeFrame()I
    .registers 3

    .line 1
    invoke-direct {p0}, Lorg/libpag/HardwareDecoder;->releaseOutputBuffer()V

    .line 3
    :try_start_3
    invoke-direct {p0}, Lorg/libpag/HardwareDecoder;->dequeueOutputBuffer()I

    move-result v0

    .line 4
    iget-object v1, p0, Lorg/libpag/HardwareDecoder;->d:Landroid/media/MediaCodec$BufferInfo;

    iget v1, v1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_15

    if-ltz v0, :cond_13

    .line 6
    iput v0, p0, Lorg/libpag/HardwareDecoder;->e:I

    :cond_13
    const/4 v0, -0x3

    return v0

    :cond_15
    if-ltz v0, :cond_19

    .line 11
    iput v0, p0, Lorg/libpag/HardwareDecoder;->e:I
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_19} :catch_20

    .line 17
    :cond_19
    iget v0, p0, Lorg/libpag/HardwareDecoder;->e:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1f

    const/4 v1, 0x0

    :cond_1f
    return v1

    :catch_20
    move-exception v0

    .line 18
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, -0x2

    return v0
.end method

.method private onEndOfStream()I
    .registers 8

    .line 1
    invoke-direct {p0}, Lorg/libpag/HardwareDecoder;->dequeueInputBuffer()I

    move-result v1

    if-ltz v1, :cond_11

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x4

    move-object v0, p0

    .line 3
    invoke-direct/range {v0 .. v6}, Lorg/libpag/HardwareDecoder;->queueInputBuffer(IIIJI)I

    move-result v0

    return v0

    :cond_11
    const/4 v0, -0x1

    return v0
.end method

.method private onFlush()V
    .registers 2

    .line 1
    iget-boolean v0, p0, Lorg/libpag/HardwareDecoder;->c:Z

    if-eqz v0, :cond_5

    return-void

    .line 5
    :cond_5
    :try_start_5
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    .line 6
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lorg/libpag/HardwareDecoder;->d:Landroid/media/MediaCodec$BufferInfo;

    const/4 v0, -0x1

    .line 7
    iput v0, p0, Lorg/libpag/HardwareDecoder;->e:I
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_14} :catch_15

    goto :goto_19

    :catch_15
    move-exception v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_19
    return-void
.end method

.method private onRelease()V
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    if-nez v0, :cond_5

    return-void

    .line 4
    :cond_5
    invoke-direct {p0}, Lorg/libpag/HardwareDecoder;->releaseOutputBuffer()V

    .line 6
    :try_start_8
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_d} :catch_e

    goto :goto_12

    :catch_e
    move-exception v0

    .line 8
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 11
    :goto_12
    :try_start_12
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_17} :catch_18

    goto :goto_1c

    :catch_18
    move-exception v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1c
    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    .line 16
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->a:Lorg/libpag/VideoSurface;

    invoke-virtual {v0}, Lorg/libpag/VideoSurface;->a()V

    return-void
.end method

.method private onRenderFrame()Z
    .registers 5

    .line 1
    iget v0, p0, Lorg/libpag/HardwareDecoder;->e:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_10

    const/4 v3, 0x1

    .line 2
    invoke-direct {p0, v0, v3}, Lorg/libpag/HardwareDecoder;->releaseOutputBuffer(IZ)I

    move-result v0

    .line 3
    iput v2, p0, Lorg/libpag/HardwareDecoder;->e:I

    if-nez v0, :cond_10

    move v1, v3

    :cond_10
    return v1
.end method

.method private onSendBytes(Ljava/nio/ByteBuffer;J)I
    .registers 11

    .line 1
    invoke-direct {p0}, Lorg/libpag/HardwareDecoder;->dequeueInputBuffer()I

    move-result v1

    if-ltz v1, :cond_24

    .line 3
    invoke-direct {p0, v1}, Lorg/libpag/HardwareDecoder;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    if-nez v0, :cond_e

    const/4 p1, -0x2

    return p1

    .line 7
    :cond_e
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const/4 v2, 0x0

    .line 8
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 9
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 10
    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v3

    const/4 v6, 0x0

    move-object v0, p0

    move-wide v4, p2

    invoke-direct/range {v0 .. v6}, Lorg/libpag/HardwareDecoder;->queueInputBuffer(IIIJI)I

    move-result p1

    return p1

    :cond_24
    const/4 p1, -0x1

    return p1
.end method

.method private presentationTime()J
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->d:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v0, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    return-wide v0
.end method

.method private queueInputBuffer(IIIJI)I
    .registers 14

    .line 1
    :try_start_0
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    move v1, p1

    move v2, p2

    move v3, p3

    move-wide v4, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Lorg/libpag/HardwareDecoder;->c:Z
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_10
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_d} :catch_e

    return p1

    :catch_e
    move-exception p1

    goto :goto_11

    :catch_10
    move-exception p1

    .line 5
    :goto_11
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, -0x2

    return p1
.end method

.method private releaseOutputBuffer(IZ)I
    .registers 4

    .line 4
    :try_start_0
    iget-object v0, p0, Lorg/libpag/HardwareDecoder;->b:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1, p2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_9
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_5} :catch_7

    const/4 p1, 0x0

    return p1

    :catch_7
    move-exception p1

    goto :goto_a

    :catch_9
    move-exception p1

    .line 7
    :goto_a
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, -0x2

    return p1
.end method

.method private releaseOutputBuffer()V
    .registers 4

    .line 1
    iget v0, p0, Lorg/libpag/HardwareDecoder;->e:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_b

    const/4 v2, 0x0

    .line 2
    invoke-direct {p0, v0, v2}, Lorg/libpag/HardwareDecoder;->releaseOutputBuffer(IZ)I

    .line 3
    iput v1, p0, Lorg/libpag/HardwareDecoder;->e:I

    :cond_b
    return-void
.end method
