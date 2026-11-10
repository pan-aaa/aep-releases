.class public Lcom/hozonauto/commonbase/base/BaseApplication;
.super Landroid/app/Application;
.source "BaseApplication.java"

# interfaces
.implements Lcom/hozonauto/commonbase/base/App;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;
    }
.end annotation


# static fields
.field public static baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

.field private static context:Lcom/hozonauto/commonbase/base/BaseApplication;


# instance fields
.field private mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;

.field private mReceiver:Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;

.field private mRegisterReceiver:Z

.field private mThemeReceiver:Lcom/hozonauto/commonbase/res/theme/ThemeReceiver;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 46
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mRegisterReceiver:Z

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/commonbase/base/BaseApplication;)V
    .registers 1

    .line 46
    invoke-direct {p0}, Lcom/hozonauto/commonbase/base/BaseApplication;->asynchronousInit()V

    return-void
.end method

.method private asynchronousInit()V
    .registers 3

    .line 115
    iget-boolean v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mRegisterReceiver:Z

    if-eqz v0, :cond_b

    .line 116
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->context:Lcom/hozonauto/commonbase/base/BaseApplication;

    iget-object v1, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mReceiver:Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/app/Application;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_b
    const-string v0, "Theme_zxfBaseApplication"

    const-string v1, "asynchronousInit start---"

    .line 119
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-virtual {p0, p0}, Lcom/hozonauto/commonbase/base/BaseApplication;->asynchronousInitMap(Landroid/content/Context;)V

    const-string v1, "asynchronousInit end---"

    .line 122
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static getContext()Lcom/hozonauto/commonbase/base/BaseApplication;
    .registers 1

    .line 136
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->context:Lcom/hozonauto/commonbase/base/BaseApplication;

    return-object v0
.end method

.method private themeRegisterReceiver()V
    .registers 3

    .line 127
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.hozonauto.thememanager.ACTION_HOZON_THEME_CHANGED"

    .line 128
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 129
    iget-object v1, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mThemeReceiver:Lcom/hozonauto/commonbase/res/theme/ThemeReceiver;

    if-nez v1, :cond_18

    .line 130
    new-instance v1, Lcom/hozonauto/commonbase/res/theme/ThemeReceiver;

    invoke-direct {v1}, Lcom/hozonauto/commonbase/res/theme/ThemeReceiver;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mThemeReceiver:Lcom/hozonauto/commonbase/res/theme/ThemeReceiver;

    .line 131
    invoke-virtual {p0, v1, v0}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_18
    return-void
.end method


# virtual methods
.method protected asynchronousInitMap(Landroid/content/Context;)V
    .registers 2

    return-void
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 3

    .line 63
    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/netamade/aep/RuntimeInjector;->initialize(Landroid/content/Context;)V

    .line 64
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/base/BaseApplication;->initCommon()V

    .line 66
    :try_start_9
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;

    if-nez v0, :cond_14

    .line 67
    new-instance v0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;

    invoke-direct {v0, p1}, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;

    .line 69
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;

    invoke-interface {v0, p1}, Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;->attachBaseContext(Landroid/content/Context;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_19} :catch_1a

    goto :goto_1e

    :catch_1a
    move-exception p1

    .line 71
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1e
    return-void
.end method

.method public getAppComponent()Lcom/hozonauto/commonbase/di/component/AppComponent;
    .registers 6
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 160
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const-class v3, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "%s cannot be null"

    invoke-static {v0, v3, v2}, Lcom/hozonauto/commonbase/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;

    instance-of v2, v0, Lcom/hozonauto/commonbase/base/App;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v4

    const-class v0, Lcom/hozonauto/commonbase/base/App;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    const-string v0, "%s must be implements %s"

    invoke-static {v2, v0, v3}, Lcom/hozonauto/commonbase/utils/Preconditions;->checkState(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 162
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;

    check-cast v0, Lcom/hozonauto/commonbase/base/App;

    invoke-interface {v0}, Lcom/hozonauto/commonbase/base/App;->getAppComponent()Lcom/hozonauto/commonbase/di/component/AppComponent;

    move-result-object v0

    return-object v0
.end method

.method protected initCommon()V
    .registers 1

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4
    .param p1    # Landroid/content/res/Configuration;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 167
    invoke-super {p0, p1}, Landroid/app/Application;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged newConfig: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BaseApplication"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCreate()V
    .registers 5

    .line 81
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 82
    invoke-static {p0}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->init(Landroid/app/Application;)V

    .line 83
    invoke-virtual {p0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->initContext(Landroid/content/Context;)V

    .line 84
    sput-object p0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    .line 85
    sput-object p0, Lcom/hozonauto/commonbase/base/BaseApplication;->context:Lcom/hozonauto/commonbase/base/BaseApplication;

    .line 86
    invoke-direct {p0}, Lcom/hozonauto/commonbase/base/BaseApplication;->themeRegisterReceiver()V

    const-string v0, "user"

    .line 88
    invoke-virtual {p0, v0}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 89
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "Theme_zxfBaseApplication"

    const/16 v3, 0x18

    if-lt v1, v3, :cond_3c

    if-eqz v0, :cond_3c

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    if-eqz v0, :cond_3c

    const-string v0, "already can use:------- context ----"

    .line 90
    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 91
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mRegisterReceiver:Z

    .line 92
    invoke-direct {p0}, Lcom/hozonauto/commonbase/base/BaseApplication;->asynchronousInit()V

    goto :goto_5b

    :cond_3c
    const/4 v0, 0x1

    .line 94
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mRegisterReceiver:Z

    .line 95
    new-instance v0, Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;-><init>(Lcom/hozonauto/commonbase/base/BaseApplication;Lcom/hozonauto/commonbase/base/BaseApplication$1;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mReceiver:Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;

    .line 96
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.USER_UNLOCKED"

    .line 97
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 98
    iget-object v1, p0, Lcom/hozonauto/commonbase/base/BaseApplication;->mReceiver:Lcom/hozonauto/commonbase/base/BaseApplication$UserUnlockedBroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const-string v0, "waiting for:------- ACTION_USER_UNLOCKED ----"

    .line 99
    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_5b
    return-void
.end method

.method public onTerminate()V
    .registers 1

    .line 144
    invoke-super {p0}, Landroid/app/Application;->onTerminate()V

    return-void
.end method
