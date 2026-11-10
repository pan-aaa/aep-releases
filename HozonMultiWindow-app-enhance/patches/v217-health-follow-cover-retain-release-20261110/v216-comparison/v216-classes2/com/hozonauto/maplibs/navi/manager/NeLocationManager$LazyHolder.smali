.class Lcom/hozonauto/maplibs/navi/manager/NeLocationManager$LazyHolder;
.super Ljava/lang/Object;
.source "NeLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyHolder"
.end annotation


# static fields
.field private static final mInstance:Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 30
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;-><init>(Lcom/hozonauto/maplibs/navi/manager/NeLocationManager$1;)V

    sput-object v0, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager$LazyHolder;->mInstance:Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager$LazyHolder;->mInstance:Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    return-object v0
.end method
