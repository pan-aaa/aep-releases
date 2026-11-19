.class final Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;
.super Ljava/lang/Object;
.source "NetaSessionLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Input"
.end annotation


# instance fields
.field final artist:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final lrc:Ljava/lang/String;

.field final state:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    .line 22
    return-void
.end method


# virtual methods
.method document(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    .registers 5

    .line 32
    const-string v0, "ready"

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    if-nez v0, :cond_10

    goto :goto_23

    .line 33
    :cond_10
    :try_start_10
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-static {v0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->access$000(Ljava/lang/String;Landroid/media/MediaMetadata;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_20

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v1
    :try_end_20
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_20} :catch_21

    :cond_20
    return-object v1

    .line 34
    :catch_21
    move-exception p1

    return-object v1

    .line 32
    :cond_23
    :goto_23
    return-object v1
.end method

.method hasArtist()Z
    .registers 2

    .line 30
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z
    .registers 4

    .line 27
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->sameHeader(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    if-nez v0, :cond_19

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    if-nez p1, :cond_25

    goto :goto_23

    :cond_19
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    .line 28
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    :goto_23
    const/4 p1, 0x1

    goto :goto_26

    :cond_25
    const/4 p1, 0x0

    .line 27
    :goto_26
    return p1
.end method

.method sameHeader(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z
    .registers 4

    .line 24
    if-eqz p1, :cond_18

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->id:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    return p1
.end method
