.class public final Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
.super Ljava/lang/Object;
.source "LyricProtocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Track"
.end annotation


# instance fields
.field public final album:Ljava/lang/String;

.field public final artist:Ljava/lang/String;

.field public final durationMs:J

.field public final generation:J

.field public final id:Ljava/lang/String;

.field public final source:I

.field public final title:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .registers 10

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    .line 24
    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    .line 25
    return-void
.end method


# virtual methods
.method sameSong(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 6

    .line 27
    if-eqz p1, :cond_3a

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-ne v0, v1, :cond_3a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    .line 28
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    .line 29
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_3a

    const/4 p1, 0x1

    goto :goto_3b

    :cond_3a
    const/4 p1, 0x0

    .line 27
    :goto_3b
    return p1
.end method
