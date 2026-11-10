.class public Lcom/hozonauto/commonbase/tracking/TrackingController;
.super Ljava/lang/Object;
.source "TrackingController.java"


# static fields
.field private static volatile singleton:Lcom/hozonauto/commonbase/tracking/TrackingController;


# instance fields
.field private isLogOpen:Z

.field private mAdasTrackConfig:Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

.field private sExecutorService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 143
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    .line 149
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskManager;->getInstance()Lcom/hozonauto/commonbase/task/TaskManager;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->Tracking:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/task/TaskManager;->getExecutorService(Lcom/hozonauto/commonbase/task/ExecutorServiceType;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;
    .registers 2

    .line 153
    sget-object v0, Lcom/hozonauto/commonbase/tracking/TrackingController;->singleton:Lcom/hozonauto/commonbase/tracking/TrackingController;

    if-nez v0, :cond_17

    .line 154
    const-class v0, Lcom/hozonauto/commonbase/tracking/TrackingController;

    monitor-enter v0

    .line 155
    :try_start_7
    sget-object v1, Lcom/hozonauto/commonbase/tracking/TrackingController;->singleton:Lcom/hozonauto/commonbase/tracking/TrackingController;

    if-nez v1, :cond_12

    .line 156
    new-instance v1, Lcom/hozonauto/commonbase/tracking/TrackingController;

    invoke-direct {v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;-><init>()V

    sput-object v1, Lcom/hozonauto/commonbase/tracking/TrackingController;->singleton:Lcom/hozonauto/commonbase/tracking/TrackingController;

    .line 158
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 160
    :cond_17
    :goto_17
    sget-object v0, Lcom/hozonauto/commonbase/tracking/TrackingController;->singleton:Lcom/hozonauto/commonbase/tracking/TrackingController;

    return-object v0
.end method

.method private getSceneName(I)Ljava/lang/String;
    .registers 4

    .line 936
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    if-eqz v0, :cond_6c

    const/16 v1, 0x15

    if-eq p1, v1, :cond_61

    const/16 v1, 0x20

    if-eq p1, v1, :cond_56

    const/16 v1, 0x24

    if-eq p1, v1, :cond_4b

    packed-switch p1, :pswitch_data_70

    goto :goto_6c

    .line 939
    :pswitch_14
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name01:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_6e

    .line 948
    :pswitch_1f
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name04:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_6e

    .line 954
    :pswitch_2a
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name06:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_6e

    .line 960
    :pswitch_35
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name08:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_6e

    .line 942
    :pswitch_40
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name02:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_6e

    .line 951
    :cond_4b
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name05:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_6e

    .line 945
    :cond_56
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name03:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_6e

    .line 957
    :cond_61
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name07:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_6e

    :cond_6c
    :goto_6c
    const-string p1, ""

    :goto_6e
    return-object p1

    nop

    :pswitch_data_70
    .packed-switch 0x7e
        :pswitch_40
        :pswitch_35
        :pswitch_2a
        :pswitch_1f
        :pswitch_14
    .end packed-switch
.end method

.method private getSceneNameEP36(I)Ljava/lang/String;
    .registers 4

    .line 973
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    if-eqz v0, :cond_70

    const/16 v1, 0x26

    if-eq p1, v1, :cond_65

    const/16 v1, 0x28

    if-eq p1, v1, :cond_5a

    const/16 v1, 0x33

    if-eq p1, v1, :cond_4f

    const/16 v1, 0x37

    if-eq p1, v1, :cond_44

    packed-switch p1, :pswitch_data_74

    goto :goto_70

    .line 976
    :pswitch_18
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name01:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_72

    .line 985
    :pswitch_23
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name04:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_72

    .line 991
    :pswitch_2e
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name06:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_72

    .line 997
    :pswitch_39
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name08:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_72

    .line 988
    :cond_44
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name05:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_72

    .line 982
    :cond_4f
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name03:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_72

    .line 979
    :cond_5a
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name02:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_72

    .line 994
    :cond_65
    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/commonbase/R$string;->nnp_track_scene_name07:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_72

    :cond_70
    :goto_70
    const-string p1, ""

    :goto_72
    return-object p1

    nop

    :pswitch_data_74
    .packed-switch 0x42
        :pswitch_39
        :pswitch_2e
        :pswitch_23
        :pswitch_18
    .end packed-switch
.end method

.method static synthetic lambda$sendCarMenu$38(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1216
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1217
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, "name"

    .line 1218
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1220
    :cond_10
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1b

    const-string p0, "type"

    .line 1221
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1223
    :cond_1b
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p0

    const-string p1, "SetControlSetSuc"

    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendOtherTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_24
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_24} :catch_25

    goto :goto_43

    :catch_25
    move-exception p0

    .line 1225
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    .line 1226
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "sendCarMenu error:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SRTrackUtils"

    invoke-static {p1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_43
    return-void
.end method

.method static synthetic lambda$sendTbtFloatingClose$37(Ljava/lang/String;J)V
    .registers 5

    .line 1184
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "reason"

    .line 1185
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "duration"

    .line 1186
    invoke-virtual {v0, p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1187
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p0

    const-string p1, "tbtFloatingClose"

    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_18
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_18} :catch_19

    goto :goto_37

    :catch_19
    move-exception p0

    .line 1189
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    .line 1190
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "sendTbtFloatingClose error:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SRTrackUtils"

    invoke-static {p1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_37
    return-void
.end method

.method private nnpStateDropout(Ljava/lang/String;J)V
    .registers 6

    .line 736
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 739
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QLcrFNVagxS7tRZVkRyjj2ACy5A;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QLcrFNVagxS7tRZVkRyjj2ACy5A;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method private nnpStatePause(Ljava/lang/String;J)V
    .registers 6

    .line 812
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 815
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$-7KbCoTuRFnSwvK7-cEVY1PlJzI;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$-7KbCoTuRFnSwvK7-cEVY1PlJzI;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method


# virtual methods
.method public accActive(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 186
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 189
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Bs-Cvc8B7rQHeCfGnx7yBfUtSnQ;

    invoke-direct {v1, p0, p1, p2}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Bs-Cvc8B7rQHeCfGnx7yBfUtSnQ;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public accDriveOff()V
    .registers 3

    .line 302
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 305
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$kJwCVDxHpm59ulPhyjqVdiCsTJw;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$kJwCVDxHpm59ulPhyjqVdiCsTJw;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public accDriveOffInhibition()V
    .registers 3

    .line 280
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 283
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PWhepHAQu6F4p87aRvGZqvfV1mk;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PWhepHAQu6F4p87aRvGZqvfV1mk;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public accEsc()V
    .registers 3

    .line 212
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 215
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$3ITcJ0TKOj-EAbG5_K31fajM_3c;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$3ITcJ0TKOj-EAbG5_K31fajM_3c;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public accNoOverride()V
    .registers 3

    .line 257
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 260
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$nTYXoKuQet5L3I7W6OJmBnkmyuw;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$nTYXoKuQet5L3I7W6OJmBnkmyuw;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public accOverride()V
    .registers 3

    .line 235
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 238
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$-w1CPCVtcY4VNQj2JwgRyhPtQ-g;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$-w1CPCVtcY4VNQj2JwgRyhPtQ-g;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public accTSRSpdLimitSet(Ljava/lang/String;)V
    .registers 4

    .line 349
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 352
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QOpGP-KcFzBWZLdCjG9aEyZsZa0;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QOpGP-KcFzBWZLdCjG9aEyZsZa0;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public accTakeOverReq(Ljava/lang/String;)V
    .registers 4

    .line 324
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 327
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$xxOJFgC6ow7jlEPUnIe-cP8esoI;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$xxOJFgC6ow7jlEPUnIe-cP8esoI;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public alcDanger(Ljava/lang/String;)V
    .registers 4

    .line 649
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 652
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$HCVkmgNDHaJz1U8BPW6g3_d9g2k;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$HCVkmgNDHaJz1U8BPW6g3_d9g2k;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public alcEsc()V
    .registers 3

    .line 625
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 628
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$kD0d077zlTgvM5f3YHpWywpHWNo;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$kD0d077zlTgvM5f3YHpWywpHWNo;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public dowWarnLevel3()V
    .registers 3

    .line 1115
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1118
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$3lztMPIwJB_4ziVkrZE3AGctLc8;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$3lztMPIwJB_4ziVkrZE3AGctLc8;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public dowWarnLevel3Position(Ljava/lang/String;)V
    .registers 4

    .line 1100
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1103
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/TrackingController$4;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/TrackingController$4;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public dowWarnLevel3Start()V
    .registers 3

    .line 1085
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1088
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/TrackingController$3;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/TrackingController$3;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;
    .registers 2

    .line 1197
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->mAdasTrackConfig:Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    if-nez v0, :cond_b

    .line 1198
    new-instance v0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->mAdasTrackConfig:Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    .line 1200
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->mAdasTrackConfig:Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    return-object v0
.end method

.method public synthetic lambda$accActive$0$TrackingController(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 190
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "status"

    .line 192
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "fail"

    .line 193
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    const-string p1, "reason"

    .line 194
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_17
    const-string p1, "acc_id"

    .line 196
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getStartAccId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 197
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 198
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "accActive"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 199
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_59

    const-string p1, "SRTrackUtils"

    .line 200
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "acc \u57cb\u70b9--ACC\u6fc0\u6d3b--"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_54
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_54} :catch_55

    goto :goto_59

    :catch_55
    move-exception p1

    .line 203
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_59
    :goto_59
    return-void
.end method

.method public synthetic lambda$accDriveOff$5$TrackingController()V
    .registers 5

    .line 306
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "acc_id"

    .line 308
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAccId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 309
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 310
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "accDriveOff"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 311
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_47

    const-string v1, "SRTrackUtils"

    .line 312
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "acc \u57cb\u70b9--\u9a7e\u9a76\u5458\u8d77\u6b65--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_42
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_42} :catch_43

    goto :goto_47

    :catch_43
    move-exception v0

    .line 315
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_47
    :goto_47
    return-void
.end method

.method public synthetic lambda$accDriveOffInhibition$4$TrackingController()V
    .registers 5

    .line 284
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "acc_id"

    .line 286
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAccId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 287
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 288
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "accDriveOffinhibition"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 289
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_47

    const-string v1, "SRTrackUtils"

    .line 290
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "acc \u57cb\u70b9--\u8d77\u6b65\u6291\u5236\u89e6\u53d1--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_42
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_42} :catch_43

    goto :goto_47

    :catch_43
    move-exception v0

    .line 293
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_47
    :goto_47
    return-void
.end method

.method public synthetic lambda$accEsc$1$TrackingController()V
    .registers 5

    .line 216
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "acc_id"

    .line 218
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAccId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 219
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 220
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "accEsc"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 221
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_47

    const-string v1, "SRTrackUtils"

    .line 222
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "acc \u57cb\u70b9--ACC\u7ed3\u675f\u9000\u51fa--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_42
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_42} :catch_43

    goto :goto_47

    :catch_43
    move-exception v0

    .line 225
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_47
    :goto_47
    return-void
.end method

.method public synthetic lambda$accNoOverride$3$TrackingController()V
    .registers 5

    .line 261
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "duration"

    .line 263
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAccOverrideDurationTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "acc_id"

    .line 264
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAccId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 265
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 266
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "accNooverride"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 267
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_54

    const-string v1, "SRTrackUtils"

    .line 268
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "acc \u57cb\u70b9--\u9a7e\u9a76\u5458\u8d85\u63a7\u7ed3\u675f--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_4f} :catch_50

    goto :goto_54

    :catch_50
    move-exception v0

    .line 271
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_54
    :goto_54
    return-void
.end method

.method public synthetic lambda$accOverride$2$TrackingController()V
    .registers 5

    .line 239
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "acc_id"

    .line 241
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAccId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 242
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 243
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "accOverride"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 244
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_47

    const-string v1, "SRTrackUtils"

    .line 245
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "acc \u57cb\u70b9--\u9a7e\u9a76\u5458\u8d85\u63a7--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_42
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_42} :catch_43

    goto :goto_47

    :catch_43
    move-exception v0

    .line 248
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_47
    :goto_47
    return-void
.end method

.method public synthetic lambda$accTSRSpdLimitSet$7$TrackingController(Ljava/lang/String;)V
    .registers 5

    .line 353
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "requireTime"

    .line 355
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAccTSRSpdLimitSetRequireTime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "status"

    .line 356
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "acc_id"

    .line 357
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAccId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 358
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 359
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string v1, "accTSRspdlimitset"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 360
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_59

    const-string p1, "SRTrackUtils"

    .line 361
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acc \u57cb\u70b9--\u9650\u901f\u5339\u914d\u786e\u8ba4--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_54
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_54} :catch_55

    goto :goto_59

    :catch_55
    move-exception p1

    .line 364
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_59
    :goto_59
    return-void
.end method

.method public synthetic lambda$accTakeOverReq$6$TrackingController(Ljava/lang/String;)V
    .registers 5

    .line 328
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "status"

    .line 330
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "acc_id"

    .line 331
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAccId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 332
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 333
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string v1, "accTakeoverreq"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 334
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_4c

    const-string p1, "SRTrackUtils"

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acc \u57cb\u70b9--\u8bf7\u6c42\u63a5\u7ba1--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_47
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_47} :catch_48

    goto :goto_4c

    :catch_48
    move-exception p1

    .line 338
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_4c
    :goto_4c
    return-void
.end method

.method public synthetic lambda$alcDanger$18$TrackingController(Ljava/lang/String;)V
    .registers 5

    .line 653
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "type"

    .line 655
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 656
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 657
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string v1, "alcDanger"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 658
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_3f

    const-string p1, "SRTrackUtils"

    .line 659
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pilot \u57cb\u70b9--ALC\u53d8\u9053\u5371\u9669--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3a
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_3a} :catch_3b

    goto :goto_3f

    :catch_3b
    move-exception p1

    .line 662
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public synthetic lambda$alcEsc$17$TrackingController()V
    .registers 5

    .line 629
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "pilot_id"

    .line 631
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 632
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 633
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "alcEsc"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 634
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_47

    const-string v1, "SRTrackUtils"

    .line 635
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pilot \u57cb\u70b9--ALC\u53d8\u9053\u9000\u51fa--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_42
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_42} :catch_43

    goto :goto_47

    :catch_43
    move-exception v0

    .line 638
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_47
    :goto_47
    return-void
.end method

.method public synthetic lambda$dowWarnLevel3$34$TrackingController()V
    .registers 5

    .line 1119
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "position"

    .line 1121
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getDowWarn3Position()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "duration"

    .line 1122
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getDowWarnLevel3DurationTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 1123
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1124
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "dowWarnLevel3"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 1125
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_54

    const-string v1, "SRTrackUtils"

    .line 1126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u62a5\u8b66 \u57cb\u70b9--DOW\u4e09\u7ea7\u62a5\u8b66--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_4f} :catch_50

    goto :goto_54

    :catch_50
    move-exception v0

    .line 1129
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_54
    :goto_54
    return-void
.end method

.method public synthetic lambda$nnpAutoLaneChangeCommand$27$TrackingController(J)V
    .registers 6

    .line 878
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 880
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "start_time"

    .line 881
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->stampToDateAdas(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 882
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 883
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "nnpAutoLaneChangeCommand"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_31} :catch_32

    goto :goto_36

    :catch_32
    move-exception p1

    .line 885
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_36
    return-void
.end method

.method public synthetic lambda$nnpDegrade2Pilot$23$TrackingController(DDJ)V
    .registers 10

    .line 783
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 785
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "position_longi"

    .line 786
    invoke-virtual {v0, v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string p1, "position_lat"

    .line 787
    invoke-virtual {v0, p1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string p1, "end_time"

    .line 788
    invoke-virtual {v0, p1, p5, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 789
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 790
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "degrade2Pilot"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_37} :catch_38

    goto :goto_3c

    :catch_38
    move-exception p1

    .line 792
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3c
    return-void
.end method

.method public synthetic lambda$nnpHandsOffEvent$30$TrackingController(I)V
    .registers 7

    .line 1015
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1017
    :try_start_5
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpHandsOffWarningStartTime()J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->getDurationTime(JJ)J

    move-result-wide v1

    const-string v3, "duration"

    .line 1018
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "nnp_id"

    .line 1019
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 1020
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1021
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    if-nez p1, :cond_41

    const-string p1, "nnpHandsOffOne"

    goto :goto_49

    :cond_41
    const/4 v2, 0x1

    if-ne p1, v2, :cond_47

    const-string p1, "nnpHandsOffTwo"

    goto :goto_49

    :cond_47
    const-string p1, "nnpHandsOffThree"

    :goto_49
    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 1022
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffWarningStart()V

    .line 1023
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_6e

    const-string p1, "SRTrackUtils"

    .line 1024
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pilot \u57cb\u70b9--\u8131\u624b\u62a5\u8b66\u63d0\u793a--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_69
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_69} :catch_6a

    goto :goto_6e

    :catch_6a
    move-exception p1

    .line 1027
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_6e
    :goto_6e
    return-void
.end method

.method public synthetic lambda$nnpHandsOffWarningStart$31$TrackingController()V
    .registers 2

    .line 1036
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    return-void
.end method

.method public synthetic lambda$nnpHighMapLimit$33$TrackingController()V
    .registers 4

    .line 1067
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 1069
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 1070
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1071
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "nnpHighMapLimit"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_28} :catch_29

    goto :goto_2d

    :catch_29
    move-exception v0

    .line 1073
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2d
    return-void
.end method

.method public synthetic lambda$nnpLaneChangeCommand$25$TrackingController(J)V
    .registers 6

    .line 836
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 838
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "start_time"

    .line 839
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->stampToDateAdas(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 840
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 841
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "nnpLaneChangeCommand"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_31} :catch_32

    goto :goto_36

    :catch_32
    move-exception p1

    .line 843
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_36
    return-void
.end method

.method public synthetic lambda$nnpLaneChangeCommandCancel$26$TrackingController(ZJ)V
    .registers 7

    .line 856
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 858
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "control_type"

    if-eqz p1, :cond_19

    const-string p1, "\u6309\u94ae\u63a7\u5236"

    goto :goto_1b

    :cond_19
    const-string p1, "\u65e0"

    .line 860
    :goto_1b
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "end_time"

    .line 861
    invoke-static {p2, p3}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->stampToDateAdas(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 862
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 863
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "nnpLaneChangeCommandCancel"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_3d} :catch_3e

    goto :goto_42

    :catch_3e
    move-exception p1

    .line 865
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_42
    return-void
.end method

.method public synthetic lambda$nnpLaneChangeOver$28$TrackingController(J)V
    .registers 6

    .line 899
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 901
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "end_time"

    .line 902
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->stampToDateAdas(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 903
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 904
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "nnpLaneChangeOver"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_31} :catch_32

    goto :goto_36

    :catch_32
    move-exception p1

    .line 906
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_36
    return-void
.end method

.method public synthetic lambda$nnpMissHighway$32$TrackingController()V
    .registers 4

    .line 1048
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 1050
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 1051
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1052
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "nnpMissHighway"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_28} :catch_29

    goto :goto_2d

    :catch_29
    move-exception v0

    .line 1054
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2d
    return-void
.end method

.method public synthetic lambda$nnpScene$29$TrackingController(I)V
    .registers 5

    .line 919
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 921
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "name"

    .line 922
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getSceneNameEP36(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_23

    :cond_1f
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getSceneName(I)Ljava/lang/String;

    move-result-object p1

    :goto_23
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 923
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 924
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string v1, "nnpScene"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_3c} :catch_3d

    goto :goto_41

    :catch_3d
    move-exception p1

    .line 926
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_41
    return-void
.end method

.method public synthetic lambda$nnpStateActive$20$TrackingController(JDD)V
    .registers 10

    .line 700
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 702
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getStartNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "start_time"

    .line 703
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->stampToDateAdas(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "position_longi"

    .line 704
    invoke-virtual {v0, p1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string p1, "position_lat"

    .line 705
    invoke-virtual {v0, p1, p5, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 706
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 707
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "nnpActive"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_3b} :catch_3c

    goto :goto_40

    :catch_3c
    move-exception p1

    .line 709
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_40
    return-void
.end method

.method public synthetic lambda$nnpStateCancel$22$TrackingController(J)V
    .registers 6

    .line 763
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 765
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "end_time"

    .line 766
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->stampToDateAdas(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 767
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 768
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "nnpCancel"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_31} :catch_32

    goto :goto_36

    :catch_32
    move-exception p1

    .line 770
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_36
    return-void
.end method

.method public synthetic lambda$nnpStateDropout$21$TrackingController(JLjava/lang/String;)V
    .registers 7

    .line 740
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 742
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "end_time"

    .line 743
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->stampToDateAdas(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 744
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 745
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    invoke-virtual {p1, v0, p3}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_2f} :catch_30

    goto :goto_34

    :catch_30
    move-exception p1

    .line 747
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_34
    return-void
.end method

.method public synthetic lambda$nnpStatePause$24$TrackingController(JLjava/lang/String;)V
    .registers 7

    .line 816
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "nnp_id"

    .line 818
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "start_time"

    .line 819
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->stampToDateAdas(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 820
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 821
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    invoke-virtual {p1, v0, p3}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_2f} :catch_30

    goto :goto_34

    :catch_30
    move-exception p1

    .line 823
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_34
    return-void
.end method

.method public synthetic lambda$nnpStatePush$19$TrackingController(J)V
    .registers 6

    .line 680
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "status"

    const-string v2, "\u786e\u8ba4"

    .line 682
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "duration"

    .line 683
    invoke-virtual {v0, v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 684
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 685
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "nnpPush"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_27} :catch_28

    goto :goto_2c

    :catch_28
    move-exception p1

    .line 687
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2c
    return-void
.end method

.method public synthetic lambda$pilotActive$8$TrackingController(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 389
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "status"

    .line 391
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "fail"

    .line 392
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    const-string p1, "reason"

    .line 393
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_17
    const-string p1, "pilot_id"

    .line 395
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getStartPilotId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 396
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 397
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string p2, "pilotActive"

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 398
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_59

    const-string p1, "SRTrackUtils"

    .line 399
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pilot \u57cb\u70b9--PILOT\u6fc0\u6d3b--"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_54
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_54} :catch_55

    goto :goto_59

    :catch_55
    move-exception p1

    .line 402
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_59
    :goto_59
    return-void
.end method

.method public synthetic lambda$pilotAlcActive$15$TrackingController()V
    .registers 5

    .line 583
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "adcs_name"

    .line 585
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 586
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "alcActive"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 587
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_3a

    const-string v1, "SRTrackUtils"

    .line 588
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pilot \u57cb\u70b9--ALC\u62e8\u6746\u53d8\u9053\u6fc0\u6d3b--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_35
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_35} :catch_36

    goto :goto_3a

    :catch_36
    move-exception v0

    .line 591
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3a
    :goto_3a
    return-void
.end method

.method public synthetic lambda$pilotAlcLaneChangeSuc$16$TrackingController(Ljava/lang/String;)V
    .registers 5

    .line 606
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "type"

    .line 608
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "pilot_id"

    .line 609
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 610
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 611
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string v1, "alcLaneChangeSuc"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 612
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_4c

    const-string p1, "SRTrackUtils"

    .line 613
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pilot \u57cb\u70b9--ALC\u53d8\u9053\u6210\u529f\u5e76\u7ed3\u675f--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_47
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_47} :catch_48

    goto :goto_4c

    :catch_48
    move-exception p1

    .line 616
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_4c
    :goto_4c
    return-void
.end method

.method public synthetic lambda$pilotEsc$11$TrackingController()V
    .registers 5

    .line 483
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "end_time"

    .line 485
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasCurrentTimeStamp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "pilot_id"

    .line 486
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 487
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 488
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "pilotEsc"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 489
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_54

    const-string v1, "SRTrackUtils"

    .line 490
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pilot \u57cb\u70b9--PILOT\u9000\u51fa--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_4f} :catch_50

    goto :goto_54

    :catch_50
    move-exception v0

    .line 493
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_54
    :goto_54
    return-void
.end method

.method public synthetic lambda$pilotHandsOffWarning$13$TrackingController(Ljava/lang/String;)V
    .registers 5

    .line 516
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "type"

    .line 518
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "start_time"

    .line 519
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotHandsOffWarningStartTime()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "end_time"

    .line 520
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasCurrentTimeStamp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "pilot_id"

    .line 521
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 522
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 523
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string v1, "pilotHandsOffWarning"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 524
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotHandsOffWarningStart()V

    .line 525
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_69

    const-string p1, "SRTrackUtils"

    .line 526
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pilot \u57cb\u70b9--\u8131\u624b\u62a5\u8b66\u63d0\u793a--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_64
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_64} :catch_65

    goto :goto_69

    :catch_65
    move-exception p1

    .line 529
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_69
    :goto_69
    return-void
.end method

.method public synthetic lambda$pilotHandsOffWarningStart$12$TrackingController()V
    .registers 2

    .line 505
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initPilotHandsOffWarningStartTime()V

    return-void
.end method

.method public synthetic lambda$pilotOverride$9$TrackingController()V
    .registers 5

    .line 416
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "start_time"

    .line 418
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotOverrideStartTime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "pilot_id"

    .line 419
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 420
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 421
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "pilotOverride"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 422
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_54

    const-string v1, "SRTrackUtils"

    .line 423
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pilot \u57cb\u70b9--override--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_4f} :catch_50

    goto :goto_54

    :catch_50
    move-exception v0

    .line 426
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_54
    :goto_54
    return-void
.end method

.method public synthetic lambda$pilotSuspend$10$TrackingController(Z)V
    .registers 5

    .line 457
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "start_time"

    .line 459
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotSuspendStartTime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p1, :cond_21

    const-string p1, "end_time"

    .line 461
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasCurrentTimeStamp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_21
    const-string p1, "pilot_id"

    .line 463
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 464
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 465
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string v1, "pilotSuspend"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 466
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_63

    const-string p1, "SRTrackUtils"

    .line 467
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pilot \u57cb\u70b9--PILOT\u6682\u505c--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5e
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5e} :catch_5f

    goto :goto_63

    :catch_5f
    move-exception p1

    .line 470
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_63
    :goto_63
    return-void
.end method

.method public synthetic lambda$pilotTakeOverReq$14$TrackingController(Ljava/lang/String;)V
    .registers 5

    .line 557
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "type"

    .line 559
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "start_time"

    .line 560
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotTakeOverReqTime()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "end_time"

    .line 561
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasCurrentTimeStamp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "pilot_id"

    .line 562
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getPilotId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adcs_name"

    .line 563
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 564
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object p1

    const-string v1, "pilotTakeoverreq"

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 565
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotTakeOverReqStart()V

    .line 566
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz p1, :cond_69

    const-string p1, "SRTrackUtils"

    .line 567
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pilot \u57cb\u70b9--\u8bf7\u6c42\u63a5\u7ba1\u63d0\u793a--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_64
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_64} :catch_65

    goto :goto_69

    :catch_65
    move-exception p1

    .line 570
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_69
    :goto_69
    return-void
.end method

.method public synthetic lambda$sasActive$36$TrackingController()V
    .registers 5

    .line 1163
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "duration"

    .line 1165
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getTsrSpeedWarnDurationTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "adcs_name"

    .line 1166
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1167
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "sasActive"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 1168
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_47

    const-string v1, "SRTrackUtils"

    .line 1169
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u62a5\u8b66 \u57cb\u70b9--TSR\u8d85\u901f\u62a5\u8b66\u6fc0\u6d3b--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_42
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_42} :catch_43

    goto :goto_47

    :catch_43
    move-exception v0

    .line 1172
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_47
    :goto_47
    return-void
.end method

.method public synthetic lambda$tsrActive$35$TrackingController()V
    .registers 5

    .line 1142
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "adcs_name"

    .line 1144
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1145
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v1

    const-string v2, "tsrActive"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendMapTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 1146
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->isLogOpen:Z

    if-eqz v1, :cond_3a

    const-string v1, "SRTrackUtils"

    .line 1147
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u62a5\u8b66 \u57cb\u70b9--TSR\u529f\u80fd\u6fc0\u6d3b--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_35
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_35} :catch_36

    goto :goto_3a

    :catch_36
    move-exception v0

    .line 1150
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3a
    :goto_3a
    return-void
.end method

.method public nnpAutoLaneChangeCommand(J)V
    .registers 5

    .line 874
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 877
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Mf9AgIzkkhK5XTpDpiXuZ05HAR0;

    invoke-direct {v1, p0, p1, p2}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Mf9AgIzkkhK5XTpDpiXuZ05HAR0;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpDegrade2Pilot(DDJ)V
    .registers 18

    move-object v8, p0

    .line 779
    iget-object v9, v8, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v9, :cond_6

    return-void

    .line 782
    :cond_6
    new-instance v10, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;

    move-object v0, v10

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move-wide/from16 v6, p5

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;DDJ)V

    invoke-interface {v9, v10}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpHandsOffEvent(I)V
    .registers 4

    .line 1011
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1014
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$T2wOvhp4MF-4LVwAoWFZkR1Vkjg;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$T2wOvhp4MF-4LVwAoWFZkR1Vkjg;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpHandsOffWarningStart()V
    .registers 3

    .line 1033
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1036
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$t0-GdJlrSa1p0HpIEWgM4C0Cr1U;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$t0-GdJlrSa1p0HpIEWgM4C0Cr1U;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpHighMapLimit()V
    .registers 3

    .line 1063
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1066
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$tKQfRe2g5XJCoR63bw36Qhzh4Fs;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$tKQfRe2g5XJCoR63bw36Qhzh4Fs;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpLaneChangeCommand(J)V
    .registers 5

    .line 832
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 835
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$lvBts4XYHyVxXjtsWfXJWee2esk;

    invoke-direct {v1, p0, p1, p2}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$lvBts4XYHyVxXjtsWfXJWee2esk;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpLaneChangeCommandCancel(ZJ)V
    .registers 6

    .line 852
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 855
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PGt7qHw83ycgpgYequ-qBAkLhgU;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PGt7qHw83ycgpgYequ-qBAkLhgU;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;ZJ)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpLaneChangeOver(J)V
    .registers 5

    .line 895
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 898
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$IZhIWSZ-SnYkiyeCtAvh_Vj7PeE;

    invoke-direct {v1, p0, p1, p2}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$IZhIWSZ-SnYkiyeCtAvh_Vj7PeE;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpMissHighway()V
    .registers 3

    .line 1044
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1047
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$WC9wrgE1TTpLgnMM5mOZmZaxohw;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$WC9wrgE1TTpLgnMM5mOZmZaxohw;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpScene(I)V
    .registers 4

    .line 915
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 918
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$sy3j5cbWtJdjJXNiLzbdFHcsCTk;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$sy3j5cbWtJdjJXNiLzbdFHcsCTk;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpStateActive(JDD)V
    .registers 18

    move-object v8, p0

    .line 696
    iget-object v9, v8, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v9, :cond_6

    return-void

    .line 699
    :cond_6
    new-instance v10, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$bf78pNr2hspmFvjXUowefth9wKA;

    move-object v0, v10

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move-wide/from16 v6, p5

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$bf78pNr2hspmFvjXUowefth9wKA;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;JDD)V

    invoke-interface {v9, v10}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpStateCancel(J)V
    .registers 5

    .line 756
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 759
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_c

    return-void

    .line 762
    :cond_c
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$wqdLVNSN78B47nAPTcKjDApbIUE;

    invoke-direct {v1, p0, p1, p2}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$wqdLVNSN78B47nAPTcKjDApbIUE;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public nnpStateDropoutByUser(J)V
    .registers 4

    const-string v0, "nnpDropoutByUser"

    .line 732
    invoke-direct {p0, v0, p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropout(Ljava/lang/String;J)V

    return-void
.end method

.method public nnpStateDropoutFault(J)V
    .registers 4

    const-string v0, "nnpDropoutFault"

    .line 718
    invoke-direct {p0, v0, p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropout(Ljava/lang/String;J)V

    return-void
.end method

.method public nnpStateDropoutHandsOff(J)V
    .registers 4

    const-string v0, "nnpDropoutHandsOff"

    .line 725
    invoke-direct {p0, v0, p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropout(Ljava/lang/String;J)V

    return-void
.end method

.method public nnpStatePauseEnd(J)V
    .registers 4

    const-string v0, "nnpPauseEnd"

    .line 808
    invoke-direct {p0, v0, p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePause(Ljava/lang/String;J)V

    return-void
.end method

.method public nnpStatePauseStart(J)V
    .registers 4

    const-string v0, "nnpPauseStart"

    .line 801
    invoke-direct {p0, v0, p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePause(Ljava/lang/String;J)V

    return-void
.end method

.method public nnpStatePush(ZJ)V
    .registers 5

    .line 673
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_7

    return-void

    .line 676
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez p1, :cond_c

    return-void

    .line 679
    :cond_c
    new-instance v0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$in9uDhoY2MkgcNvgvAWVi3-Sv3Q;

    invoke-direct {v0, p0, p2, p3}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$in9uDhoY2MkgcNvgvAWVi3-Sv3Q;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;J)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotActive(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 385
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 388
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jDXebn89vWHs7b_W43HjcFHArk8;

    invoke-direct {v1, p0, p1, p2}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jDXebn89vWHs7b_W43HjcFHArk8;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotAlcActive()V
    .registers 3

    .line 579
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 582
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$p1bsEaJsNZZjdBd8w74nNNuVN1Q;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$p1bsEaJsNZZjdBd8w74nNNuVN1Q;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotAlcLaneChangeSuc(Ljava/lang/String;)V
    .registers 4

    .line 602
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 605
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Wbe0qme7MbbhdBDpXjz8BbxNEOM;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Wbe0qme7MbbhdBDpXjz8BbxNEOM;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotEsc()V
    .registers 3

    .line 479
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 482
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$2XxUafvK4UX5dqe0HFmLKLtM99s;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$2XxUafvK4UX5dqe0HFmLKLtM99s;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotHandsOffWarning(Ljava/lang/String;)V
    .registers 4

    .line 512
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 515
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$9ix65lrBMQG2_822J9PbXvqMsN8;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$9ix65lrBMQG2_822J9PbXvqMsN8;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotHandsOffWarningStart()V
    .registers 3

    .line 502
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 505
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$o9lWI4OKqh7dFEzhsbzVH0C9PLg;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$o9lWI4OKqh7dFEzhsbzVH0C9PLg;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotOverride()V
    .registers 3

    .line 412
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 415
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$AWCmzoy5nYGB1uC2mwMmBVqfRb8;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$AWCmzoy5nYGB1uC2mwMmBVqfRb8;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotSuspend(Z)V
    .registers 4

    .line 453
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 456
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$WkWBb1b69UMkWSverhUZQjq5yMg;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$WkWBb1b69UMkWSverhUZQjq5yMg;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotSuspendStart()V
    .registers 3

    .line 435
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 438
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/TrackingController$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/TrackingController$1;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotTakeOverReq(Ljava/lang/String;)V
    .registers 4

    .line 553
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 556
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jZXKlZOQDPIbHMTA-OVzII4_Z1Q;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jZXKlZOQDPIbHMTA-OVzII4_Z1Q;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public pilotTakeOverReqStart()V
    .registers 3

    .line 538
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 541
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/TrackingController$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/TrackingController$2;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public sasActive()V
    .registers 3

    .line 1159
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1162
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$oZB1-TOvwjl8NG4h9vpIER2xgCg;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$oZB1-TOvwjl8NG4h9vpIER2xgCg;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public sendCarMenu(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1211
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1214
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$FGf9gs1zcB4uR7zr71UVirS4t1E;

    invoke-direct {v1, p1, p2}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$FGf9gs1zcB4uR7zr71UVirS4t1E;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public sendTbtFloatingClose(Ljava/lang/String;J)V
    .registers 6

    .line 1179
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1182
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Cch4KhaNTAkULNRBrOwpZDfdC4k;

    invoke-direct {v1, p1, p2, p3}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Cch4KhaNTAkULNRBrOwpZDfdC4k;-><init>(Ljava/lang/String;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public tsrActive()V
    .registers 3

    .line 1138
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 1141
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$6CT0AHLE90yga8oLB8jwOKB34ZI;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$6CT0AHLE90yga8oLB8jwOKB34ZI;-><init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method
