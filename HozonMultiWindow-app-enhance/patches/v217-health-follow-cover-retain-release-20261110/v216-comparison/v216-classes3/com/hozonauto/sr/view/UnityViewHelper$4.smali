.class Lcom/hozonauto/sr/view/UnityViewHelper$4;
.super Ljava/lang/Object;
.source "UnityViewHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/sr/view/UnityViewHelper;->nightModeCharge(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$isNight:Z


# direct methods
.method constructor <init>(Lcom/hozonauto/sr/view/UnityViewHelper;Z)V
    .registers 3

    .line 297
    iput-boolean p2, p0, Lcom/hozonauto/sr/view/UnityViewHelper$4;->val$isNight:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 300
    iget-boolean v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper$4;->val$isNight:Z

    const-string v1, "1"

    if-eqz v0, :cond_9

    const-string v0, "0"

    goto :goto_a

    :cond_9
    move-object v0, v1

    .line 302
    :goto_a
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isLassieMode(Landroid/content/Context;)Z

    move-result v2

    const-string v3, "default"

    if-eqz v2, :cond_19

    const-string v2, "lassie"

    goto :goto_1a

    :cond_19
    move-object v2, v3

    .line 307
    :goto_1a
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 308
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "{\"dayMode\":\"1\",\"themeType\":\"default\"}"

    goto :goto_37

    :cond_29
    const-string v0, "{\"dayMode\":\"1\",\"themeType\":\"lassie\"}"

    goto :goto_37

    .line 314
    :cond_2c
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_35

    const-string v0, "{\"dayMode\":\"0\",\"themeType\":\"default\"}"

    goto :goto_37

    :cond_35
    const-string v0, "{\"dayMode\":\"0\",\"themeType\":\"lassie\"}"

    .line 322
    :goto_37
    invoke-static {}, Lcom/hozon/unityplugin/UnityPlugin;->GetInstance()Lcom/hozon/unityplugin/UnityPlugin;

    move-result-object v1

    const/16 v2, 0x107

    invoke-virtual {v1, v2, v0}, Lcom/hozon/unityplugin/UnityPlugin;->SendMsgToUnity(ILjava/lang/String;)V

    .line 324
    :try_start_40
    new-instance v1, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-direct {v1}, Lcom/hozonauto/bridge/bean/CarSettingData;-><init>()V

    const-string v2, "0x00107"

    .line 325
    iput-object v2, v1, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    .line 327
    iput-object v0, v1, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    const-string v0, "VehicleSetting"

    .line 328
    invoke-static {v0, v1}, Lcom/hozonauto/unitymessage/AndroidToUnity;->SendObjToUnity(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_50} :catch_51

    goto :goto_6c

    :catch_51
    move-exception v0

    .line 330
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RemoteException msg = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "multiwindow-Unity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6c
    return-void
.end method
