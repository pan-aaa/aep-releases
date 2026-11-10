.class Lcom/hozonauto/maplibs/navi/NavServiceManager$LazyHolder;
.super Ljava/lang/Object;
.source "NavServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navi/NavServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyHolder"
.end annotation


# static fields
.field private static final mInstance:Lcom/hozonauto/maplibs/navi/NavServiceManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 51
    new-instance v0, Lcom/hozonauto/maplibs/navi/NavServiceManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;-><init>(Lcom/hozonauto/maplibs/navi/NavServiceManager$1;)V

    sput-object v0, Lcom/hozonauto/maplibs/navi/NavServiceManager$LazyHolder;->mInstance:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/maplibs/navi/NavServiceManager;
    .registers 1

    .line 50
    sget-object v0, Lcom/hozonauto/maplibs/navi/NavServiceManager$LazyHolder;->mInstance:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    return-object v0
.end method
