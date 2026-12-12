.class final Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;
.super Ljava/lang/Object;
.source "OemCoverGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TrackIdentity"
.end annotation


# instance fields
.field final album:Ljava/lang/String;

.field final artist:Ljava/lang/String;

.field final duration:I

.field final id:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->artist:Ljava/lang/String;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->album:Ljava/lang/String;

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->duration:I

    .line 140
    return-void
.end method


# virtual methods
.method same(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;)Z
    .registers 4

    .line 142
    if-eqz p1, :cond_32

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->duration:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->duration:I

    if-ne v0, v1, :cond_32

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->id:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->id:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->title:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->title:Ljava/lang/String;

    .line 143
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->artist:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->artist:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->album:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->album:Ljava/lang/String;

    .line 144
    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_32

    const/4 p1, 0x1

    goto :goto_33

    :cond_32
    const/4 p1, 0x0

    .line 142
    :goto_33
    return p1
.end method
