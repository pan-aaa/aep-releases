.class Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager$Holder;
.super Ljava/lang/Object;
.source "CardBuriedPointManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final instance:Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 41
    new-instance v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;-><init>(Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager$1;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager$Holder;->instance:Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;
    .registers 1

    .line 40
    sget-object v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager$Holder;->instance:Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    return-object v0
.end method
