.class Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LazyHolder;
.super Ljava/lang/Object;
.source "DockCardCarInfoController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 22
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;)V

    sput-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LazyHolder;->sInstance:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;
    .registers 1

    .line 21
    sget-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LazyHolder;->sInstance:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    return-object v0
.end method
