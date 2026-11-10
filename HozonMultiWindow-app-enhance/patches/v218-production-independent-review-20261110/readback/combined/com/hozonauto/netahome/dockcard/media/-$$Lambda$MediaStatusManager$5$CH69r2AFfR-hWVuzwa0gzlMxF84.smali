.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;->f$0:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;->f$0:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->lambda$onMediaSourceChanged$4(I)V

    return-void
.end method
