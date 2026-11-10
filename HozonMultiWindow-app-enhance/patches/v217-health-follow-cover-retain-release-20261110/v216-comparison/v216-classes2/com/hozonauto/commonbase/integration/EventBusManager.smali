.class public final Lcom/hozonauto/commonbase/integration/EventBusManager;
.super Ljava/lang/Object;
.source "EventBusManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/integration/EventBusManager$LazyHolder;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/commonbase/integration/EventBusManager$1;)V
    .registers 2

    .line 32
    invoke-direct {p0}, Lcom/hozonauto/commonbase/integration/EventBusManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/integration/EventBusManager;
    .registers 1

    .line 38
    invoke-static {}, Lcom/hozonauto/commonbase/integration/EventBusManager$LazyHolder;->access$000()Lcom/hozonauto/commonbase/integration/EventBusManager;

    move-result-object v0

    return-object v0
.end method

.method private haveAnnotation(Ljava/lang/Object;)Z
    .registers 11

    .line 113
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    move v2, v0

    :goto_7
    if-eqz p1, :cond_3f

    .line 115
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/hozonauto/commonbase/integration/EventBusManager;->isSystemCalss(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3f

    if-nez v2, :cond_3f

    .line 118
    :try_start_15
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_1a

    goto :goto_1f

    .line 121
    :catchall_1a
    :try_start_1a
    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_3d

    move v2, v1

    .line 128
    :goto_1f
    array-length v4, v3

    move v5, v0

    :goto_21
    if-ge v5, v4, :cond_38

    aget-object v6, v3, v5

    .line 129
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 131
    const-class v8, Lorg/greenrobot/eventbus/Subscribe;

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_35

    array-length v6, v7

    if-ne v6, v1, :cond_35

    return v1

    :cond_35
    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    .line 136
    :cond_38
    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p1

    goto :goto_7

    :catchall_3d
    move v2, v1

    goto :goto_7

    :cond_3f
    return v0
.end method

.method private isSystemCalss(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "java."

    .line 142
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "javax."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "android."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p1, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p1, 0x1

    :goto_1c
    return p1
.end method


# virtual methods
.method public register(Ljava/lang/Object;)V
    .registers 3

    .line 51
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/integration/EventBusManager;->haveAnnotation(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 52
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public unregister(Ljava/lang/Object;)V
    .registers 3

    .line 62
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/integration/EventBusManager;->haveAnnotation(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 63
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method
