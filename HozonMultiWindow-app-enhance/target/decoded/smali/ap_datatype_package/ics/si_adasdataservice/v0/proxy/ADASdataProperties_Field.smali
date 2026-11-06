.class public Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;
.super Ljava/lang/Object;
.source "ADASdataProperties_Field.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;,
        Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldObject;
    }
.end annotation


# instance fields
.field private idx:I

.field private instance:Lics/com/runtime/ComProxyInstance;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILics/com/runtime/ComProxyInstance;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p3, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->instance:Lics/com/runtime/ComProxyInstance;

    .line 52
    iput p2, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->idx:I

    .line 54
    new-instance p1, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$1;

    invoke-direct {p1, p0, p2}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$1;-><init>(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;I)V

    invoke-virtual {p3, p2, p1}, Lics/com/runtime/ComProxyInstance;->setFieldGetResponseCallback(ILics/com/runtime/ComProxyResponseCallback;)V

    return-void
.end method

.method static synthetic access$000(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;)Lics/com/runtime/ComProxyInstance;
    .locals 0

    .line 44
    iget-object p0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->instance:Lics/com/runtime/ComProxyInstance;

    return-object p0
.end method

.method static synthetic access$100(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;)I
    .locals 0

    .line 44
    iget p0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->idx:I

    return p0
.end method


# virtual methods
.method public SetReceiveHandler(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;)V
    .locals 3

    .line 86
    iget-object v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->instance:Lics/com/runtime/ComProxyInstance;

    iget v1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->idx:I

    new-instance v2, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$2;

    invoke-direct {v2, p0, p1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$2;-><init>(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;)V

    invoke-virtual {v0, v1, v2}, Lics/com/runtime/ComProxyInstance;->setFieldNotifyCallback(ILics/com/runtime/ComProxyNotifyCallback;)V

    return-void
.end method

.method public SetSubscriptionStateChangeHandler(Lics/com/runtime/ComProxySubscribedStateChangedCallback;)V
    .locals 2

    .line 103
    iget-object v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->instance:Lics/com/runtime/ComProxyInstance;

    iget v1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->idx:I

    invoke-virtual {v0, v1, p1}, Lics/com/runtime/ComProxyInstance;->setFieldSubscribedStateChangedCallback(ILics/com/runtime/ComProxySubscribedStateChangedCallback;)V

    return-void
.end method

.method public Subscribe()V
    .locals 2

    .line 81
    iget-object v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->instance:Lics/com/runtime/ComProxyInstance;

    iget v1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->idx:I

    invoke-virtual {v0, v1}, Lics/com/runtime/ComProxyInstance;->subscribeField(I)V

    return-void
.end method

.method public UnSubscribe()V
    .locals 2

    .line 113
    iget-object v0, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->instance:Lics/com/runtime/ComProxyInstance;

    iget v1, p0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->idx:I

    invoke-virtual {v0, v1}, Lics/com/runtime/ComProxyInstance;->unsubscribeField(I)V

    return-void
.end method
