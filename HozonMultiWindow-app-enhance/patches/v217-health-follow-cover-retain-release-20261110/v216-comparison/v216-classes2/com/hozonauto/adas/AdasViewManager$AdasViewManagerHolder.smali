.class Lcom/hozonauto/adas/AdasViewManager$AdasViewManagerHolder;
.super Ljava/lang/Object;
.source "AdasViewManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/AdasViewManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AdasViewManagerHolder"
.end annotation


# static fields
.field private static final mInstance:Lcom/hozonauto/adas/AdasViewManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    new-instance v0, Lcom/hozonauto/adas/AdasViewManager;

    invoke-direct {v0}, Lcom/hozonauto/adas/AdasViewManager;-><init>()V

    sput-object v0, Lcom/hozonauto/adas/AdasViewManager$AdasViewManagerHolder;->mInstance:Lcom/hozonauto/adas/AdasViewManager;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/adas/AdasViewManager;
    .registers 1

    .line 43
    sget-object v0, Lcom/hozonauto/adas/AdasViewManager$AdasViewManagerHolder;->mInstance:Lcom/hozonauto/adas/AdasViewManager;

    return-object v0
.end method
