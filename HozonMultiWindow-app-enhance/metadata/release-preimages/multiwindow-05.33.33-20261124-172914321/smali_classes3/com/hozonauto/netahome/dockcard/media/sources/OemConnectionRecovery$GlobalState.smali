.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;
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
    name = "GlobalState"
.end annotation


# instance fields
.field final event:Ljava/lang/Runnable;

.field final kind:I

.field final plan:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;

.field final value:I


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;IILjava/lang/Runnable;)V
    .registers 5

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 294
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->plan:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->kind:I

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->value:I

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->event:Ljava/lang/Runnable;

    .line 295
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 297
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->plan:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 298
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->plan:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->currentGlobal(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_63

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->plan:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)Z

    move-result v1

    if-nez v1, :cond_24

    goto :goto_63

    .line 300
    :cond_24
    :try_start_24
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->access$1200()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->kind:I

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    .line 301
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 302
    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->value:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 303
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->event:Ljava/lang/Runnable;

    if-eqz v0, :cond_61

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->kind:I

    const/4 v1, 0x2

    if-le v0, v1, :cond_4e

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->value:I

    if-eq v2, v0, :cond_61

    .line 304
    :cond_4e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->globalConnectionLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;->event:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_24 .. :try_end_5d} :catch_60
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_5d} :catch_5e

    goto :goto_61

    .line 305
    :catch_5e
    move-exception v0

    goto :goto_61

    :catch_60
    move-exception v0

    :cond_61
    :goto_61
    nop

    .line 306
    return-void

    .line 298
    :cond_63
    :goto_63
    return-void
.end method
