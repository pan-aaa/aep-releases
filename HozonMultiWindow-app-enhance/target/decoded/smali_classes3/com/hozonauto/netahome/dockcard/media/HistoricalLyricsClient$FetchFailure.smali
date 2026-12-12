.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;
.super Ljava/io/IOException;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FetchFailure"
.end annotation


# static fields
.field static final BUSINESS:I = 0x5

.field static final FORMAT:I = 0x4

.field static final NO_LYRICS:I = 0x2

.field static final SERVICE:I = 0x6

.field static final TRANSPORT:I = 0x1

.field static final UNCOLLECTED:I = 0x3


# instance fields
.field final businessCode:I

.field final httpStatus:I

.field final kind:I

.field final retryAfterMs:J

.field final retryAtElapsedMs:J


# direct methods
.method constructor <init>(IIIJ)V
    .registers 10

    .line 93
    const-string v0, "fetch_failure"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->httpStatus:I

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->businessCode:I

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->retryAfterMs:J

    .line 94
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p4

    .line 95
    const/4 v2, 0x6

    if-eq p1, v2, :cond_1b

    :goto_1a
    goto :goto_29

    :cond_1b
    const-wide v0, 0x7fffffffffffffffL

    sub-long v2, v0, p2

    cmp-long p1, p4, v2

    if-lez p1, :cond_27

    goto :goto_1a

    :cond_27
    add-long v0, p2, p4

    :goto_29
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->retryAtElapsedMs:J

    .line 96
    return-void
.end method

.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;J)V
    .registers 6

    .line 98
    const-string v0, "fetch_failure"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->httpStatus:I

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->httpStatus:I

    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->businessCode:I

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->businessCode:I

    .line 99
    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->retryAfterMs:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->retryAfterMs:J

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->retryAtElapsedMs:J

    .line 100
    return-void
.end method
