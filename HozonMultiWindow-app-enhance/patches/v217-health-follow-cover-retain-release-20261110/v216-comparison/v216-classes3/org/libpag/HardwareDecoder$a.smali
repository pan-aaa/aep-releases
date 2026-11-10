.class Lorg/libpag/HardwareDecoder$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lorg/libpag/d$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/libpag/HardwareDecoder;->Create(Landroid/media/MediaFormat;)Lorg/libpag/HardwareDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private a:Landroid/media/MediaCodec;

.field private b:J

.field final synthetic c:Landroid/media/MediaFormat;

.field final synthetic d:Lorg/libpag/VideoSurface;

.field final synthetic e:[Landroid/media/MediaCodec;


# direct methods
.method constructor <init>(Landroid/media/MediaFormat;Lorg/libpag/VideoSurface;[Landroid/media/MediaCodec;)V
    .registers 4

    .line 1
    iput-object p1, p0, Lorg/libpag/HardwareDecoder$a;->c:Landroid/media/MediaFormat;

    iput-object p2, p0, Lorg/libpag/HardwareDecoder$a;->d:Lorg/libpag/VideoSurface;

    iput-object p3, p0, Lorg/libpag/HardwareDecoder$a;->e:[Landroid/media/MediaCodec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Z)V
    .registers 6

    if-eqz p1, :cond_3d

    .line 1
    iget-object v0, p0, Lorg/libpag/HardwareDecoder$a;->a:Landroid/media/MediaCodec;

    if-eqz v0, :cond_3d

    .line 2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/libpag/HardwareDecoder$a;->b:J

    sub-long/2addr v0, v2

    .line 4
    :try_start_d
    iget-object v2, p0, Lorg/libpag/HardwareDecoder$a;->a:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->stop()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_12} :catch_12

    .line 8
    :catch_12
    :try_start_12
    iget-object v2, p0, Lorg/libpag/HardwareDecoder$a;->a:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_17} :catch_17

    :catch_17
    const/4 v2, 0x0

    .line 11
    iput-object v2, p0, Lorg/libpag/HardwareDecoder$a;->a:Landroid/media/MediaCodec;

    .line 12
    iget-object v2, p0, Lorg/libpag/HardwareDecoder$a;->d:Lorg/libpag/VideoSurface;

    invoke-virtual {v2}, Lorg/libpag/VideoSurface;->a()V

    .line 13
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "init decoder timeout. cost: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 14
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3d
    if-nez p1, :cond_46

    .line 17
    iget-object p1, p0, Lorg/libpag/HardwareDecoder$a;->e:[Landroid/media/MediaCodec;

    iget-object v0, p0, Lorg/libpag/HardwareDecoder$a;->a:Landroid/media/MediaCodec;

    const/4 v1, 0x0

    aput-object v0, p1, v1

    .line 19
    :cond_46
    invoke-static {}, Lorg/libpag/HardwareDecoder;->access$000()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndDecrement()I

    return-void
.end method

.method public run()V
    .registers 6

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/libpag/HardwareDecoder$a;->b:J

    const/4 v0, 0x0

    .line 3
    :try_start_7
    iget-object v1, p0, Lorg/libpag/HardwareDecoder$a;->c:Landroid/media/MediaFormat;

    const-string v2, "mime"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Lorg/libpag/HardwareDecoder$a;->a:Landroid/media/MediaCodec;

    .line 4
    iget-object v2, p0, Lorg/libpag/HardwareDecoder$a;->c:Landroid/media/MediaFormat;

    iget-object v3, p0, Lorg/libpag/HardwareDecoder$a;->d:Lorg/libpag/VideoSurface;

    invoke-virtual {v3}, Lorg/libpag/VideoSurface;->getInputSurface()Landroid/view/Surface;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 5
    iget-object v1, p0, Lorg/libpag/HardwareDecoder$a;->a:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_26} :catch_27

    goto :goto_3c

    :catch_27
    const-string v1, "HardwareDecoder"

    const-string v2, "create and config hardware decoder have exception"

    .line 7
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    iget-object v1, p0, Lorg/libpag/HardwareDecoder$a;->a:Landroid/media/MediaCodec;

    if-eqz v1, :cond_3c

    .line 9
    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V

    .line 10
    iput-object v0, p0, Lorg/libpag/HardwareDecoder$a;->a:Landroid/media/MediaCodec;

    .line 11
    iget-object v0, p0, Lorg/libpag/HardwareDecoder$a;->d:Lorg/libpag/VideoSurface;

    invoke-virtual {v0}, Lorg/libpag/VideoSurface;->a()V

    :cond_3c
    :goto_3c
    return-void
.end method
