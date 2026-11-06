.class public Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;
.super Ljava/lang/Object;
.source "SI_ADASdataServiceProxy.java"


# instance fields
.field public ADASdataProperties_Field:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

.field private instance:Lics/com/runtime/ComProxyInstance;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/os/Looper;)V
    .locals 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lics/com/runtime/InstanceHandle;

    const-string v1, "si_adasdataservice_0_0"

    invoke-direct {v0, v1, p1}, Lics/com/runtime/InstanceHandle;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    new-instance p1, Lics/com/runtime/ComProxyInstance;

    invoke-direct {p1, v0, p2}, Lics/com/runtime/ComProxyInstance;-><init>(Lics/com/runtime/InstanceHandle;Landroid/os/Looper;)V

    iput-object p1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->instance:Lics/com/runtime/ComProxyInstance;

    .line 46
    new-instance p2, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    const-string v0, "ADASdataProperties_Field"

    invoke-virtual {p1, v0}, Lics/com/runtime/ComProxyInstance;->getFieldIndex(Ljava/lang/String;)I

    move-result p1

    iget-object v1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->instance:Lics/com/runtime/ComProxyInstance;

    invoke-direct {p2, v0, p1, v1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;-><init>(Ljava/lang/String;ILics/com/runtime/ComProxyInstance;)V

    iput-object p2, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->ADASdataProperties_Field:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    return-void
.end method

.method public static StartFindService(Ljava/lang/String;Lics/com/runtime/FindHandleCallback;Landroid/os/Looper;)Lics/com/runtime/FindHandle;
    .locals 2

    .line 57
    new-instance v0, Lics/com/runtime/InstanceHandle;

    const-string v1, "si_adasdataservice_0_0"

    invoke-direct {v0, v1, p0}, Lics/com/runtime/InstanceHandle;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-static {v0, p1, p2}, Lics/com/runtime/ComProxyInstance;->startFindService(Lics/com/runtime/InstanceHandle;Lics/com/runtime/FindHandleCallback;Landroid/os/Looper;)Lics/com/runtime/FindHandle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public start()V
    .locals 1

    .line 79
    iget-object v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->instance:Lics/com/runtime/ComProxyInstance;

    invoke-virtual {v0}, Lics/com/runtime/ComProxyInstance;->start()V

    return-void
.end method

.method public stop()V
    .locals 1

    .line 84
    iget-object v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->instance:Lics/com/runtime/ComProxyInstance;

    invoke-virtual {v0}, Lics/com/runtime/ComProxyInstance;->stop()V

    return-void
.end method
