.class Lcom/android/car/unity/unity/UnityHelper$1;
.super Ljava/lang/Object;
.source "UnityHelper.java"

# interfaces
.implements Lcom/hozonauto/unitymessage/UnityMessageListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/car/unity/unity/UnityHelper;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/car/unity/unity/UnityHelper;


# direct methods
.method constructor <init>(Lcom/android/car/unity/unity/UnityHelper;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/android/car/unity/unity/UnityHelper$1;->this$0:Lcom/android/car/unity/unity/UnityHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnReceiveMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 34
    sget-object v0, Lcom/android/car/unity/unity/UnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "receive params:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n intent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "SR"

    .line 36
    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "VehicleSetting"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 37
    :cond_0
    invoke-static {}, Lcom/android/car/unity/unity/UnityHelper;->access$200()Lcom/android/car/unity/callback/UnityMsgChangeListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 38
    invoke-static {}, Lcom/android/car/unity/unity/UnityHelper;->access$200()Lcom/android/car/unity/callback/UnityMsgChangeListener;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/car/unity/callback/UnityMsgChangeListener;->OnReceiveMessage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
