.class final Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;
.super Ljava/lang/Object;
.source "SelectedObservationOwner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Descriptor"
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

    .line 537
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 538
    const-string v0, "android.media.metadata.MEDIA_ID"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->id:Ljava/lang/String;

    const-string v0, "android.media.metadata.TITLE"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->title:Ljava/lang/String;

    .line 539
    const-string v0, "android.media.metadata.ARTIST"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->artist:Ljava/lang/String;

    const-string v0, "android.media.metadata.ALBUM"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->album:Ljava/lang/String;

    .line 540
    const-string v0, "android.media.metadata.DURATION"

    invoke-virtual {p1, v0}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->duration:J

    .line 541
    return-void
.end method

.method static text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 542
    invoke-virtual {p0, p1}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_9

    const-string p0, ""

    goto :goto_18

    :cond_9
    const/16 p1, 0x200

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_18
    return-object p0
.end method


# virtual methods
.method same(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;)Z
    .registers 6

    .line 543
    if-eqz p1, :cond_34

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->duration:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->duration:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->id:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->title:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->artist:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->album:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->album:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    const/4 p1, 0x1

    goto :goto_35

    :cond_34
    const/4 p1, 0x0

    :goto_35
    return p1
.end method
