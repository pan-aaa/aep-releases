.class Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BaseApplication.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/base/BaseApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UserUnlockedBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/base/BaseApplication;


# direct methods
.method private constructor <init>(Lcom/hozonauto/commonbase/base/BaseApplication;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;->this$0:Lcom/hozonauto/commonbase/base/BaseApplication;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/commonbase/base/BaseApplication;Lcom/hozonauto/commonbase/base/BaseApplication$1;)V
    .registers 3

    .line 103
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;-><init>(Lcom/hozonauto/commonbase/base/BaseApplication;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 106
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.USER_UNLOCKED"

    .line 107
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    const-string p1, "Theme_zxfBaseApplication"

    const-string p2, "BroadcastReceiver:------- ACTION_USER_UNLOCKED ----"

    .line 108
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    iget-object p1, p0, Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;->this$0:Lcom/hozonauto/commonbase/base/BaseApplication;

    invoke-static {p1}, Lcom/hozonauto/commonbase/base/BaseApplication;->access$100(Lcom/hozonauto/commonbase/base/BaseApplication;)V

    :cond_18
    return-void
.end method
