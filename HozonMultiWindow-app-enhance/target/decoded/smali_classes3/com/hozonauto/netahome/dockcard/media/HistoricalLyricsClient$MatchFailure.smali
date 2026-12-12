.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;
.super Ljava/io/IOException;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MatchFailure"
.end annotation


# instance fields
.field final diagnosticReason:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 84
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;->diagnosticReason:I

    return-void
.end method
