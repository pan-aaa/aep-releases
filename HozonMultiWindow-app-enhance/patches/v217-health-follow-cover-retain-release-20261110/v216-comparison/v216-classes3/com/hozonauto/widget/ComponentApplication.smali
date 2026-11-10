.class public Lcom/hozonauto/widget/ComponentApplication;
.super Landroid/app/Application;
.source "ComponentApplication.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .registers 3

    .line 17
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ComponentVersionName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "4.0.33"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ComponentApplication"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    invoke-static {}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->get()Lcom/hozonauto/widget/utils/ConfigChangedHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/widget/utils/ConfigChangedHelper;->init(Landroid/content/Context;)V

    .line 20
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->setContext(Landroid/content/Context;)V

    return-void
.end method
