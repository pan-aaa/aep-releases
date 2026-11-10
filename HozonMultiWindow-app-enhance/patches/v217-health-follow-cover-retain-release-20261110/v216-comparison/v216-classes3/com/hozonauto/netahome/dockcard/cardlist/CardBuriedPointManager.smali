.class public Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;
.super Ljava/lang/Object;
.source "CardBuriedPointManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager$Holder;
    }
.end annotation


# instance fields
.field private mCardTouchMap:Ljava/util/Map;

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
.method private constructor <init>()V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->mDefaultCardList:Ljava/util/List;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->mCardTouchMap:Ljava/util/Map;

    .line 28
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    const-string v1, "defaultcardlist.json"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/JsonUtils;->getJson(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 30
    const-class v1, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJsonArray(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->mDefaultCardList:Ljava/util/List;

    .line 32
    :cond_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mDefaultCardList size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->mDefaultCardList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CardBuriedPointManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->mDefaultCardList:Ljava/util/List;

    if-eqz v0, :cond_6c

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_6c

    .line 34
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->mDefaultCardList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_51
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;

    .line 35
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->mCardTouchMap:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->getCardName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_51

    :cond_6c
    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager$1;)V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;
    .registers 1

    .line 45
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager$Holder;->access$100()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public buriedExchangeCarStatusArea(Ljava/lang/String;)V
    .registers 4

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "buriedExchangeCarStatusArea type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CardBuriedPointManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    :try_start_16
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "type"

    .line 99
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "exchangeCarStatusArea"

    .line 100
    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/util/BuriedPointUtils;->insertPointConfig(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_25
    .catch Lorg/json/JSONException; {:try_start_16 .. :try_end_25} :catch_26

    goto :goto_2a

    :catch_26
    move-exception p1

    .line 102
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2a
    return-void
.end method

.method public buriedMediaCardControl(ILjava/lang/String;)V
    .registers 5

    .line 84
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object p1

    .line 86
    :try_start_8
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "from"

    .line 87
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "type"

    .line 88
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 89
    invoke-static {}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->getInstance()Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;

    move-result-object p1

    const-string p2, "mediaCardControl"

    invoke-virtual {p1, p2, v0}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->insertConfigDB(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_20
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_20} :catch_21

    goto :goto_25

    :catch_21
    move-exception p1

    .line 91
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_25
    return-void
.end method

.method public buriedPointMediaCardPlay(I)V
    .registers 4

    .line 72
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object p1

    .line 75
    :try_start_8
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "from"

    .line 76
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 77
    invoke-static {}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->getInstance()Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;

    move-result-object p1

    const-string v1, "mediaCardPlay"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->insertConfigDB(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1b
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_1b} :catch_1c

    goto :goto_20

    :catch_1c
    move-exception p1

    .line 79
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_20
    return-void
.end method
