.class Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager$Holder;
.super Ljava/lang/Object;
.source "CardRouterManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final instance:Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 50
    new-instance v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;-><init>(Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager$1;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager$Holder;->instance:Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;
    .registers 1

    .line 49
    sget-object v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager$Holder;->instance:Lcom/hozonauto/netahome/dockcard/cardlist/CardRouterManager;

    return-object v0
.end method
