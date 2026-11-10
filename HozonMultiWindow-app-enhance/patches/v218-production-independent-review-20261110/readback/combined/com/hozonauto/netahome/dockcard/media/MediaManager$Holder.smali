.class Lcom/hozonauto/netahome/dockcard/media/MediaManager$Holder;
.super Ljava/lang/Object;
.source "MediaManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/MediaManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final instance:Lcom/hozonauto/netahome/dockcard/media/MediaManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 41
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaManager$1;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/MediaManager$Holder;->instance:Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
    .registers 1

    .line 40
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/MediaManager$Holder;->instance:Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    return-object v0
.end method
