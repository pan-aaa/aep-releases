.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connected;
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
    name = "Connected"
.end annotation


# instance fields
.field final captured:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)V
    .registers 2

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connected;->captured:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 120
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connected;->captured:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)V

    return-void
.end method
