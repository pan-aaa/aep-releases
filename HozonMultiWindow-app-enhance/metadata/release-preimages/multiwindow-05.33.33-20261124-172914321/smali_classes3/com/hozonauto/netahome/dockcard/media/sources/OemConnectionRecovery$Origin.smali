.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;
.super Ljava/lang/Object;
.source "OemConnectionRecovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Origin"
.end annotation


# instance fields
.field final key:Ljava/lang/String;

.field final kind:I

.field final selectionEpoch:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;I)V
    .registers 5

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;->key:Ljava/lang/String;

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;->selectionEpoch:J

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;->kind:I

    .line 33
    return-void
.end method


# virtual methods
.method matches(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
    .registers 6

    .line 35
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;->selectionEpoch:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;->key:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    return p1
.end method
