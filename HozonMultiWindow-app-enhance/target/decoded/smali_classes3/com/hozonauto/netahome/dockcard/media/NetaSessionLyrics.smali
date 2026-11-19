.class final Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;
.super Ljava/lang/Object;
.source "NetaSessionLyrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;
    }
.end annotation


# static fields
.field private static final LYRIC:Ljava/lang/String; = "android.media.metadata.LYRIC"

.field static final PACKAGE:Ljava/lang/String; = "io.neta.music"

.field private static final PREFIX:Ljava/lang/String; = "io.neta.music.lyrics."


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bounded(Ljava/lang/String;)Z
    .registers 4

    .line 64
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x200

    if-gt v0, v2, :cond_31

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_31

    .line 65
    :cond_1a
    move v0, v1

    :goto_1b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v2

    if-eqz v2, :cond_2c

    return v1

    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 66
    :cond_2f
    const/4 p0, 0x1

    return p0

    .line 64
    :cond_31
    :goto_31
    return v1
.end method

.method static fence(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;
    .registers 5

    .line 53
    const/4 v0, 0x0

    if-eqz p0, :cond_1e

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->sameHeader(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_1e

    .line 54
    :cond_a
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_1d

    :cond_11
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-direct {p1, v1, v2, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object p0, p1

    :goto_1d
    return-object p0

    .line 53
    :cond_1e
    :goto_1e
    return-object v0
.end method

.method static read(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/os/Bundle;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;
    .registers 11

    .line 33
    const-string v0, "io.neta.music"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_c4

    if-eqz p1, :cond_c4

    if-nez p2, :cond_f

    goto/16 :goto_c4

    .line 35
    :cond_f
    :try_start_f
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0, p2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 36
    const-string p2, "io.neta.music.lyrics.VERSION"

    invoke-virtual {p0, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 37
    const-string v1, "io.neta.music.lyrics.MEDIA_ID"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "io.neta.music.lyrics.STATE"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 38
    const-string v3, "io.neta.music.lyrics.ARTIST"

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 39
    instance-of v4, p2, Ljava/lang/Long;

    if-eqz v4, :cond_c1

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/16 v6, 0x1

    cmp-long p2, v4, v6

    if-nez p2, :cond_c1

    instance-of p2, v1, Ljava/lang/String;

    if-eqz p2, :cond_c1

    instance-of p2, v2, Ljava/lang/String;

    if-eqz p2, :cond_c1

    instance-of p2, v3, Ljava/lang/String;

    if-nez p2, :cond_4a

    goto/16 :goto_c1

    .line 41
    :cond_4a
    check-cast v1, Ljava/lang/String;

    check-cast v2, Ljava/lang/String;

    check-cast v3, Ljava/lang/String;

    .line 42
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->bounded(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_c0

    const/16 p2, 0x3a

    invoke-virtual {v1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_c0

    invoke-virtual {v1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-eq p2, v4, :cond_c0

    .line 43
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->bounded(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_c0

    const-string p2, "ready"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_89

    const-string p2, "loading"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_89

    const-string p2, "unavailable"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_89

    goto :goto_c0

    .line 44
    :cond_89
    const-string p2, "android.media.metadata.MEDIA_ID"

    invoke-virtual {p1, p2}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 45
    if-eqz p1, :cond_bf

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/16 v4, 0x200

    if-gt p2, v4, :cond_bf

    invoke-virtual {v1, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a0

    goto :goto_bf

    .line 46
    :cond_a0
    const-string p1, "android.media.metadata.LYRIC"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 47
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_b8

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/high16 p2, 0x10000

    if-gt p1, p2, :cond_b8

    check-cast p0, Ljava/lang/String;

    goto :goto_b9

    :cond_b8
    move-object p0, v0

    .line 48
    :goto_b9
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-direct {p1, v1, v2, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_be
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_be} :catch_c2

    return-object p1

    .line 45
    :cond_bf
    :goto_bf
    return-object v0

    .line 43
    :cond_c0
    :goto_c0
    return-object v0

    .line 40
    :cond_c1
    :goto_c1
    return-object v0

    .line 49
    :catch_c2
    move-exception p0

    return-object v0

    .line 33
    :cond_c4
    :goto_c4
    return-object v0
.end method

.method static restoreArtist(Landroid/media/MediaMetadata;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Landroid/media/MediaMetadata;
    .registers 5

    .line 58
    const-string v0, "android.media.metadata.ARTIST"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 59
    if-eqz v1, :cond_11

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    return-object p0

    .line 60
    :cond_11
    new-instance v1, Landroid/media/MediaMetadata$Builder;

    invoke-direct {v1, p0}, Landroid/media/MediaMetadata$Builder;-><init>(Landroid/media/MediaMetadata;)V

    iget-object p0, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-virtual {v1, v0, p0}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object p0

    return-object p0
.end method
