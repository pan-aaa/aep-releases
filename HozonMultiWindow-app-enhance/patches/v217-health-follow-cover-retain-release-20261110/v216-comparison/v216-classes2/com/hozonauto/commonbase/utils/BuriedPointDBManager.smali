.class public Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;
.super Ljava/lang/Object;
.source "BuriedPointDBManager.java"


# static fields
.field private static mSingleton:Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;


# instance fields
.field private executorService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;
    .registers 2

    const-class v0, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;

    monitor-enter v0

    .line 23
    :try_start_3
    sget-object v1, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->mSingleton:Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;

    if-nez v1, :cond_e

    .line 24
    new-instance v1, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;

    invoke-direct {v1}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;-><init>()V

    sput-object v1, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->mSingleton:Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;

    .line 26
    :cond_e
    sget-object v1, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->mSingleton:Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static synthetic lambda$insertConfigDB$0(Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 3

    .line 172
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->getInstance()Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->uploadEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method


# virtual methods
.method public editCardPosition(Ljava/lang/String;)V
    .registers 4

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "editCardPosition,type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    :try_start_16
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "type"

    .line 102
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "editCardPosition"

    .line 103
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->insertConfigDB(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_25} :catch_26

    goto :goto_44

    :catch_26
    move-exception p1

    .line 105
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "editCardPosition--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BuriedPointDBManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_44
    return-void
.end method

.method public exchangeAPPCard(Ljava/lang/String;)V
    .registers 4

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "exchangeAPPCard,type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    :try_start_16
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "type"

    .line 114
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "exchangeAPPCard"

    .line 115
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->insertConfigDB(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_25} :catch_26

    goto :goto_44

    :catch_26
    move-exception p1

    .line 117
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "exchangeAPPCard--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BuriedPointDBManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_44
    return-void
.end method

.method public insertConfigDB(Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 5

    .line 169
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->executorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_b

    const/4 v0, 0x1

    .line 170
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 172
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->executorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/hozonauto/commonbase/utils/-$$Lambda$BuriedPointDBManager$PfyVZcLphB0CbUJADJmme_S6y0A;

    invoke-direct {v1, p1, p2}, Lcom/hozonauto/commonbase/utils/-$$Lambda$BuriedPointDBManager$PfyVZcLphB0CbUJADJmme_S6y0A;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method
