.class Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$2;
.super Ljava/lang/Object;
.source "ADASdataProperties_Field.java"

# interfaces
.implements Lics/com/runtime/ComProxyNotifyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->SetReceiveHandler(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

.field final synthetic val$callback:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;


# direct methods
.method constructor <init>(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$2;->this$0:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    iput-object p2, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$2;->val$callback:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCall([B)V
    .locals 4

    .line 89
    iget-object v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$2;->this$0:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    invoke-static {v0}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->access$100(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;)I

    move-result v0

    iget-object v1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$2;->this$0:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    invoke-static {v1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->access$000(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;)Lics/com/runtime/ComProxyInstance;

    move-result-object v1

    invoke-static {}, Lics/com/TransformPropsObj;->instance()Lics/com/TransformPropsObj;

    move-result-object v2

    iget-object v2, v2, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    const-class v3, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldObject;

    invoke-static {v0, v1, p1, v2, v3}, Lics/com/runtime/Proxy;->executeRRMethodAsyncResponse(ILics/com/runtime/ComProxyInstance;[BLics/com/serialization/api/TransformProperty;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldObject;

    .line 90
    iget-object v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$2;->val$callback:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;

    iget-object p1, p1, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldObject;->value:Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;

    invoke-interface {v0, p1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;->OnCall(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

    return-void
.end method

.method public onError(Lics/com/runtime/ErrorCode;)V
    .locals 1

    .line 96
    iget-object v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$2;->val$callback:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;

    invoke-interface {v0, p1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;->OnError(Lics/com/runtime/ErrorCode;)V

    return-void
.end method
