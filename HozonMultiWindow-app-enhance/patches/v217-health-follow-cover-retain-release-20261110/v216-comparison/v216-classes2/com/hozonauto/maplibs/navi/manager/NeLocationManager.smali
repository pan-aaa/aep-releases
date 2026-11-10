.class public Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;
.super Ljava/lang/Object;
.source "NeLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/navi/manager/NeLocationManager$LazyHolder;
    }
.end annotation


# instance fields
.field private mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-static {}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->get()Lcom/hozonauto/maplibs/navi/NavServiceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->getNavInfoServiceManager()Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/maplibs/navi/manager/NeLocationManager$1;)V
    .registers 2

    .line 14
    invoke-direct {p0}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;
    .registers 1

    .line 34
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager$LazyHolder;->access$100()Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    if-eqz v0, :cond_9

    .line 24
    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->getLastLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method
