.class public Lcom/hozonauto/commonbase/log/FileLogStrategy;
.super Ljava/lang/Object;
.source "FileLogStrategy.java"

# interfaces
.implements Lcom/orhanobut/logger/LogStrategy;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/log/FileLogStrategy$LogFileHelper;,
        Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;
    }
.end annotation


# instance fields
.field mT:Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;


# direct methods
.method public constructor <init>(Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;)V
    .registers 2
    .param p1    # Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy;->mT:Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;

    .line 42
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public log(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 48
    iget-object p1, p0, Lcom/hozonauto/commonbase/log/FileLogStrategy;->mT:Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;

    invoke-virtual {p1, p3}, Lcom/hozonauto/commonbase/log/FileLogStrategy$LogThread;->addMessage(Ljava/lang/String;)V

    return-void
.end method
