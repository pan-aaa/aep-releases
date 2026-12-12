.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Delivery;
.super Ljava/lang/Object;
.source "OemConnectionRecovery.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Delivery"
.end annotation


# instance fields
.field final info:Ljava/lang/Object;

.field final plan:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;Ljava/lang/Object;)V
    .registers 3

    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Delivery;->plan:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Delivery;->info:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 318
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Delivery;->plan:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 320
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Delivery;->plan:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onMediaInfoChanged"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-string v3, "of.mediaserver.hz.HzMediaInfo"

    .line 321
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Delivery;->info:Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 320
    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_9 .. :try_end_26} :catch_29
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_26} :catch_27

    goto :goto_2a

    .line 322
    :catch_27
    move-exception v0

    goto :goto_2a

    :catch_29
    move-exception v0

    :goto_2a
    nop

    .line 323
    return-void
.end method
