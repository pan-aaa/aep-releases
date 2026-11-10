.class Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$FullScreenManagerHolder;
.super Ljava/lang/Object;
.source "FullScreenManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FullScreenManagerHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 78
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$FullScreenManagerHolder;->sInstance:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;
    .registers 1

    .line 77
    sget-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$FullScreenManagerHolder;->sInstance:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    return-object v0
.end method
