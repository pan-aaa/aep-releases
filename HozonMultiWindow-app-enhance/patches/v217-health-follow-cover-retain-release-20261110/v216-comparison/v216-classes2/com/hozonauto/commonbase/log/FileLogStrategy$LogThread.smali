.class Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;
.super Ljava/lang/Thread;
.source "FileLogStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/log/FileLogStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "LogThread"
.end annotation


# instance fields
.field private mCacheCount:I

.field private mFileErrorCount:I

.field private mIsRunning:Z

.field private mLogFileHelper:Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;

.field private mQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mStrBuilder:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Ljava/lang/String;JJ)V
    .registers 13
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AndroidFileLogger."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 56
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mQueue:Ljava/util/concurrent/BlockingQueue;

    const/4 v0, 0x1

    .line 58
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mIsRunning:Z

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mStrBuilder:Ljava/lang/StringBuilder;

    .line 68
    new-instance v0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;

    move-object v1, v0

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;-><init>(Ljava/lang/String;JJ)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mLogFileHelper:Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;

    return-void
.end method


# virtual methods
.method public addMessage(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 73
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_a

    :catch_6
    move-exception p1

    .line 75
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_a
    return-void
.end method

.method public run()V
    .registers 4

    .line 82
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mIsRunning:Z

    if-eqz v0, :cond_4e

    .line 84
    :try_start_4
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mLogFileHelper:Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_43

    .line 85
    iget-object v1, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mStrBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    iget v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mCacheCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mCacheCount:I

    const/16 v1, 0xa

    if-le v0, v1, :cond_0

    .line 87
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mLogFileHelper:Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;

    iget-object v1, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mStrBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;->access$000(Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;ZLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 88
    iget v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mFileErrorCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mFileErrorCount:I

    const/4 v1, 0x3

    if-le v0, v1, :cond_0

    .line 89
    :cond_39
    iget-object v0, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mStrBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 90
    iput v2, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mCacheCount:I

    .line 91
    iput v2, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->mFileErrorCount:I

    goto :goto_0

    :cond_43
    const-wide/16 v0, 0x12c

    .line 95
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_48
    .catchall {:try_start_4 .. :try_end_48} :catchall_49

    goto :goto_0

    :catchall_49
    move-exception v0

    .line 98
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    :cond_4e
    return-void
.end method
