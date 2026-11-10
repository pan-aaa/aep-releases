.class public final synthetic Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$4pT1PVOrsry_XOsROreFvIXMYlk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$4pT1PVOrsry_XOsROreFvIXMYlk;->f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

    iput p2, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$4pT1PVOrsry_XOsROreFvIXMYlk;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$4pT1PVOrsry_XOsROreFvIXMYlk;->f$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

    iget v1, p0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$4pT1PVOrsry_XOsROreFvIXMYlk;->f$1:I

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->lambda$onCardStatusChanged$2$NavInfoServiceManager$1(I)V

    return-void
.end method
