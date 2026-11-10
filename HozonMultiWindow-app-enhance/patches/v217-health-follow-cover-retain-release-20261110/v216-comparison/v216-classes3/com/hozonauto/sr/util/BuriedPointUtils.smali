.class public Lcom/hozonauto/sr/util/BuriedPointUtils;
.super Ljava/lang/Object;
.source "BuriedPointUtils.java"


# direct methods
.method public static buildSRPointData(Lcom/hozonauto/sr/bean/BuriedPointData;)V
    .registers 5

    if-eqz p0, :cond_3b

    .line 25
    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "adcs_name"

    .line 26
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getAdasType(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 27
    iget-object v1, p0, Lcom/hozonauto/sr/bean/BuriedPointData;->keys:[Ljava/lang/String;

    if-eqz v1, :cond_31

    iget-object v1, p0, Lcom/hozonauto/sr/bean/BuriedPointData;->keys:[Ljava/lang/String;

    array-length v1, v1

    if-lez v1, :cond_31

    const/4 v1, 0x0

    .line 28
    :goto_1e
    iget-object v2, p0, Lcom/hozonauto/sr/bean/BuriedPointData;->keys:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_31

    .line 29
    iget-object v2, p0, Lcom/hozonauto/sr/bean/BuriedPointData;->keys:[Ljava/lang/String;

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/hozonauto/sr/bean/BuriedPointData;->values:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    .line 32
    :cond_31
    iget-object p0, p0, Lcom/hozonauto/sr/bean/BuriedPointData;->name:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/BuriedPointUtils;->insertPointConfig(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_36
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_36} :catch_37

    goto :goto_3b

    :catch_37
    move-exception p0

    .line 34
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3b
    :goto_3b
    return-void
.end method

.method public static insertPointConfig(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 3

    .line 19
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->sendDockTrack(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
