.class final Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;
.super Ljava/lang/Object;
.source "BrowserSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RestoredTrack"
.end annotation


# instance fields
.field final album:Ljava/lang/String;

.field final artist:Ljava/lang/String;

.field final duration:J

.field final id:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/media/MediaMetadata;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const-string v0, "android.media.metadata.MEDIA_ID"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->id:Ljava/lang/String;

    .line 46
    const-string v0, "android.media.metadata.TITLE"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->title:Ljava/lang/String;

    .line 47
    const-string v0, "android.media.metadata.ARTIST"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->artist:Ljava/lang/String;

    .line 48
    const-string v0, "android.media.metadata.ALBUM"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->album:Ljava/lang/String;

    .line 49
    const-string v0, "android.media.metadata.DURATION"

    invoke-virtual {p1, v0}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->duration:J

    .line 50
    return-void
.end method

.method private static equal(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 51
    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 p0, 0x1

    goto :goto_c

    :cond_6
    const/4 p0, 0x0

    goto :goto_c

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_c
    return p0
.end method


# virtual methods
.method same(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;)Z
    .registers 6

    .line 53
    if-eqz p1, :cond_34

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->duration:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->duration:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->id:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->equal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->title:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->title:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->equal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->artist:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->artist:Ljava/lang/String;

    .line 54
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->equal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->album:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->album:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->equal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_34

    const/4 p1, 0x1

    goto :goto_35

    :cond_34
    const/4 p1, 0x0

    .line 53
    :goto_35
    return p1
.end method
