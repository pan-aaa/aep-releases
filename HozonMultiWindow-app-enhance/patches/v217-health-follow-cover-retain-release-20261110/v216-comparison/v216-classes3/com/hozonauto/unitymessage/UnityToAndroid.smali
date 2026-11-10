.class public Lcom/hozonauto/unitymessage/UnityToAndroid;
.super Ljava/lang/Object;
.source "UnityToAndroid.java"


# static fields
.field private static unityMessageListener:Lcom/hozonauto/unitymessage/UnityMessageListener;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static BindListener(Lcom/hozonauto/unitymessage/UnityMessageListener;)V
    .registers 1

    .line 15
    sput-object p0, Lcom/hozonauto/unitymessage/UnityToAndroid;->unityMessageListener:Lcom/hozonauto/unitymessage/UnityMessageListener;

    return-void
.end method

.method public static SendMessageToAndroid(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 8
    sget-object v0, Lcom/hozonauto/unitymessage/UnityToAndroid;->unityMessageListener:Lcom/hozonauto/unitymessage/UnityMessageListener;

    if-eqz v0, :cond_9

    .line 9
    invoke-interface {v0, p0, p1}, Lcom/hozonauto/unitymessage/UnityMessageListener;->OnReceiveMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method
