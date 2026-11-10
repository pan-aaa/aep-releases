.class Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager$CardDataManagerHolder;
.super Ljava/lang/Object;
.source "CardDataManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CardDataManagerHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 37
    new-instance v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;-><init>(Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager$1;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager$CardDataManagerHolder;->sInstance:Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;
    .registers 1

    .line 36
    sget-object v0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager$CardDataManagerHolder;->sInstance:Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;

    return-object v0
.end method
