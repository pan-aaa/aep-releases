.class Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;
.super Ljava/lang/Thread;
.source "RoadTestLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 124
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 126
    const/16 v0, 0xa

    :try_start_2
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_6

    .line 127
    :goto_5
    goto :goto_8

    :catchall_6
    move-exception v0

    goto :goto_5

    .line 129
    :goto_8
    :try_start_8
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->access$000()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    .line 134
    :goto_b
    goto :goto_8

    .line 130
    :catchall_c
    move-exception v0

    .line 131
    const-string v1, "writer_loop"

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 132
    const-wide/32 v0, 0x3b9aca00

    invoke-static {v0, v1}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(J)V

    .line 133
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    goto :goto_b
.end method
