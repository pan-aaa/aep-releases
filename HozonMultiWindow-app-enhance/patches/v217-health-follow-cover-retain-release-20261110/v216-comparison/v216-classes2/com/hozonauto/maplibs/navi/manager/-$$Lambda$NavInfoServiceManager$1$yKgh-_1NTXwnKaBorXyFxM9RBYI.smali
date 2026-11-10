.class public final synthetic Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$yKgh-_1NTXwnKaBorXyFxM9RBYI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

.field private final synthetic f$1:Lcom/hozonauto/maplibs/navinfo/LaneInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$yKgh-_1NTXwnKaBorXyFxM9RBYI;->f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

    iput-object p2, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$yKgh-_1NTXwnKaBorXyFxM9RBYI;->f$1:Lcom/hozonauto/maplibs/navinfo/LaneInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$yKgh-_1NTXwnKaBorXyFxM9RBYI;->f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$yKgh-_1NTXwnKaBorXyFxM9RBYI;->f$1:Lcom/hozonauto/maplibs/navinfo/LaneInfo;

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->lambda$onLaneInfo$1$NavInfoServiceManager$1(Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V

    return-void
.end method
