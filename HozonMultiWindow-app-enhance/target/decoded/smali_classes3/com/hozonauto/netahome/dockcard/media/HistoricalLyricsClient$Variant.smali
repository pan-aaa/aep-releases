.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;
.super Ljava/lang/Object;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Variant"
.end annotation


# instance fields
.field final text:Ljava/lang/String;

.field final timed:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .line 750
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->text:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Variant;->timed:Z

    return-void
.end method
