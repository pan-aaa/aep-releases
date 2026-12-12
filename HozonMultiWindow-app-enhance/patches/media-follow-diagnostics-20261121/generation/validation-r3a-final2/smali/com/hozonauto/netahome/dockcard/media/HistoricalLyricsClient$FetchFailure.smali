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


# direct methods
.method constructor <init>(IIIJ)V
    .registers 7

    .line 73
    const-string v0, "fetch_failure"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->httpStatus:I

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->businessCode:I

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->retryAfterMs:J

    .line 74
    return-void
.end method
