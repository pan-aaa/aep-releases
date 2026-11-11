.class public Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;
.super Ljava/lang/Object;
.source "CardRouterManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager$Holder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CardRouterManager"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager$1;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;
    .locals 1

    .line 54
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager$Holder;->access$100()Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;

    move-result-object v0

    return-object v0
.end method

.method private gotoBD()V
    .locals 2

    .line 262
    :try_start_0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    .line 263
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.bytedance.byteautoservice"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    .line 264
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 265
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 267
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private gotoHW()V
    .locals 3

    .line 237
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    .line 238
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "com.hozonauto.netahome"

    const-string v2, "com.hozonauto.netahome.allapp.ui.AllAppActivity"

    .line 239
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 240
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 242
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private startActivity(Landroid/content/Intent;)V
    .locals 2

    .line 247
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 249
    invoke-static {}, Lcom/hozonauto/commonbase/anim/DockCardAnimator;->getActivityOptions()Landroid/app/ActivityOptions;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 251
    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_0

    .line 253
    :cond_0
    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 255
    :goto_0
    new-instance p1, Lcom/hozonauto/commonbase/bean/CardAnimatorBean;

    const-string v0, "media"

    invoke-direct {p1, v0}, Lcom/hozonauto/commonbase/bean/CardAnimatorBean;-><init>(Ljava/lang/String;)V

    .line 256
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public startMedia(I)V
    .locals 5

    .line 137
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v0
    if-nez v0, :sources_oem_route
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z
    return-void
    :sources_oem_route
    sget-object v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getCurrentMode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    const-string v1, "persist.hozon.car.activation"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 139
    sget-object v1, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isActivate:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "media"

    if-nez v0, :cond_1

    .line 142
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.hozonauto.account"

    const-string v2, "com.hozonauto.account.ui.activity.BindingGuideActivity"

    .line 143
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 144
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 145
    invoke-static {}, Lcom/hozonauto/commonbase/anim/DockCardAnimator;->getActivityOptions()Landroid/app/ActivityOptions;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 147
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Landroid/app/Application;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_0

    .line 149
    :cond_0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V

    .line 151
    :goto_0
    new-instance p1, Lcom/hozonauto/commonbase/bean/CardAnimatorBean;

    invoke-direct {p1, v1}, Lcom/hozonauto/commonbase/bean/CardAnimatorBean;-><init>(Ljava/lang/String;)V

    .line 152
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 154
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 156
    :goto_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->dock_card_not_activate_alert:I

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/ToastUtil;->showToast(Landroid/content/Context;I)V

    return-void

    :cond_1
    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    const/4 v0, 0x2

    if-eq p1, v0, :cond_5

    const/4 v0, 0x3

    if-eq p1, v0, :cond_4

    const/4 v0, 0x4

    if-eq p1, v0, :cond_3

    const/4 v0, 0x7

    if-eq p1, v0, :cond_2

    const-string v0, ""

    goto :goto_2

    .line 179
    :cond_2
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->gotoBD()V

    return-void

    .line 175
    :cond_3
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->gotoHW()V

    return-void

    .line 171
    :cond_4
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getCurrentRadioSource()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    const-string v0, "usb1music"

    goto :goto_2

    :cond_6
    const-string v0, "btmusic"

    .line 183
    :goto_2
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v2

    const-string v3, "\u6253\u5f00\u5e94\u7528"

    invoke-virtual {v2, p1, v3}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 184
    sget-object p1, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startMedia type = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 187
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.hozonauto.localradiomusic"

    const-string v4, "com.hozonauto.localradiomusic.server.LocalMediaService"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v2, "musiccontrol"

    .line 188
    invoke-virtual {p1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "uishow"

    .line 189
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 196
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 198
    invoke-virtual {v0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 199
    new-instance p1, Lcom/hozonauto/commonbase/bean/CardAnimatorBean;

    invoke-direct {p1, v1}, Lcom/hozonauto/commonbase/bean/CardAnimatorBean;-><init>(Ljava/lang/String;)V

    .line 200
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 203
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_7
    :goto_3
    return-void
.end method

.method public startPlayActivity(II)V
    .locals 4

    .line 210
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v0
    if-nez v0, :sources_oem_route
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z
    return-void
    :sources_oem_route
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v0

    const-string v1, "\u6253\u5f00\u5e94\u7528"

    invoke-virtual {v0, p1, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 212
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 213
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.hozonauto.localradiomusic"

    const-string v3, "com.hozonauto.localradiomusic.server.LocalMediaService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    const-string p1, "show_usb_player"

    .line 215
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "extra_tab_index"

    .line 216
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    const-string p1, "show_fm_player"

    .line 218
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 220
    :goto_0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    .line 221
    invoke-virtual {p1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method
