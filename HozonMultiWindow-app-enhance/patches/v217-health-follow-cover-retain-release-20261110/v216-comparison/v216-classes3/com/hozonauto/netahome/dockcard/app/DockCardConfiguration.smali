.class public final Lcom/hozonauto/netahome/dockcard/app/DockCardConfiguration;
.super Ljava/lang/Object;
.source "DockCardConfiguration.java"

# interfaces
.implements Lcom/hozonauto/commonbase/integration/ConfigModule;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public injectActivityLifecycle(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroid/app/Application$ActivityLifecycleCallbacks;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public injectAppLifecycle(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;",
            ">;)V"
        }
    .end annotation

    .line 49
    new-instance p1, Lcom/hozonauto/netahome/dockcard/app/DockLifecyclesImpl;

    invoke-direct {p1}, Lcom/hozonauto/netahome/dockcard/app/DockLifecyclesImpl;-><init>()V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
