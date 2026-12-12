.class final Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;
.super Ljava/lang/Object;
.source "NetaControlState.java"


# static fields
.field static final PREFIX:Ljava/lang/String; = "io.neta.music.metadata."

.field static final UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;


# instance fields
.field final busy:Z

.field final favorite:I

.field final mode:Ljava/lang/String;

.field final protocol:Z

.field final repeat:I

.field final shuffle:I

.field final track:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 11
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v5, -0x1

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;-><init>(ZLjava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    return-void
.end method

.method private constructor <init>(ZLjava/lang/String;IIILjava/lang/String;Z)V
    .registers 8

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->repeat:I

    .line 18
    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->shuffle:I

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    iput-boolean p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->busy:Z

    .line 19
    return-void
.end method

.method static nextMode(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 24
    const-string v0, "off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "all"

    if-eqz v1, :cond_c

    :goto_a
    move-object v0, v2

    goto :goto_26

    :cond_c
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "one"

    if-eqz v1, :cond_15

    goto :goto_a

    :cond_15
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "shuffle"

    if-eqz v1, :cond_1e

    goto :goto_a

    :cond_1e
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    :goto_26
    return-object v0
.end method

.method private static number(Landroid/media/MediaMetadata;Landroid/os/Bundle;Ljava/lang/String;II)I
    .registers 7

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "io.neta.music.metadata."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 67
    invoke-virtual {p0, p2}, Landroid/media/MediaMetadata;->containsKey(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_33

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Ljava/lang/Long;

    if-nez p1, :cond_23

    goto :goto_33

    .line 68
    :cond_23
    invoke-virtual {p0, p2}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide p0

    .line 69
    int-to-long p2, p3

    cmp-long p2, p0, p2

    if-ltz p2, :cond_32

    int-to-long p2, p4

    cmp-long p2, p0, p2

    if-gtz p2, :cond_32

    long-to-int v1, p0

    :cond_32
    return v1

    .line 67
    :cond_33
    :goto_33
    return v1
.end method

.method static read(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;
    .registers 16

    .line 32
    const-string v0, "io.neta.music.metadata.PLAYBACK_MODE"

    if-nez p0, :cond_7

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    return-object p0

    .line 33
    :cond_7
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 37
    const/4 v2, 0x0

    :try_start_c
    invoke-virtual {p0, v1, v2}, Landroid/media/MediaMetadata;->writeToParcel(Landroid/os/Parcel;I)V

    .line 38
    invoke-virtual {v1}, Landroid/os/Parcel;->dataSize()I

    move-result v3

    const/high16 v4, 0x100000

    if-le v3, v4, :cond_1d

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_19} :catch_11a
    .catchall {:try_start_c .. :try_end_19} :catchall_117

    .line 63
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 38
    return-object p0

    .line 39
    :cond_1d
    :try_start_1d
    invoke-virtual {v1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 40
    const-class v3, Landroid/media/MediaMetadata;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    move-result-object v3

    .line 41
    if-eqz v3, :cond_111

    invoke-virtual {v1}, Landroid/os/Parcel;->dataAvail()I

    move-result v4

    if-nez v4, :cond_111

    const-string v4, "VERSION"

    const/4 v5, 0x1

    invoke-static {p0, v3, v4, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->number(Landroid/media/MediaMetadata;Landroid/os/Bundle;Ljava/lang/String;II)I

    move-result v4

    if-eq v4, v5, :cond_3d

    goto/16 :goto_111

    .line 42
    :cond_3d
    const-string v4, "REPEAT_MODE"

    const/4 v6, 0x2

    invoke-static {p0, v3, v4, v2, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->number(Landroid/media/MediaMetadata;Landroid/os/Bundle;Ljava/lang/String;II)I

    move-result v11

    .line 43
    const-string v4, "SHUFFLE_ENABLED"

    invoke-static {p0, v3, v4, v2, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->number(Landroid/media/MediaMetadata;Landroid/os/Bundle;Ljava/lang/String;II)I

    move-result v12

    .line 44
    invoke-virtual {v3, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 45
    instance-of v4, v4, Ljava/lang/String;

    const/4 v7, 0x0

    if-eqz v4, :cond_58

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_59

    :cond_58
    move-object v0, v7

    .line 46
    :goto_59
    if-ne v12, v5, :cond_5e

    const-string v4, "shuffle"

    goto :goto_6e

    :cond_5e
    if-nez v11, :cond_63

    const-string v4, "off"

    goto :goto_6e

    :cond_63
    if-ne v11, v5, :cond_68

    const-string v4, "one"

    goto :goto_6e

    :cond_68
    if-ne v11, v6, :cond_6d

    const-string v4, "all"

    goto :goto_6e

    :cond_6d
    move-object v4, v7

    .line 47
    :goto_6e
    if-ltz v11, :cond_7b

    if-ltz v12, :cond_7b

    invoke-static {v4, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_79

    goto :goto_7b

    :cond_79
    move-object v13, v0

    goto :goto_7c

    :cond_7b
    :goto_7b
    move-object v13, v7

    .line 48
    :goto_7c
    const-string v0, "android.media.metadata.MEDIA_ID"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 49
    if-eqz v0, :cond_9c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_9c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v6, 0x200

    if-gt v4, v6, :cond_9c

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9d

    :cond_9c
    move-object v0, v7

    .line 52
    :cond_9d
    if-eqz v0, :cond_b3

    const/16 v4, 0x3a

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_b2

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    if-ne v4, v6, :cond_b3

    :cond_b2
    move-object v0, v7

    .line 53
    :cond_b3
    if-eqz v0, :cond_cb

    move v4, v2

    :goto_b6
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_cb

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v6

    if-eqz v6, :cond_c8

    move-object v9, v7

    goto :goto_cc

    :cond_c8
    add-int/lit8 v4, v4, 0x1

    goto :goto_b6

    .line 54
    :cond_cb
    move-object v9, v0

    :goto_cc
    const-string v0, "FAVORITE"

    invoke-static {p0, v3, v0, v2, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->number(Landroid/media/MediaMetadata;Landroid/os/Bundle;Ljava/lang/String;II)I

    move-result v0

    .line 55
    const-string v3, "io.neta.music.metadata.FAVORITE"

    invoke-virtual {p0, v3}, Landroid/media/MediaMetadata;->containsKey(Ljava/lang/String;)Z

    move-result v3

    .line 56
    const-string v4, "android.media.metadata.USER_RATING"

    invoke-virtual {p0, v4}, Landroid/media/MediaMetadata;->getRating(Ljava/lang/String;)Landroid/media/Rating;

    move-result-object p0

    .line 57
    const/4 v4, -0x1

    if-eqz p0, :cond_f5

    invoke-virtual {p0}, Landroid/media/Rating;->isRated()Z

    move-result v6

    if-eqz v6, :cond_f5

    invoke-virtual {p0}, Landroid/media/Rating;->getRatingStyle()I

    move-result v6

    if-ne v6, v5, :cond_f5

    invoke-virtual {p0}, Landroid/media/Rating;->hasHeart()Z

    move-result p0

    if-eqz p0, :cond_f6

    move v2, v5

    goto :goto_f6

    :cond_f5
    move v2, v4

    .line 58
    :cond_f6
    :goto_f6
    if-eqz v3, :cond_100

    if-ltz v0, :cond_fe

    if-ltz v2, :cond_101

    if-eq v2, v0, :cond_101

    :cond_fe
    move v0, v4

    goto :goto_101

    .line 59
    :cond_100
    move v0, v2

    .line 60
    :cond_101
    :goto_101
    if-nez v9, :cond_105

    move v10, v4

    goto :goto_106

    :cond_105
    move v10, v0

    .line 61
    :goto_106
    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    const/4 v8, 0x1

    const/4 v14, 0x0

    invoke-direct/range {v7 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;-><init>(ZLjava/lang/String;IIILjava/lang/String;Z)V
    :try_end_10d
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_10d} :catch_11a
    .catchall {:try_start_1d .. :try_end_10d} :catchall_117

    .line 63
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 61
    return-object v7

    .line 41
    :cond_111
    :goto_111
    :try_start_111
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;
    :try_end_113
    .catch Ljava/lang/RuntimeException; {:try_start_111 .. :try_end_113} :catch_11a
    .catchall {:try_start_111 .. :try_end_113} :catchall_117

    .line 63
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 41
    return-object p0

    .line 63
    :catchall_117
    move-exception v0

    move-object p0, v0

    goto :goto_121

    .line 62
    :catch_11a
    move-exception v0

    :try_start_11b
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;
    :try_end_11d
    .catchall {:try_start_11b .. :try_end_11d} :catchall_117

    .line 63
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 62
    return-object p0

    .line 63
    :goto_121
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method static same(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 26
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
.method busy(Z)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;
    .registers 10

    .line 20
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->repeat:I

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->shuffle:I

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    move v7, p1

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;-><init>(ZLjava/lang/String;IIILjava/lang/String;Z)V

    return-object v0
.end method

.method canFavorite()Z
    .registers 2

    .line 22
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    if-eqz v0, :cond_12

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    if-ltz v0, :cond_12

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->busy:Z

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method canMode()Z
    .registers 2

    .line 21
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->busy:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method sameValues(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)Z
    .registers 4

    .line 28
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    if-ne v0, v1, :cond_2e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    if-ne v0, v1, :cond_2e

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->repeat:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->repeat:I

    if-ne v0, v1, :cond_2e

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->shuffle:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->shuffle:I

    if-ne v0, v1, :cond_2e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    .line 29
    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2e

    const/4 p1, 0x1

    goto :goto_2f

    :cond_2e
    const/4 p1, 0x0

    .line 28
    :goto_2f
    return p1
.end method
