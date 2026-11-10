.class final Lorg/libpag/d$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libpag/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# instance fields
.field private final a:Lorg/libpag/d$b;

.field private b:Z

.field private c:Z


# direct methods
.method public constructor <init>(Lorg/libpag/d$b;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lorg/libpag/d$a;->c:Z

    .line 5
    iput-object p1, p0, Lorg/libpag/d$a;->a:Lorg/libpag/d$b;

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Handler;J)Z
    .registers 10

    .line 1
    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 5
    :cond_8
    monitor-enter p0

    const-wide/16 v1, 0x0

    cmp-long p1, p2, v1

    const/4 v3, 0x1

    if-lez p1, :cond_2b

    .line 7
    :try_start_10
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    add-long/2addr v4, p2

    .line 8
    :catch_15
    :goto_15
    iget-boolean p1, p0, Lorg/libpag/d$a;->b:Z

    if-nez p1, :cond_33

    .line 9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    sub-long p1, v4, p1

    cmp-long p3, p1, v1

    if-gtz p3, :cond_27

    .line 11
    iput-boolean v3, p0, Lorg/libpag/d$a;->c:Z

    .line 12
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_10 .. :try_end_26} :catchall_35

    return v0

    .line 15
    :cond_27
    :try_start_27
    invoke-virtual {p0, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_2a
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_2a} :catch_15
    .catchall {:try_start_27 .. :try_end_2a} :catchall_35

    goto :goto_15

    .line 20
    :catch_2b
    :cond_2b
    :goto_2b
    :try_start_2b
    iget-boolean p1, p0, Lorg/libpag/d$a;->b:Z
    :try_end_2d
    .catchall {:try_start_2b .. :try_end_2d} :catchall_35

    if-nez p1, :cond_33

    .line 22
    :try_start_2f
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_32
    .catch Ljava/lang/InterruptedException; {:try_start_2f .. :try_end_32} :catch_2b
    .catchall {:try_start_2f .. :try_end_32} :catchall_35

    goto :goto_2b

    .line 27
    :cond_33
    :try_start_33
    monitor-exit p0

    return v3

    :catchall_35
    move-exception p1

    monitor-exit p0
    :try_end_37
    .catchall {:try_start_33 .. :try_end_37} :catchall_35

    throw p1
.end method

.method public run()V
    .registers 4

    const/4 v0, 0x1

    .line 1
    :try_start_1
    iget-object v1, p0, Lorg/libpag/d$a;->a:Lorg/libpag/d$b;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_18

    .line 3
    monitor-enter p0

    .line 4
    :try_start_7
    iput-boolean v0, p0, Lorg/libpag/d$a;->b:Z

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 6
    iget-object v0, p0, Lorg/libpag/d$a;->a:Lorg/libpag/d$b;

    iget-boolean v1, p0, Lorg/libpag/d$a;->c:Z

    invoke-interface {v0, v1}, Lorg/libpag/d$b;->a(Z)V

    .line 7
    monitor-exit p0

    return-void

    :catchall_15
    move-exception v0

    monitor-exit p0
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_15

    throw v0

    :catchall_18
    move-exception v1

    .line 8
    monitor-enter p0

    .line 9
    :try_start_1a
    iput-boolean v0, p0, Lorg/libpag/d$a;->b:Z

    .line 10
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 11
    iget-object v0, p0, Lorg/libpag/d$a;->a:Lorg/libpag/d$b;

    iget-boolean v2, p0, Lorg/libpag/d$a;->c:Z

    invoke-interface {v0, v2}, Lorg/libpag/d$b;->a(Z)V

    .line 12
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_1a .. :try_end_27} :catchall_28

    .line 13
    throw v1

    :catchall_28
    move-exception v0

    .line 14
    :try_start_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    throw v0
.end method
