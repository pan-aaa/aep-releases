.class public Lcom/hozonauto/commonbase/base/delegate/AppDelegate;
.super Ljava/lang/Object;
.source "AppDelegate.java"

# interfaces
.implements Lcom/hozonauto/commonbase/base/App;
.implements Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;


# instance fields
.field private mActivityLifecycles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/Application$ActivityLifecycleCallbacks;",
            ">;"
        }
    .end annotation
.end field

.field private mAppComponent:Lcom/hozonauto/commonbase/di/component/AppComponent;

.field private mAppLifecycles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;",
            ">;"
        }
    .end annotation
.end field

.field private mApplication:Landroid/app/Application;

.field private mModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/commonbase/integration/ConfigModule;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;->mAppLifecycles:Ljava/util/List;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;->mActivityLifecycles:Ljava/util/List;

    .line 73
    new-instance v0, Lcom/hozonauto/commonbase/integration/ManifestParser;

    invoke-direct {v0, p1}, Lcom/hozonauto/commonbase/integration/ManifestParser;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/integration/ManifestParser;->parse()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;->mModules:Ljava/util/List;

    .line 76
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/integration/ConfigModule;

    .line 79
    iget-object v2, p0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;->mAppLifecycles:Ljava/util/List;

    invoke-interface {v1, p1, v2}, Lcom/hozonauto/commonbase/integration/ConfigModule;->injectAppLifecycle(Landroid/content/Context;Ljava/util/List;)V

    .line 82
    iget-object v2, p0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;->mActivityLifecycles:Ljava/util/List;

    invoke-interface {v1, p1, v2}, Lcom/hozonauto/commonbase/integration/ConfigModule;->injectActivityLifecycle(Landroid/content/Context;Ljava/util/List;)V

    goto :goto_20

    :cond_37
    return-void
.end method


# virtual methods
.method public attachBaseContext(Landroid/content/Context;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 90
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;->mAppLifecycles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;

    .line 91
    invoke-interface {v1, p1}, Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;->attachBaseContext(Landroid/content/Context;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public getAppComponent()Lcom/hozonauto/commonbase/di/component/AppComponent;
    .registers 5
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 193
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;->mAppComponent:Lcom/hozonauto/commonbase/di/component/AppComponent;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lcom/hozonauto/commonbase/di/component/AppComponent;

    .line 195
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-class v2, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;->mApplication:Landroid/app/Application;

    if-nez v2, :cond_1e

    const-class v2, Landroid/app/Application;

    goto :goto_22

    .line 196
    :cond_1e
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :goto_22
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const-string v2, "%s == null, first call %s#onCreate(Application) in %s#onCreate()"

    .line 193
    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;->mAppComponent:Lcom/hozonauto/commonbase/di/component/AppComponent;

    return-object v0
.end method
