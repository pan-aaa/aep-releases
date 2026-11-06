.class public final Lcom/hozon/unityplugin/UnityPlugin;
.super Ljava/lang/Object;
.source "UnityPlugin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/unityplugin/UnityPlugin$IAndroidMsgReciever;
    }
.end annotation


# static fields
.field private static plugin:Lcom/hozon/unityplugin/UnityPlugin;

.field public static themeStr:Ljava/lang/String;


# instance fields
.field private msgReciever:Lcom/hozon/unityplugin/UnityPlugin$IAndroidMsgReciever;

.field private msgSender:Lcom/hozon/unityplugin/IAndroidMsgSender;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    sput-object p0, Lcom/hozon/unityplugin/UnityPlugin;->plugin:Lcom/hozon/unityplugin/UnityPlugin;

    return-void
.end method

.method public static GetInstance()Lcom/hozon/unityplugin/UnityPlugin;
    .locals 1

    .line 23
    sget-object v0, Lcom/hozon/unityplugin/UnityPlugin;->plugin:Lcom/hozon/unityplugin/UnityPlugin;

    if-nez v0, :cond_0

    .line 24
    invoke-static {}, Lcom/hozon/unityplugin/UnityPlugin;->InitUnityPlugin()V

    .line 26
    :cond_0
    sget-object v0, Lcom/hozon/unityplugin/UnityPlugin;->plugin:Lcom/hozon/unityplugin/UnityPlugin;

    return-object v0
.end method

.method public static InitUnityPlugin()V
    .locals 1

    .line 18
    new-instance v0, Lcom/hozon/unityplugin/UnityPlugin;

    invoke-direct {v0}, Lcom/hozon/unityplugin/UnityPlugin;-><init>()V

    sput-object v0, Lcom/hozon/unityplugin/UnityPlugin;->plugin:Lcom/hozon/unityplugin/UnityPlugin;

    return-void
.end method


# virtual methods
.method public AttachAndroidMsgReciever(Lcom/hozon/unityplugin/UnityPlugin$IAndroidMsgReciever;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/hozon/unityplugin/UnityPlugin;->msgReciever:Lcom/hozon/unityplugin/UnityPlugin$IAndroidMsgReciever;

    return-void
.end method

.method public AttachAndroidMsgSender(Lcom/hozon/unityplugin/IAndroidMsgSender;)V
    .locals 2

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AttachAndroidMsgSender sender:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UnityPlguin"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    sget-object v0, Lcom/hozon/unityplugin/UnityPlugin;->plugin:Lcom/hozon/unityplugin/UnityPlugin;

    iput-object p1, v0, Lcom/hozon/unityplugin/UnityPlugin;->msgSender:Lcom/hozon/unityplugin/IAndroidMsgSender;

    return-void
.end method

.method public Destroy()V
    .locals 1

    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Lcom/hozon/unityplugin/UnityPlugin;->msgSender:Lcom/hozon/unityplugin/IAndroidMsgSender;

    .line 71
    iput-object v0, p0, Lcom/hozon/unityplugin/UnityPlugin;->msgReciever:Lcom/hozon/unityplugin/UnityPlugin$IAndroidMsgReciever;

    return-void
.end method

.method public GetAndroidMsgSender()Lcom/hozon/unityplugin/IAndroidMsgSender;
    .locals 1

    .line 59
    sget-object v0, Lcom/hozon/unityplugin/UnityPlugin;->plugin:Lcom/hozon/unityplugin/UnityPlugin;

    iget-object v0, v0, Lcom/hozon/unityplugin/UnityPlugin;->msgSender:Lcom/hozon/unityplugin/IAndroidMsgSender;

    return-object v0
.end method

.method public RecieveMsg(ILjava/lang/String;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/hozon/unityplugin/UnityPlugin;->msgReciever:Lcom/hozon/unityplugin/UnityPlugin$IAndroidMsgReciever;

    if-eqz v0, :cond_0

    .line 38
    invoke-interface {v0, p1, p2}, Lcom/hozon/unityplugin/UnityPlugin$IAndroidMsgReciever;->RecieverMsgFromUnity(ILjava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "UnityPlguin"

    const-string p2, "msgReciever is null !"

    .line 41
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public SendMsgToUnity(ILjava/lang/String;)V
    .locals 2

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "android: Unityplugin.SendMsgToUnity msgKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",msg ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Unity"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    iget-object v0, p0, Lcom/hozon/unityplugin/UnityPlugin;->msgSender:Lcom/hozon/unityplugin/IAndroidMsgSender;

    if-eqz v0, :cond_0

    .line 50
    invoke-interface {v0, p1, p2}, Lcom/hozon/unityplugin/IAndroidMsgSender;->AndroidSendMsg2Unity(ILjava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "UnityPlguin"

    const-string p2, "msgSender is null !"

    .line 53
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
