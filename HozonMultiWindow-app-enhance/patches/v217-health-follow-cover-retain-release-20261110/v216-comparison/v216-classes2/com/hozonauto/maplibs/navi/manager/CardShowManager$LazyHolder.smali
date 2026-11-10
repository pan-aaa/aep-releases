.class Lcom/hozonauto/maplibs/navi/manager/CardShowManager$LazyHolder;
.super Ljava/lang/Object;
.source "CardShowManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navi/manager/CardShowManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyHolder"
.end annotation


# static fields
.field private static final mInstance:Lcom/hozonauto/maplibs/navi/manager/CardShowManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    invoke-direct {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;-><init>()V

    sput-object v0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$LazyHolder;->mInstance:Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;
    .registers 1

    .line 30
    sget-object v0, Lcom/hozonauto/maplibs/navi/manager/CardShowManager$LazyHolder;->mInstance:Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    return-object v0
.end method
