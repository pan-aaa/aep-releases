.class Lorg/libpag/c$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libpag/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:I

.field b:I

.field c:J

.field private d:Lorg/libpag/PAGDecoder;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method declared-synchronized a()Z
    .registers 2

    monitor-enter p0

    .line 1
    :try_start_1
    iget-object v0, p0, Lorg/libpag/c$a;->d:Lorg/libpag/PAGDecoder;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_a

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    monitor-exit p0

    return v0

    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized a(I)Z
    .registers 3

    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lorg/libpag/c$a;->d:Lorg/libpag/PAGDecoder;

    if-eqz v0, :cond_d

    invoke-virtual {v0, p1}, Lorg/libpag/PAGDecoder;->checkFrameChanged(I)Z

    move-result p1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_10

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    monitor-exit p0

    return p1

    :catchall_10
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized a(ILandroid/hardware/HardwareBuffer;)Z
    .registers 4

    monitor-enter p0

    .line 3
    :try_start_1
    iget-object v0, p0, Lorg/libpag/c$a;->d:Lorg/libpag/PAGDecoder;

    if-eqz v0, :cond_f

    if-eqz p2, :cond_f

    invoke-virtual {v0, p1, p2}, Lorg/libpag/PAGDecoder;->readFrame(ILandroid/hardware/HardwareBuffer;)Z

    move-result p1
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_12

    if-eqz p1, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    monitor-exit p0

    return p1

    :catchall_12
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized a(Landroid/graphics/Bitmap;I)Z
    .registers 4

    monitor-enter p0

    .line 4
    :try_start_1
    iget-object v0, p0, Lorg/libpag/c$a;->d:Lorg/libpag/PAGDecoder;

    if-eqz v0, :cond_f

    if-eqz p1, :cond_f

    invoke-virtual {v0, p1, p2}, Lorg/libpag/PAGDecoder;->copyFrameTo(Landroid/graphics/Bitmap;I)Z

    move-result p1
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_12

    if-eqz p1, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    monitor-exit p0

    return p1

    :catchall_12
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized a(Lorg/libpag/PAGComposition;IIF)Z
    .registers 8

    monitor-enter p0

    if-eqz p1, :cond_49

    if-lez p2, :cond_49

    if-lez p3, :cond_49

    const/4 v0, 0x0

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_d

    goto :goto_49

    .line 5
    :cond_d
    :try_start_d
    invoke-virtual {p1}, Lorg/libpag/PAGComposition;->width()I

    move-result v0

    invoke-virtual {p1}, Lorg/libpag/PAGComposition;->height()I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-lt v0, v1, :cond_22

    int-to-float p2, p2

    mul-float/2addr p2, v2

    .line 6
    invoke-virtual {p1}, Lorg/libpag/PAGComposition;->width()I

    move-result p3

    :goto_1f
    int-to-float p3, p3

    div-float/2addr p2, p3

    goto :goto_29

    :cond_22
    int-to-float p2, p3

    mul-float/2addr p2, v2

    .line 8
    invoke-virtual {p1}, Lorg/libpag/PAGComposition;->height()I

    move-result p3

    goto :goto_1f

    .line 10
    :goto_29
    invoke-static {p1, p4, p2}, Lorg/libpag/PAGDecoder;->Make(Lorg/libpag/PAGComposition;FF)Lorg/libpag/PAGDecoder;

    move-result-object p2

    iput-object p2, p0, Lorg/libpag/c$a;->d:Lorg/libpag/PAGDecoder;

    .line 11
    invoke-virtual {p2}, Lorg/libpag/PAGDecoder;->width()I

    move-result p2

    iput p2, p0, Lorg/libpag/c$a;->a:I

    .line 12
    iget-object p2, p0, Lorg/libpag/c$a;->d:Lorg/libpag/PAGDecoder;

    invoke-virtual {p2}, Lorg/libpag/PAGDecoder;->height()I

    move-result p2

    iput p2, p0, Lorg/libpag/c$a;->b:I

    .line 13
    invoke-virtual {p1}, Lorg/libpag/PAGLayer;->duration()J

    move-result-wide p1

    iput-wide p1, p0, Lorg/libpag/c$a;->c:J
    :try_end_43
    .catchall {:try_start_d .. :try_end_43} :catchall_46

    const/4 p1, 0x1

    :goto_44
    monitor-exit p0

    return p1

    :catchall_46
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_49
    :goto_49
    const/4 p1, 0x0

    goto :goto_44
.end method

.method declared-synchronized b()Z
    .registers 2

    monitor-enter p0

    .line 1
    :try_start_1
    iget v0, p0, Lorg/libpag/c$a;->a:I

    if-lez v0, :cond_b

    iget v0, p0, Lorg/libpag/c$a;->b:I
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_e

    if-lez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    monitor-exit p0

    return v0

    :catchall_e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized c()I
    .registers 2

    monitor-enter p0

    .line 1
    :try_start_1
    iget-object v0, p0, Lorg/libpag/c$a;->d:Lorg/libpag/PAGDecoder;

    if-nez v0, :cond_7

    const/4 v0, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Lorg/libpag/PAGDecoder;->numFrames()I

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    :goto_b
    monitor-exit p0

    return v0

    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized d()V
    .registers 2

    monitor-enter p0

    .line 1
    :try_start_1
    iget-object v0, p0, Lorg/libpag/c$a;->d:Lorg/libpag/PAGDecoder;

    if-eqz v0, :cond_b

    .line 2
    invoke-virtual {v0}, Lorg/libpag/PAGDecoder;->release()V

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lorg/libpag/c$a;->d:Lorg/libpag/PAGDecoder;
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    :cond_b
    monitor-exit p0

    return-void

    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized e()V
    .registers 3

    monitor-enter p0

    .line 1
    :try_start_1
    invoke-virtual {p0}, Lorg/libpag/c$a;->d()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lorg/libpag/c$a;->a:I

    .line 3
    iput v0, p0, Lorg/libpag/c$a;->b:I

    const-wide/16 v0, 0x0

    .line 4
    iput-wide v0, p0, Lorg/libpag/c$a;->c:J
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    monitor-exit p0

    return-void

    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method
