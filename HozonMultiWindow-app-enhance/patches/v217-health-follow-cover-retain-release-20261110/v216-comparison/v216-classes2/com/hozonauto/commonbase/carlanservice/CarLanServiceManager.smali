.class public Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;
.super Ljava/lang/Object;
.source "CarLanServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$CarLanServiceManagerHolder;
    }
.end annotation


# static fields
.field private static final DEFAULT_WAIT_TIMEOUT_MS:J = 0x32c8L

.field private static final TAG:Ljava/lang/String; = "Meter CarLanServiceManager"


# instance fields
.field private final carLanServiceConnection:Landroid/content/ServiceConnection;

.field private commonManager:Lhozonauto/carlan/CarLanCommonManager;

.field private hasDestroy:Z

.field private isConnect:Z

.field listener:Lhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;

.field private mCarLan:Lhozonauto/carlan/CarLan;

.field private final mConnectionWait:Ljava/util/concurrent/Semaphore;

.field private mContext:Landroid/content/Context;

.field public mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 4

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mCarLan:Lhozonauto/carlan/CarLan;

    .line 23
    iput-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mContext:Landroid/content/Context;

    .line 25
    new-instance v1, Ljava/util/concurrent/Semaphore;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mConnectionWait:Ljava/util/concurrent/Semaphore;

    .line 26
    iput-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->commonManager:Lhozonauto/carlan/CarLanCommonManager;

    .line 27
    iput-boolean v2, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->isConnect:Z

    .line 28
    iput-boolean v2, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->hasDestroy:Z

    .line 29
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 31
    new-instance v0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;-><init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->carLanServiceConnection:Landroid/content/ServiceConnection;

    .line 105
    new-instance v0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$2;-><init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->listener:Lhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;)V
    .registers 2

    .line 20
    invoke-direct {p0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)Ljava/util/concurrent/Semaphore;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mConnectionWait:Ljava/util/concurrent/Semaphore;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)Lhozonauto/carlan/CarLanCommonManager;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->commonManager:Lhozonauto/carlan/CarLanCommonManager;

    return-object p0
.end method

.method static synthetic access$102(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Lhozonauto/carlan/CarLanCommonManager;)Lhozonauto/carlan/CarLanCommonManager;
    .registers 2

    .line 20
    iput-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->commonManager:Lhozonauto/carlan/CarLanCommonManager;

    return-object p1
.end method

.method static synthetic access$200(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)Lhozonauto/carlan/CarLan;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mCarLan:Lhozonauto/carlan/CarLan;

    return-object p0
.end method

.method static synthetic access$302(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Z)Z
    .registers 2

    .line 20
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->isConnect:Z

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)Z
    .registers 1

    .line 20
    iget-boolean p0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->hasDestroy:Z

    return p0
.end method

.method static synthetic access$500(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->connectToCarLanService()V

    return-void
.end method

.method static synthetic access$800(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Lhozonauto/carlan/CommonMessage;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->sendMessage(Lhozonauto/carlan/CommonMessage;)V

    return-void
.end method

.method private checkConnection()Z
    .registers 3

    .line 97
    monitor-enter p0

    .line 98
    :try_start_1
    iget-boolean v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->isConnect:Z

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 99
    monitor-exit p0

    return v1

    .line 101
    :cond_8
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->commonManager:Lhozonauto/carlan/CarLanCommonManager;

    if-eqz v0, :cond_d

    const/4 v1, 0x1

    :cond_d
    monitor-exit p0

    return v1

    :catchall_f
    move-exception v0

    .line 102
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_f

    throw v0
.end method

.method private connectToCarLanService()V
    .registers 3

    .line 89
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mCarLan:Lhozonauto/carlan/CarLan;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Lhozonauto/carlan/CarLan;->isConnected()Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mCarLan:Lhozonauto/carlan/CarLan;

    invoke-virtual {v0}, Lhozonauto/carlan/CarLan;->isConnecting()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_1f

    :cond_13
    const-string v0, "Meter CarLanServiceManager"

    const-string v1, "connectToCarLanService -start connect......"

    .line 92
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mCarLan:Lhozonauto/carlan/CarLan;

    invoke-virtual {v0}, Lhozonauto/carlan/CarLan;->connect()V

    :cond_1f
    :goto_1f
    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;
    .registers 1

    .line 78
    invoke-static {}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$CarLanServiceManagerHolder;->access$700()Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    move-result-object v0

    return-object v0
.end method

.method private sendMessage(Lhozonauto/carlan/CommonMessage;)V
    .registers 4

    .line 141
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/hozonauto/commonbase/carlanservice/-$$Lambda$CarLanServiceManager$y8oEWZ3xwuNPS6krLVfryOSJyr4;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/carlanservice/-$$Lambda$CarLanServiceManager$y8oEWZ3xwuNPS6krLVfryOSJyr4;-><init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Lhozonauto/carlan/CommonMessage;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 147
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public addListener(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;)Z
    .registers 3

    .line 182
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 183
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    const/4 p1, 0x1

    return p1
.end method

.method public checkConnect()Z
    .registers 2

    .line 197
    iget-boolean v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->isConnect:Z

    return v0
.end method

.method public initContext(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 5

    const-string v0, "Meter CarLanServiceManager"

    const-string v1, "initContext"

    .line 82
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iput-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mContext:Landroid/content/Context;

    .line 84
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->carLanServiceConnection:Landroid/content/ServiceConnection;

    invoke-static {p1, v0, p2}, Lhozonauto/carlan/CarLan;->createCarLan(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Lhozonauto/carlan/CarLan;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mCarLan:Lhozonauto/carlan/CarLan;

    return-void
.end method

.method public synthetic lambda$sendMessage$0$CarLanServiceManager(Lhozonauto/carlan/CommonMessage;)V
    .registers 6

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMsgAsync thread ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " commonManager:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->commonManager:Lhozonauto/carlan/CarLanCommonManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Meter CarLanServiceManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->commonManager:Lhozonauto/carlan/CarLanCommonManager;

    if-eqz v0, :cond_50

    .line 144
    invoke-virtual {v0, p1}, Lhozonauto/carlan/CarLanCommonManager;->setMessage(Lhozonauto/carlan/CommonMessage;)Z

    move-result v0

    .line 145
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sendMsgAsync ret ="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",msg="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lhozonauto/carlan/CommonMessage;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_50
    return-void
.end method

.method public onDestroy()V
    .registers 3

    const-string v0, "Meter CarLanServiceManager"

    const-string v1, "onDestroy: "

    .line 152
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 153
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->hasDestroy:Z

    const/4 v0, 0x0

    .line 154
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->isConnect:Z

    .line 155
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mCarLan:Lhozonauto/carlan/CarLan;

    invoke-virtual {v0}, Lhozonauto/carlan/CarLan;->disconnect()V

    const/4 v0, 0x0

    .line 156
    iput-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mCarLan:Lhozonauto/carlan/CarLan;

    .line 157
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    return-void
.end method

.method public removeListener(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;)Z
    .registers 3

    .line 190
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 191
    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_d
    const/4 p1, 0x1

    return p1
.end method

.method public sendArHudMsg(Ljava/lang/String;II)Z
    .registers 5

    .line 168
    invoke-direct {p0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->checkConnection()Z

    move-result v0

    if-nez v0, :cond_b

    .line 169
    invoke-direct {p0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->connectToCarLanService()V

    const/4 p1, 0x0

    return p1

    .line 172
    :cond_b
    new-instance v0, Lhozonauto/carlan/CommonMessage;

    invoke-direct {v0}, Lhozonauto/carlan/CommonMessage;-><init>()V

    .line 173
    invoke-virtual {v0, p2}, Lhozonauto/carlan/CommonMessage;->setMsgType(I)V

    .line 174
    invoke-virtual {v0, p3}, Lhozonauto/carlan/CommonMessage;->setSubtype(I)V

    .line 175
    invoke-virtual {v0, p1}, Lhozonauto/carlan/CommonMessage;->setMessage(Ljava/lang/String;)V

    .line 176
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->commonManager:Lhozonauto/carlan/CarLanCommonManager;

    invoke-virtual {p1, v0}, Lhozonauto/carlan/CarLanCommonManager;->setMessage(Lhozonauto/carlan/CommonMessage;)Z

    move-result p1

    .line 177
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "sendArHudMsg msg ="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lhozonauto/carlan/CommonMessage;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ",ret:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "Meter CarLanServiceManager"

    invoke-static {p3, p2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return p1
.end method

.method public sendMsgAsync(Lhozonauto/carlan/CommonMessage;)V
    .registers 4

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkConnection ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->checkConnection()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Meter CarLanServiceManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-direct {p0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->checkConnection()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 122
    new-instance v0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$3;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$3;-><init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Lhozonauto/carlan/CommonMessage;)V

    invoke-virtual {p0, v0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->addListener(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;)Z

    .line 134
    invoke-direct {p0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->connectToCarLanService()V

    return-void

    .line 137
    :cond_2c
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->sendMessage(Lhozonauto/carlan/CommonMessage;)V

    return-void
.end method
