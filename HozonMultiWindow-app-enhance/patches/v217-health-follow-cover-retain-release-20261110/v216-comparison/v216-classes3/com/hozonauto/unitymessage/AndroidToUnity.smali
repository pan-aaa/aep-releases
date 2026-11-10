.class public Lcom/hozonauto/unitymessage/AndroidToUnity;
.super Ljava/lang/Object;
.source "AndroidToUnity.java"


# static fields
.field static TAG:Ljava/lang/String; = "UnityMessage"

.field private static sendObjectToUnity:Lcom/hozonauto/unitymessage/SendObjectToUnity;

.field private static sendStringToUnity:Lcom/hozonauto/unitymessage/SendStringToUnity;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static InitInterface(Lcom/hozonauto/unitymessage/SendStringToUnity;Lcom/hozonauto/unitymessage/SendObjectToUnity;)V
    .registers 2

    .line 11
    sput-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendStringToUnity:Lcom/hozonauto/unitymessage/SendStringToUnity;

    .line 12
    sput-object p1, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendObjectToUnity:Lcom/hozonauto/unitymessage/SendObjectToUnity;

    return-void
.end method

.method public static SendObjToUnity(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    .line 38
    sget-object v0, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendObjectToUnity:Lcom/hozonauto/unitymessage/SendObjectToUnity;

    if-eqz v0, :cond_c

    .line 40
    invoke-interface {v0, p0, p1}, Lcom/hozonauto/unitymessage/SendObjectToUnity;->SendMsgToUnity(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1b

    .line 44
    :cond_c
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "sendObjectToUnity is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1b

    .line 49
    :cond_14
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "intent or message is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1b
    return-void
.end method

.method public static SendStrToUnity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    .line 19
    sget-object v0, Lcom/hozonauto/unitymessage/AndroidToUnity;->sendStringToUnity:Lcom/hozonauto/unitymessage/SendStringToUnity;

    if-eqz v0, :cond_c

    .line 21
    invoke-interface {v0, p0, p1}, Lcom/hozonauto/unitymessage/SendStringToUnity;->SendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1b

    .line 25
    :cond_c
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "sendStringToUnity is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1b

    .line 30
    :cond_14
    sget-object p0, Lcom/hozonauto/unitymessage/AndroidToUnity;->TAG:Ljava/lang/String;

    const-string p1, "intent or message is null!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1b
    return-void
.end method
