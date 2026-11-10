.class Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$MultiWindowDataManagerHolder;
.super Ljava/lang/Object;
.source "MultiWindowDataManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MultiWindowDataManagerHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 102
    new-instance v0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;-><init>(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$1;)V

    sput-object v0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$MultiWindowDataManagerHolder;->sInstance:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;
    .registers 1

    .line 101
    sget-object v0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$MultiWindowDataManagerHolder;->sInstance:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    return-object v0
.end method
