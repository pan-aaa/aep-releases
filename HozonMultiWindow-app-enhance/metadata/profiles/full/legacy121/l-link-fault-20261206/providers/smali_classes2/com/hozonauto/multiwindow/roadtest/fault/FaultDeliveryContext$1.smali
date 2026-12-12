.class Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$1;
.super Ljava/lang/Object;
.source "FaultDeliveryContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->wrap(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;Ljava/lang/Runnable;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

.field final synthetic val$original:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$1;->val$envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$1;->val$original:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 93
    nop

    .line 94
    const/4 v0, 0x0

    :try_start_2
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_20

    :try_start_a
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$1;->val$envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    if-nez v0, :cond_14

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_1b

    :cond_14
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$1;->val$envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    invoke-virtual {v0, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_1b
    .catchall {:try_start_a .. :try_end_1b} :catchall_1d

    .line 95
    :goto_1b
    const/4 v0, 0x1

    goto :goto_25

    :catchall_1d
    move-exception v0

    move-object v0, v1

    goto :goto_21

    :catchall_20
    move-exception v1

    :goto_21
    const/4 v1, 0x0

    move v3, v1

    move-object v1, v0

    move v0, v3

    .line 96
    :goto_25
    :try_start_25
    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$1;->val$original:Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_2a
    .catchall {:try_start_25 .. :try_end_2a} :catchall_3d

    .line 98
    if-eqz v0, :cond_34

    if-eqz v1, :cond_34

    :try_start_2e
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_3c

    :cond_34
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_39
    .catchall {:try_start_2e .. :try_end_39} :catchall_3a

    goto :goto_3c

    :catchall_3a
    move-exception v0

    .line 99
    nop

    .line 100
    :goto_3c
    return-void

    .line 98
    :catchall_3d
    move-exception v2

    if-eqz v0, :cond_48

    if-eqz v1, :cond_48

    :try_start_42
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_4f

    :cond_48
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_4d
    .catchall {:try_start_42 .. :try_end_4d} :catchall_4e

    goto :goto_4f

    :catchall_4e
    move-exception v0

    .line 99
    :goto_4f
    throw v2
.end method
