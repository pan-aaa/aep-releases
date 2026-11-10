.class public Lcom/hozonauto/commonbase/sdk/core/GlobalConfiguration;
.super Ljava/lang/Object;
.source "GlobalConfiguration.java"

# interfaces
.implements Lcom/hozonauto/commonbase/integration/ConfigModule;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public injectActivityLifecycle(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroid/app/Application$ActivityLifecycleCallbacks;",
            ">;)V"
        }
    .end annotation

    .line 105
    new-instance p1, Lcom/hozonauto/commonbase/sdk/core/ActivityLifecycleCallbacksImpl;

    invoke-direct {p1}, Lcom/hozonauto/commonbase/sdk/core/ActivityLifecycleCallbacksImpl;-><init>()V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public injectAppLifecycle(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;",
            ">;)V"
        }
    .end annotation

    .line 80
    new-instance p1, Lcom/hozonauto/commonbase/sdk/core/GlobalConfiguration$2;

    invoke-direct {p1, p0}, Lcom/hozonauto/commonbase/sdk/core/GlobalConfiguration$2;-><init>(Lcom/hozonauto/commonbase/sdk/core/GlobalConfiguration;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
