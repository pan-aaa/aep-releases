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

    .line 101
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 103
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v1, 0x6

    const/4 v2, 0x2

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    .line 104
    :cond_23
    return-void
.end method
