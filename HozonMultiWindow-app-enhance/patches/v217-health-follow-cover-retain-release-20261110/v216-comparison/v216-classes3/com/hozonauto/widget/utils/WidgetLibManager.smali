.class public Lcom/hozonauto/widget/utils/WidgetLibManager;
.super Ljava/lang/Object;
.source "WidgetLibManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/utils/WidgetLibManager$WidgetLibManagerHolder;
    }
.end annotation


# instance fields
.field public mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/widget/utils/WidgetLibManager$1;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Lcom/hozonauto/widget/utils/WidgetLibManager;-><init>()V

    return-void
.end method

.method private createAppContext()Landroid/content/Context;
    .registers 6

    :try_start_0
    const-string v0, "android.app.ActivityThread"

    .line 59
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentActivityThread"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 60
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    .line 61
    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getApplication"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    .line 63
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_29
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_29} :catch_3f
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_29} :catch_38
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_29} :catch_31
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_29} :catch_2a

    return-object v0

    :catch_2a
    move-exception v0

    .line 71
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_31
    move-exception v0

    .line 69
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_38
    move-exception v0

    .line 67
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_3f
    move-exception v0

    .line 65
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;
    .registers 1

    .line 41
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager$WidgetLibManagerHolder;->access$100()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getContext()Landroid/content/Context;
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/hozonauto/widget/utils/WidgetLibManager;->mContext:Landroid/content/Context;

    if-nez v0, :cond_a

    .line 50
    invoke-direct {p0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->createAppContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/utils/WidgetLibManager;->mContext:Landroid/content/Context;

    .line 52
    :cond_a
    iget-object v0, p0, Lcom/hozonauto/widget/utils/WidgetLibManager;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Lcom/hozonauto/widget/utils/WidgetLibManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method public setProjectName(Ljava/lang/String;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "projectName",
            "isExport"
        }
    .end annotation

    const-string p2, "EP40"

    .line 99
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_e

    const-string p2, "EP41"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 101
    :cond_e
    iget-object p1, p0, Lcom/hozonauto/widget/utils/WidgetLibManager;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_15

    .line 102
    invoke-static {p1}, Lcom/hozonauto/widget/utils/LogUtils;->init(Landroid/content/Context;)V

    :cond_15
    return-void
.end method
