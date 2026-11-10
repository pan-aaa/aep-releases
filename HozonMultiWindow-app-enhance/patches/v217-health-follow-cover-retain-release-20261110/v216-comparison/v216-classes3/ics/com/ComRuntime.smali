.class public Lics/com/ComRuntime;
.super Ljava/lang/Object;
.source "ComRuntime.java"


# direct methods
.method public static Init()V
    .registers 0

    .line 41
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    .line 42
    invoke-static {}, Lap_datatype_package/ics/si_adasdataservice/v0/si_adasdataservice_manifest;->OnInit()V

    .line 43
    invoke-static {}, Lap_datatype_package/ics/si_premservice/v0/si_premservice_manifest;->OnInit()V

    return-void
.end method
