.class public Lcom/hozonauto/netahome/dockcard/util/BuriedPointUtils;
.super Ljava/lang/Object;
.source "BuriedPointUtils.java"


# direct methods
.method public static insertPointConfig(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 3

    .line 17
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
