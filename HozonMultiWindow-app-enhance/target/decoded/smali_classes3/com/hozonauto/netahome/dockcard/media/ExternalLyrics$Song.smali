.class final Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;
.super Ljava/lang/Object;
.source "ExternalLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Song"
.end annotation


# instance fields
.field final album:Ljava/lang/String;

.field final artist:Ljava/lang/String;

.field final duration:J

.field final id:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/media/MediaMetadata;)V
    .registers 3

    .line 96
    const-string v0, "android.media.metadata.ARTIST"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    .line 97
    return-void
.end method

.method constructor <init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V
    .registers 4

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    const-string v0, "android.media.metadata.MEDIA_ID"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    .line 100
    const-string v0, "android.media.metadata.TITLE"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    .line 101
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->artist:Ljava/lang/String;

    .line 102
    const-string p2, "android.media.metadata.ALBUM"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->album:Ljava/lang/String;

    .line 103
    const-string p2, "android.media.metadata.DURATION"

    invoke-virtual {p1, p2}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    .line 104
    return-void
.end method


# virtual methods
.method same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z
    .registers 6

    .line 106
    if-eqz p1, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->artist:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->album:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->album:Ljava/lang/String;

    .line 107
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_34

    const/4 p1, 0x1

    goto :goto_35

    :cond_34
    const/4 p1, 0x0

    .line 106
    :goto_35
    return p1
.end method

.method sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z
    .registers 6

    .line 110
    if-eqz p1, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->album:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->album:Ljava/lang/String;

    .line 111
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_2a

    const/4 p1, 0x1

    goto :goto_2b

    :cond_2a
    const/4 p1, 0x0

    .line 110
    :goto_2b
    return p1
.end method
