.class public Lcom/hozonauto/commonbase/tracking/TrackingSendTask;
.super Ljava/lang/Object;
.source "TrackingSendTask.java"


# static fields
.field private static volatile singleton:Lcom/hozonauto/commonbase/tracking/TrackingSendTask;


# instance fields
.field private mDockExecutorService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;
    .registers 2

    .line 49
    sget-object v0, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->singleton:Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    if-nez v0, :cond_17

    .line 50
    const-class v0, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    monitor-enter v0

    .line 51
    :try_start_7
    sget-object v1, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->singleton:Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    if-nez v1, :cond_12

    .line 52
    new-instance v1, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    invoke-direct {v1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;-><init>()V

    sput-object v1, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->singleton:Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    .line 54
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 56
    :cond_17
    :goto_17
    sget-object v0, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->singleton:Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    return-object v0
.end method


# virtual methods
.method public synthetic lambda$sendDockTrack$0$TrackingSendTask(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 3

    .line 67
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method public sendDockTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 5

    .line 66
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->mDockExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_c

    .line 67
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingSendTask$E2-Kty4PFG07X0PY2eOcLx0UhFE;

    invoke-direct {v1, p0, p1, p2}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingSendTask$E2-Kty4PFG07X0PY2eOcLx0UhFE;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingSendTask;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_c
    return-void
.end method

.method public sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 5

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMapTrack ,eventName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":info :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TrackingSendTask"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->getInstance()Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->uploadEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public sendOtherTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 5

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendOtherTrack ,eventName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":info :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TrackingSendTask"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->getInstance()Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->uploadEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public sendTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 4

    .line 108
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->getInstance()Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->uploadEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
