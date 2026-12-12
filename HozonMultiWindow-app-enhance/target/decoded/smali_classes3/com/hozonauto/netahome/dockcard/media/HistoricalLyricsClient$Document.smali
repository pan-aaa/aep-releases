.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;
.super Ljava/lang/Object;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Document"
.end annotation


# instance fields
.field final candidateId:J

.field final lrc:Ljava/lang/String;

.field provider:I


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .registers 4

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->candidateId:J

    return-void
.end method
