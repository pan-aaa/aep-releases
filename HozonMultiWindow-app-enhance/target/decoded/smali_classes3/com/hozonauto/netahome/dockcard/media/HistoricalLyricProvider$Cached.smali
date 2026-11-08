.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;
.super Ljava/lang/Object;
.source "HistoricalLyricProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Cached"
.end annotation


# instance fields
.field final created:J

.field final lrc:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .registers 4

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;->lrc:Ljava/lang/String;

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;->created:J

    return-void
.end method
