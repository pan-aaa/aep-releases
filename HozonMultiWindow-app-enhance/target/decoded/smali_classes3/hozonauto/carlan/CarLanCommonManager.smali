.class public Lhozonauto/carlan/CarLanCommonManager;
.super Ljava/lang/Object;
.source "CarLanCommonManager.java"

# interfaces
.implements Lhozonauto/carlan/CarLanManagerBase;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;
    }
.end annotation


# instance fields
.field private mClients:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;",
            ">;"
        }
    .end annotation
.end field

.field private mListenerToService:Lhozonauto/carlan/ICommonCallback;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mService:Lhozonauto/carlan/ICommon;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lhozonauto/carlan/CarLanCommonManager;->mClients:Landroid/util/SparseArray;

    .line 56
    new-instance p2, Ljava/lang/Object;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lhozonauto/carlan/CarLanCommonManager;->mLock:Ljava/lang/Object;

    .line 76
    invoke-static {p1}, Lhozonauto/carlan/ICommon$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/ICommon;

    move-result-object p1

    iput-object p1, p0, Lhozonauto/carlan/CarLanCommonManager;->mService:Lhozonauto/carlan/ICommon;

    return-void
.end method

.method static synthetic access$000(Lhozonauto/carlan/CarLanCommonManager;Lhozonauto/carlan/CommonMessage;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lhozonauto/carlan/CarLanCommonManager;->handleEvent(Lhozonauto/carlan/CommonMessage;)V

    return-void
.end method

.method private clearListener()V
    .locals 2

    .line 199
    iget-object v0, p0, Lhozonauto/carlan/CarLanCommonManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 200
    :try_start_0
    iput-object v1, p0, Lhozonauto/carlan/CarLanCommonManager;->mListenerToService:Lhozonauto/carlan/ICommonCallback;

    .line 201
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private handleEvent(Lhozonauto/carlan/CommonMessage;)V
    .locals 0

    .line 185
    invoke-direct {p0, p1}, Lhozonauto/carlan/CarLanCommonManager;->handleEventInternal(Lhozonauto/carlan/CommonMessage;)V

    return-void
.end method

.method private handleEventInternal(Lhozonauto/carlan/CommonMessage;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 189
    :cond_0
    invoke-virtual {p1}, Lhozonauto/carlan/CommonMessage;->getMsgType()I

    move-result v0

    .line 190
    iget-object v1, p0, Lhozonauto/carlan/CarLanCommonManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v1

    if-gez v1, :cond_1

    return-void

    .line 191
    :cond_1
    iget-object v1, p0, Lhozonauto/carlan/CarLanCommonManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;

    invoke-interface {v0, p1}, Lhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;->onMessageChanged(Lhozonauto/carlan/CommonMessage;)V

    return-void
.end method


# virtual methods
.method public onCarLanDisconnected()V
    .locals 2

    .line 207
    iget-object v0, p0, Lhozonauto/carlan/CarLanCommonManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 208
    :try_start_0
    iget-object v1, p0, Lhozonauto/carlan/CarLanCommonManager;->mListenerToService:Lhozonauto/carlan/ICommonCallback;

    .line 209
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 212
    invoke-direct {p0}, Lhozonauto/carlan/CarLanCommonManager;->clearListener()V

    .line 214
    :cond_0
    iget-object v0, p0, Lhozonauto/carlan/CarLanCommonManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    return-void

    :catchall_0
    move-exception v1

    .line 209
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public registerListener(ILhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lhozonauto/carlan/CarLanNotConnectedException;
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lhozonauto/carlan/CarLanCommonManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-gez v0, :cond_2

    if-eqz p2, :cond_1

    .line 137
    iget-object v0, p0, Lhozonauto/carlan/CarLanCommonManager;->mClients:Landroid/util/SparseArray;

    monitor-enter v0

    .line 139
    :try_start_0
    iget-object v1, p0, Lhozonauto/carlan/CarLanCommonManager;->mListenerToService:Lhozonauto/carlan/ICommonCallback;

    if-nez v1, :cond_0

    .line 140
    new-instance v1, Lhozonauto/carlan/CarLanCommonManager$1;

    invoke-direct {v1, p0}, Lhozonauto/carlan/CarLanCommonManager$1;-><init>(Lhozonauto/carlan/CarLanCommonManager;)V

    iput-object v1, p0, Lhozonauto/carlan/CarLanCommonManager;->mListenerToService:Lhozonauto/carlan/ICommonCallback;

    .line 150
    :cond_0
    iget-object v1, p0, Lhozonauto/carlan/CarLanCommonManager;->mClients:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string p2, "CarLanCommonManager"

    .line 152
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Subscribe to CarLanService with binder="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lhozonauto/carlan/CarLanCommonManager;->mListenerToService:Lhozonauto/carlan/ICommonCallback;

    invoke-interface {v2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " msg type: 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 152
    invoke-static {p2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    iget-object p2, p0, Lhozonauto/carlan/CarLanCommonManager;->mService:Lhozonauto/carlan/ICommon;

    iget-object v1, p0, Lhozonauto/carlan/CarLanCommonManager;->mListenerToService:Lhozonauto/carlan/ICommonCallback;

    invoke-interface {p2, p1, v1}, Lhozonauto/carlan/ICommon;->subscribeMessage(ILhozonauto/carlan/ICommonCallback;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 161
    :try_start_2
    monitor-exit v0

    return-void

    :catch_0
    move-exception p1

    .line 159
    invoke-static {p1}, Lhozonauto/carlan/CarLan;->checkCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 p1, 0x0

    throw p1

    :catch_1
    move-exception p1

    :try_start_3
    const-string p2, "CarLanCommonManager"

    const-string v1, "Could not connect: "

    .line 156
    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    new-instance p2, Lhozonauto/carlan/CarLanNotConnectedException;

    invoke-direct {p2, p1}, Lhozonauto/carlan/CarLanNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p2

    :catchall_0
    move-exception p1

    .line 161
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    .line 134
    :cond_1
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Listener for message type 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " can not be null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 130
    :cond_2
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Listener for message type 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " has already been registered. Please unregister it first."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setMessage(Lhozonauto/carlan/CommonMessage;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 87
    invoke-virtual {p1}, Lhozonauto/carlan/CommonMessage;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lhozonauto/carlan/CommonMessage;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 100
    :try_start_1
    iget-object v1, p0, Lhozonauto/carlan/CarLanCommonManager;->mService:Lhozonauto/carlan/ICommon;

    invoke-interface {v1, p1}, Lhozonauto/carlan/ICommon;->setMessage(Lhozonauto/carlan/CommonMessage;)I

    move-result p1
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    :catch_0
    move-exception p1

    .line 102
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    return v0

    :catch_1
    move-exception v1

    .line 94
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid json str format "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CarLanCommonManager"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return v0
.end method
