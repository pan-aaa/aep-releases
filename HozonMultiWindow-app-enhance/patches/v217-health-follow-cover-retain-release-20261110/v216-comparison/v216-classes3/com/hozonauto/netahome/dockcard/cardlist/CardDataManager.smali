.class public Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;
.super Ljava/lang/Object;
.source "CardDataManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager$CardDataManagerHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CardDataManager"


# instance fields
.field private mAllCardsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
            ">;"
        }
    .end annotation
.end field

.field private mDefaultCardList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->mAllCardsList:Ljava/util/List;

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->mDefaultCardList:Ljava/util/List;

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 41
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->initAllCards()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager$1;)V
    .registers 2

    .line 23
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;
    .registers 1

    .line 45
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager$CardDataManagerHolder;->access$100()Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;

    move-result-object v0

    return-object v0
.end method

.method private initAllCards()V
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->mAllCardsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 54
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    const-string v1, "defaultcardlist.json"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/JsonUtils;->getJson(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 55
    const-class v1, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJsonArray(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->mDefaultCardList:Ljava/util/List;

    .line 56
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->initDefault()V

    return-void
.end method

.method private initDefault()V
    .registers 2

    .line 69
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->mDefaultCardList:Ljava/util/List;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->mAllCardsList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCurrentCardsList()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
            ">;"
        }
    .end annotation

    .line 125
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->mAllCardsList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 129
    sget-object v1, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCurrentCardsList(),size="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public setAdapter(Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;)V
    .registers 2

    return-void
.end method
