.class Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelligenceDrivingHolder;
.super Ljava/lang/Object;
.source "IntelligenceDrivingManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/IntelligenceDrivingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IntelligenceDrivingHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/adas/IntelligenceDrivingManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 104
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager$1;)V

    sput-object v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelligenceDrivingHolder;->sInstance:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/adas/IntelligenceDrivingManager;
    .registers 1

    .line 103
    sget-object v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelligenceDrivingHolder;->sInstance:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    return-object v0
.end method
