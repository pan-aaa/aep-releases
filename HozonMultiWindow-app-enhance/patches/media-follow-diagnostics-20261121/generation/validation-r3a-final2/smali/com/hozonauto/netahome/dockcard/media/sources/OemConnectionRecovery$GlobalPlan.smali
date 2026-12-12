.class public final Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;
.super Ljava/lang/Object;
.source "OemConnectionRecovery.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GlobalPlan"
.end annotation


# instance fields
.field public final commonControl:Ljava/lang/Object;

.field private final connected:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;


# direct methods
.method private constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)V
    .registers 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;->connected:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->common:Ljava/lang/Object;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;->commonControl:Ljava/lang/Object;

    .line 59
    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$1;)V
    .registers 3

    .line 54
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)V

    return-void
.end method

.method static synthetic access$900(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;
    .registers 1

    .line 54
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;->connected:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 61
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;->connected:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 62
    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->currentGlobal(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    return-void

    .line 64
    :cond_f
    :try_start_f
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "syncConnectedState"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_28
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_f .. :try_end_28} :catch_2b
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_28} :catch_29

    goto :goto_2c

    .line 65
    :catch_29
    move-exception v0

    goto :goto_2c

    :catch_2b
    move-exception v0

    :goto_2c
    nop

    .line 66
    return-void
.end method
