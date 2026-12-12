.class public Lcom/hozonauto/unitymessage/AndroidToUnity;
.super Ljava/lang/Object;
.source "AndroidToUnity.java"


# static fields
.field static TAG:Ljava/lang/String; = "UnityMessage"

.field private static sendObjectToUnity:Lcom/hozonauto/unitymessage/SendObjectToUnity;

.field private static sendStringToUnity:Lcom/hozonauto/unitymessage/SendStringToUnity;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static InitInterface(Lcom/hozonauto/unitymessage/SendStringToUnity;Lcom/hozonauto/unitymessage/SendObjectToUnity;)V
    .locals 0

    .line 11
    sput-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendStringToUnity:Lcom/hozonauto/unitymessage/SendStringToUnity;

    .line 12
    sput-object p1, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendObjectToUnity:Lcom/hozonauto/unitymessage/SendObjectToUnity;

    return-void
.end method

.method public static SendObjToUnity(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 38
    sget-object v0, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendObjectToUnity:Lcom/hozonauto/unitymessage/SendObjectToUnity;

    if-eqz v0, :cond_0

    .line 40
    # ego_probe_begin
    :ego_probe_bridgeCall121_start
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->bridgeCall121(Ljava/lang/String;Ljava/lang/Object;)V
    :ego_probe_bridgeCall121_end
    .catch Ljava/lang/Throwable; {:ego_probe_bridgeCall121_start .. :ego_probe_bridgeCall121_end} :ego_probe_bridgeCall121_caught
    goto :ego_probe_bridgeCall121_done
    :ego_probe_bridgeCall121_caught
    goto :ego_probe_bridgeCall121_done
    :ego_probe_bridgeCall121_done
    # ego_probe_end
    invoke-interface {v0, p0, p1}, Lcom/hozonauto/unitymessage/SendObjectToUnity;->SendMsgToUnity(Ljava/lang/String;Ljava/lang/Object;)V
    # ego_probe_begin
    :ego_probe_bridgeReturn121_start
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->bridgeReturn121(Ljava/lang/String;Ljava/lang/Object;)V
    :ego_probe_bridgeReturn121_end
    .catch Ljava/lang/Throwable; {:ego_probe_bridgeReturn121_start .. :ego_probe_bridgeReturn121_end} :ego_probe_bridgeReturn121_caught
    goto :ego_probe_bridgeReturn121_done
    :ego_probe_bridgeReturn121_caught
    goto :ego_probe_bridgeReturn121_done
    :ego_probe_bridgeReturn121_done
    # ego_probe_end

    goto :goto_0

    .line 44
    :cond_0
    # ego_probe_begin
    :ego_probe_bridgeMissing121_start
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->bridgeMissing121(Ljava/lang/String;Ljava/lang/Object;)V
    :ego_probe_bridgeMissing121_end
    .catch Ljava/lang/Throwable; {:ego_probe_bridgeMissing121_start .. :ego_probe_bridgeMissing121_end} :ego_probe_bridgeMissing121_caught
    goto :ego_probe_bridgeMissing121_done
    :ego_probe_bridgeMissing121_caught
    goto :ego_probe_bridgeMissing121_done
    :ego_probe_bridgeMissing121_done
    # ego_probe_end
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "sendObjectToUnity is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 49
    :cond_1
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "intent or message is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static SendStrToUnity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 19
    sget-object v0, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendStringToUnity:Lcom/hozonauto/unitymessage/SendStringToUnity;

    if-eqz v0, :cond_0

    .line 21
    invoke-interface {v0, p0, p1}, Lcom/hozonauto/unitymessage/SendStringToUnity;->SendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 25
    :cond_0
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "sendStringToUnity is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 30
    :cond_1
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "intent or message is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
