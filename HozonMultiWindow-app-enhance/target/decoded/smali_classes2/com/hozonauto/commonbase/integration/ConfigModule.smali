.class public interface abstract Lcom/hozonauto/commonbase/integration/ConfigModule;
.super Ljava/lang/Object;
.source "ConfigModule.java"


# virtual methods
.method public abstract injectActivityLifecycle(Landroid/content/Context;Ljava/util/List;)V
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
.end method

.method public abstract injectAppLifecycle(Landroid/content/Context;Ljava/util/List;)V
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
.end method
