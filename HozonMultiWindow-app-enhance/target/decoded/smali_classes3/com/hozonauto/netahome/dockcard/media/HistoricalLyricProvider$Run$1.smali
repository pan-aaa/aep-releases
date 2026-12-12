.class Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;
.super Ljava/lang/Object;
.source "HistoricalLyricProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)V
    .registers 2

    .line 109
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 111
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const-wide/16 v1, 0x0

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticDelivery(IJ)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v1, 0x6

    invoke-static {v1, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Ljava/lang/Exception;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    .line 112
    :cond_2d
    return-void
.end method
