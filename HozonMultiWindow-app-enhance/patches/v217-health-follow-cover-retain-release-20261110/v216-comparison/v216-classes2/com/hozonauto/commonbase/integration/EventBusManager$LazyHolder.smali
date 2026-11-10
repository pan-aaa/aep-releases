.class Lcom/hozonauto/commonbase/integration/EventBusManager$LazyHolder;
.super Ljava/lang/Object;
.source "EventBusManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/integration/EventBusManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyHolder"
.end annotation


# static fields
.field private static final mInstance:Lcom/hozonauto/commonbase/integration/EventBusManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 42
    new-instance v0, Lcom/hozonauto/commonbase/integration/EventBusManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/integration/EventBusManager;-><init>(Lcom/hozonauto/commonbase/integration/EventBusManager$1;)V

    sput-object v0, Lcom/hozonauto/commonbase/integration/EventBusManager$LazyHolder;->mInstance:Lcom/hozonauto/commonbase/integration/EventBusManager;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/commonbase/integration/EventBusManager;
    .registers 1

    .line 41
    sget-object v0, Lcom/hozonauto/commonbase/integration/EventBusManager$LazyHolder;->mInstance:Lcom/hozonauto/commonbase/integration/EventBusManager;

    return-object v0
.end method
