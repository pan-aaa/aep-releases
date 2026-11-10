.class Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$Holder;
.super Ljava/lang/Object;
.source "MediaStatusManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final instance:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 85
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$Holder;->instance:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
    .registers 1

    .line 84
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$Holder;->instance:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    return-object v0
.end method
