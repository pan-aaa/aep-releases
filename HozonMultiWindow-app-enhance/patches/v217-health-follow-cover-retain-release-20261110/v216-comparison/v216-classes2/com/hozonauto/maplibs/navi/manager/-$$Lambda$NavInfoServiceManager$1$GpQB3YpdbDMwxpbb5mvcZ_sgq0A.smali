.class public final synthetic Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

.field private final synthetic f$1:I

.field private final synthetic f$2:Z

.field private final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;IZI)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;->f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

    iput p2, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;->f$1:I

    iput-boolean p3, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;->f$2:Z

    iput p4, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;->f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

    iget v1, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;->f$1:I

    iget-boolean v2, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;->f$2:Z

    iget v3, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->lambda$onSpeedLimit$3$NavInfoServiceManager$1(IZI)V

    return-void
.end method
