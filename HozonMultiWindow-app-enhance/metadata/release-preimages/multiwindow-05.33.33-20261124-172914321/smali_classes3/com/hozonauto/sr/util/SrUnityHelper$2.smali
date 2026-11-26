.class Lcom/hozonauto/sr/util/SrUnityHelper$2;
.super Ljava/lang/Object;
.source "SrUnityHelper.java"

# interfaces
.implements Lcom/hozonauto/commonbase/carservice/adas/ADASListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/sr/util/SrUnityHelper;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/sr/util/SrUnityHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/sr/util/SrUnityHelper;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper$2;->this$0:Lcom/hozonauto/sr/util/SrUnityHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$getData$0(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .locals 1

    .line 139
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

    return-void
.end method


# virtual methods
.method public getData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .locals 11

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfCallback()J
    move-result-wide v4

    .line 136
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSRCallback(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper$2;->this$0:Lcom/hozonauto/sr/util/SrUnityHelper;

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->observeGate(Ljava/lang/Object;Z)J

    move-result-wide v2

    if-nez v0, :cond_0

    invoke-static {v4, v5}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfCallbackEnd(J)V
    return-void

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper$2;->this$0:Lcom/hozonauto/sr/util/SrUnityHelper;

    iget-object v0, v0, Lcom/hozonauto/sr/util/SrUnityHelper;->executorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$2$t51go0dknp6KE2Qf4VUzDxllK5o;

    invoke-direct {v1, p1}, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$2$t51go0dknp6KE2Qf4VUzDxllK5o;-><init>(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

    move-object v6, p1
    move-wide v7, v2
    move-wide v9, v4
    move-object v5, v1
    invoke-static/range {v5 .. v10}, Lcom/hozonauto/multiwindow/collection/NavCollector;->wrap(Ljava/lang/Runnable;Ljava/lang/Object;JJ)Ljava/lang/Runnable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    invoke-static {v9, v10}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfCallbackEnd(J)V
    return-void
.end method
