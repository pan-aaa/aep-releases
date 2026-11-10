.class public Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
.super Ljava/lang/Object;
.source "CardMediaInfo.java"


# instance fields
.field private album:Ljava/lang/String;

.field private artist:Ljava/lang/String;

.field private audioSource:I

.field private cover:Landroid/graphics/Bitmap;

.field private coverSize:I

.field private coverUrl:Ljava/lang/String;

.field private duration:I

.field private hasNext:Z

.field private hasPrevious:Z

.field private id:Ljava/lang/String;

.field private isFav:Z

.field private isPlaying:Z

.field private loadLyric:Z

.field private lyricIndex:I

.field private lyricList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private newPlayState:I

.field private progress:I

.field private subType:I

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .registers 4

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->subType:I

    const/4 v1, 0x1

    .line 24
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->hasPrevious:Z

    .line 25
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->hasNext:Z

    .line 27
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->lyricIndex:I

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->lyricList:Ljava/util/List;

    .line 32
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->audioSource:I

    return-void
.end method


# virtual methods
.method public getAlbum()Ljava/lang/String;
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->album:Ljava/lang/String;

    return-object v0
.end method

.method public getArtist()Ljava/lang/String;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->artist:Ljava/lang/String;

    return-object v0
.end method

.method public getAudioSource()I
    .registers 2

    .line 36
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->audioSource:I

    return v0
.end method

.method public getCover()Landroid/graphics/Bitmap;
    .registers 2

    .line 100
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->cover:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getCoverSize()I
    .registers 2

    .line 108
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->coverSize:I

    return v0
.end method

.method public getCoverUrl()Ljava/lang/String;
    .registers 2

    .line 92
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getDuration()I
    .registers 2

    .line 76
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->duration:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getLyricIndex()I
    .registers 2

    .line 176
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->lyricIndex:I

    return v0
.end method

.method public getLyricList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->lyricList:Ljava/util/List;

    return-object v0
.end method

.method public getNewPlayState()I
    .registers 2

    .line 132
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->newPlayState:I

    return v0
.end method

.method public getProgress()I
    .registers 2

    .line 84
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->progress:I

    return v0
.end method

.method public getSubType()I
    .registers 2

    .line 140
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->subType:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isFav()Z
    .registers 2

    .line 116
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav:Z

    return v0
.end method

.method public isHasNext()Z
    .registers 2

    .line 156
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->hasNext:Z

    return v0
.end method

.method public isHasPrevious()Z
    .registers 2

    .line 148
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->hasPrevious:Z

    return v0
.end method

.method public isLoadLyric()Z
    .registers 2

    .line 184
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->loadLyric:Z

    return v0
.end method

.method public isPlaying()Z
    .registers 2

    .line 124
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying:Z

    return v0
.end method

.method public reset()V
    .registers 3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->invalidateTarget(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->id:Ljava/lang/String;

    .line 193
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->title:Ljava/lang/String;

    .line 194
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->artist:Ljava/lang/String;

    .line 195
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->album:Ljava/lang/String;

    const/4 v1, 0x0

    .line 196
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->duration:I

    .line 197
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->progress:I

    .line 198
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->coverUrl:Ljava/lang/String;

    .line 199
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->cover:Landroid/graphics/Bitmap;

    .line 200
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->coverSize:I

    .line 201
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav:Z

    .line 202
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying:Z

    .line 203
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->newPlayState:I

    const/4 v0, -0x1

    .line 204
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->lyricIndex:I

    .line 205
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->lyricList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 206
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->loadLyric:Z

    return-void
.end method

.method public setAlbum(Ljava/lang/String;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->album:Ljava/lang/String;

    return-void
.end method

.method public setArtist(Ljava/lang/String;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->artist:Ljava/lang/String;

    return-void
.end method

.method public setCover(Landroid/graphics/Bitmap;)V
    .registers 2

    .line 104
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->cover:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setCoverSize(I)V
    .registers 2

    .line 112
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->coverSize:I

    return-void
.end method

.method public setCoverUrl(Ljava/lang/String;)V
    .registers 2

    .line 96
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->coverUrl:Ljava/lang/String;

    return-void
.end method

.method public setDuration(I)V
    .registers 2

    .line 80
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->duration:I

    return-void
.end method

.method public setFav(Z)V
    .registers 2

    .line 120
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav:Z

    return-void
.end method

.method public setHasNext(Z)V
    .registers 2

    .line 160
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->hasNext:Z

    return-void
.end method

.method public setHasPrevious(Z)V
    .registers 2

    .line 152
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->hasPrevious:Z

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->id:Ljava/lang/String;

    return-void
.end method

.method public setLoadLyric(Z)V
    .registers 2

    .line 188
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->loadLyric:Z

    return-void
.end method

.method public setLyricList(ILjava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 164
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->lyricIndex:I

    .line 165
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->lyricList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    if-eqz p2, :cond_14

    .line 166
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_14

    .line 167
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->lyricList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_14
    return-void
.end method

.method public setNewPlayState(I)V
    .registers 2

    .line 136
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->newPlayState:I

    return-void
.end method

.method public setPlaying(Z)V
    .registers 2

    .line 128
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying:Z

    return-void
.end method

.method public setProgress(I)V
    .registers 2

    .line 88
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->progress:I

    return-void
.end method

.method public setSubType(I)V
    .registers 2

    .line 144
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->subType:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->title:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CardMediaInfo{sourceType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->audioSource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", artist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", album="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->album:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", duration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->duration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", progress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->progress:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", coverUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->coverUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cover="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->cover:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isFav="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isPlaying="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", newPlayState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->newPlayState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", loadLyric="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->loadLyric:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
