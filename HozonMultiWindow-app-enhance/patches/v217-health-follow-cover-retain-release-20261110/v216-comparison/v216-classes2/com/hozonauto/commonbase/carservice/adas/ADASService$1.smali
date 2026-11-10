.class Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;
.super Ljava/lang/Object;
.source "ADASService.java"

# interfaces
.implements Lics/com/runtime/FindHandleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/carservice/adas/ADASService;->findAdasDataService()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged([Ljava/lang/String;)V
    .registers 6

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-----findAdasDataService()-----onChanged findResult: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zfADASService"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_ad

    .line 75
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$100(Lcom/hozonauto/commonbase/carservice/adas/ADASService;[Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_a5

    .line 77
    iget-object p1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-static {p1}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$200(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    move-result-object p1

    invoke-static {p1}, Lics/com/runtime/utils/CheckUtil;->isNull(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_59

    const-string p1, "zfADASService"

    const-string v0, "findAdasDataService -> create AdasDataService proxy start"

    .line 78
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    iget-object p1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    new-instance v0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    invoke-static {}, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->getInstance()Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->getLooper()Landroid/os/Looper;

    move-result-object v1

    const-string v2, "1"

    invoke-direct {v0, v2, v1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$202(Lcom/hozonauto/commonbase/carservice/adas/ADASService;Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;)Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    .line 80
    iget-object p1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->startObserve()V

    const-string p1, "zfADASService"

    const-string v0, "findAdasDataService -> create AdasDataService proxy end"

    .line 81
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_60

    :cond_59
    const-string p1, "zfADASService"

    const-string v0, "mAdasProxy is initialized"

    .line 83
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    :goto_60
    iget-object p1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-static {p1}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$300(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 86
    :try_start_67
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-static {v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$400(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)I

    move-result v0

    if-eqz v0, :cond_99

    const-string v0, "zfADASService"

    .line 87
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "need subscribe as state is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-static {v2}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$400(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_87

    const-string v2, "SUBSCRIBE_PENDING"

    goto :goto_89

    :cond_87
    const-string v2, "NOT_SUBSCRIBED"

    :goto_89
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-static {v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$500(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)V

    goto :goto_a0

    :cond_99
    const-string v0, "zfADASService"

    const-string v1, "-----findAdasDataService()-----onChanged subscribe state is SUBSCRIBED"

    .line 91
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    :goto_a0
    monitor-exit p1

    goto :goto_b4

    :catchall_a2
    move-exception v0

    monitor-exit p1
    :try_end_a4
    .catchall {:try_start_67 .. :try_end_a4} :catchall_a2

    throw v0

    :cond_a5
    const-string p1, "zfADASService"

    const-string v0, "-----findAdasDataService()-----onChanged parse findResult: SERVICE_NOT_FOUND"

    .line 95
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b4

    :cond_ad
    const-string p1, "zfADASService"

    const-string v0, "AdasDataService onChanged findResult is null"

    .line 98
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_b4
    return-void
.end method
