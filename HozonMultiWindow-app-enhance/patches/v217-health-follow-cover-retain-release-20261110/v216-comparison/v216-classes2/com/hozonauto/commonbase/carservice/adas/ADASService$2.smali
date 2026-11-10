.class Lcom/hozonauto/commonbase/carservice/adas/ADASService$2;
.super Ljava/lang/Object;
.source "ADASService.java"

# interfaces
.implements Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/carservice/adas/ADASService;->subscribe()V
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

    .line 116
    iput-object p1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$2;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnCall(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .registers 4

    if-eqz p1, :cond_1c

    .line 120
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$2;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-static {v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$600(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/carservice/adas/ADASListener;

    .line 121
    invoke-interface {v1, p1}, Lcom/hozonauto/commonbase/carservice/adas/ADASListener;->getData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

    goto :goto_c

    :cond_1c
    return-void
.end method

.method public OnError(Lics/com/runtime/ErrorCode;)V
    .registers 4

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onError, errorCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "zfADASService"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
