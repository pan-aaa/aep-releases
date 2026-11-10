.class public final synthetic Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$TV9AIjeA-TRBCTaTgPozwCmjE0Q;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

.field private final synthetic f$1:I

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$TV9AIjeA-TRBCTaTgPozwCmjE0Q;->f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

    iput p2, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$TV9AIjeA-TRBCTaTgPozwCmjE0Q;->f$1:I

    iput p3, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$TV9AIjeA-TRBCTaTgPozwCmjE0Q;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$TV9AIjeA-TRBCTaTgPozwCmjE0Q;->f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

    iget v1, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$TV9AIjeA-TRBCTaTgPozwCmjE0Q;->f$1:I

    iget v2, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$TV9AIjeA-TRBCTaTgPozwCmjE0Q;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->lambda$onSignalInfo$6$NavInfoServiceManager$1(II)V

    return-void
.end method
