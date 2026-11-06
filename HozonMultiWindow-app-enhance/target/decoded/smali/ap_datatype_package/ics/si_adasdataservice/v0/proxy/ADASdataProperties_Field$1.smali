.class Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$1;
.super Ljava/lang/Object;
.source "ADASdataProperties_Field.java"

# interfaces
.implements Lics/com/runtime/ComProxyResponseCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;-><init>(Ljava/lang/String;ILics/com/runtime/ComProxyInstance;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;I)V
    .locals 0

    .line 54
    iput-object p1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$1;->this$0:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    iput p2, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCall([BLics/com/runtime/PromiseTag;)V
    .locals 4

    .line 57
    iget v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$1;->val$idx:I

    iget-object v1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$1;->this$0:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    invoke-static {v1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->access$000(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;)Lics/com/runtime/ComProxyInstance;

    move-result-object v1

    invoke-static {}, Lics/com/TransformPropsObj;->instance()Lics/com/TransformPropsObj;

    move-result-object v2

    iget-object v2, v2, Lics/com/TransformPropsObj;->AP_SOME_IP_Transformer:Lics/com/serialization/api/TransformProperty;

    const-class v3, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldObject;

    invoke-static {v0, v1, p1, v2, v3}, Lics/com/runtime/Proxy;->executeRRMethodAsyncResponse(ILics/com/runtime/ComProxyInstance;[BLics/com/serialization/api/TransformProperty;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldObject;

    .line 58
    iget-object p2, p2, Lics/com/runtime/PromiseTag;->promise:Lics/com/runtime/utils/concurrent/Promise;

    iget-object p1, p1, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldObject;->value:Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;

    invoke-virtual {p2, p1}, Lics/com/runtime/utils/concurrent/Promise;->setValue(Ljava/lang/Object;)Lics/com/runtime/utils/concurrent/Promise;

    return-void
.end method

.method public onError(Lics/com/runtime/ErrorCode;Lics/com/runtime/PromiseTag;)V
    .locals 2

    .line 64
    iget-object p2, p2, Lics/com/runtime/PromiseTag;->promise:Lics/com/runtime/utils/concurrent/Promise;

    new-instance v0, Lics/com/runtime/ErrorException;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v0, p1, v1}, Lics/com/runtime/ErrorException;-><init>(Lics/com/runtime/ErrorCode;[Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Lics/com/runtime/utils/concurrent/Promise;->setError(Ljava/lang/Throwable;)Lics/com/runtime/utils/concurrent/Promise;

    return-void
.end method
