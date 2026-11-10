.class public Lcom/hozonauto/commonbase/utils/ArmsUtils;
.super Ljava/lang/Object;
.source "ArmsUtils.java"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static obtainAppComponentFromContext(Landroid/content/Context;)Lcom/hozonauto/commonbase/di/component/AppComponent;
    .registers 6

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 344
    const-class v2, Landroid/content/Context;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "%s cannot be null"

    invoke-static {p0, v2, v1}, Lcom/hozonauto/commonbase/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    instance-of v1, v1, Lcom/hozonauto/commonbase/base/App;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const-class v3, Lcom/hozonauto/commonbase/base/App;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v0, "%s must be implements %s"

    invoke-static {v1, v0, v2}, Lcom/hozonauto/commonbase/utils/Preconditions;->checkState(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 346
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/commonbase/base/App;

    invoke-interface {p0}, Lcom/hozonauto/commonbase/base/App;->getAppComponent()Lcom/hozonauto/commonbase/di/component/AppComponent;

    move-result-object p0

    return-object p0
.end method
