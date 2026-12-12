.class public final Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;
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
    name = "Plan"
.end annotation


# instance fields
.field public final allowReselect:Z

.field private final callback:Ljava/lang/Object;

.field public final commonControl:Ljava/lang/Object;

.field private final connected:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

.field private final lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field private volatile revoked:Z

.field public final source:I

.field private final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;


# direct methods
.method private constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Ljava/lang/Object;Z)V
    .registers 6

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->connected:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->callback:Ljava/lang/Object;

    .line 82
    iget p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->source:I

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->common:Ljava/lang/Object;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->commonControl:Ljava/lang/Object;

    iput-boolean p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->allowReselect:Z

    .line 83
    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Ljava/lang/Object;ZLcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$1;)V
    .registers 7

    .line 70
    invoke-direct/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Ljava/lang/Object;Z)V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Ljava/lang/Object;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->callback:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->connected:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Z
    .registers 1

    .line 70
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->revoked:Z

    return p0
.end method

.method static synthetic access$602(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;Z)Z
    .registers 2

    .line 70
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->revoked:Z

    return p1
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 85
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->connected:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 86
    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->current(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    return-void

    .line 88
    :cond_f
    :try_start_f
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "recoverConnectedSource"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 89
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_28
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_f .. :try_end_28} :catch_2b
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_28} :catch_29

    goto :goto_2c

    .line 90
    :catch_29
    move-exception v0

    goto :goto_2c

    :catch_2b
    move-exception v0

    :goto_2c
    nop

    .line 91
    return-void
.end method
