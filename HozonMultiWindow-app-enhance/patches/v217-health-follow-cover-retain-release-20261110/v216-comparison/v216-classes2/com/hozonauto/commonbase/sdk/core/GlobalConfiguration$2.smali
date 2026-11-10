.class Lcom/hozonauto/commonbase/sdk/core/GlobalConfiguration$2;
.super Ljava/lang/Object;
.source "GlobalConfiguration.java"

# interfaces
.implements Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/sdk/core/GlobalConfiguration;->injectAppLifecycle(Landroid/content/Context;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/sdk/core/GlobalConfiguration;)V
    .registers 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public attachBaseContext(Landroid/content/Context;)V
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method
