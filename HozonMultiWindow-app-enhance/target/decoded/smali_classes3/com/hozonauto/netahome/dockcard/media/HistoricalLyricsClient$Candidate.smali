.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;
.super Ljava/lang/Object;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Candidate"
.end annotation


# instance fields
.field final access:Ljava/lang/String;

.field final album:Ljava/lang/String;

.field final artists:[Ljava/lang/String;

.field final duration:J

.field final id:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .registers 8

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 325
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->artists:[Ljava/lang/String;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->album:Ljava/lang/String;

    iput-wide p5, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->duration:J

    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Candidate;->access:Ljava/lang/String;

    .line 326
    return-void
.end method
