.class public Lof/mediaserver/hz/HzMediaInfo;
.super Ljava/lang/Object;
.source "HzMediaInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lof/mediaserver/hz/HzMediaInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public KEY_HAS_NEXT:Ljava/lang/String;

.field public KEY_HAS_PREVIOUS:Ljava/lang/String;

.field public KEY_SUB_TYPE:Ljava/lang/String;

.field private album:Ljava/lang/String;

.field private artist:Ljava/lang/String;

.field private cover:[B

.field private coverUrl:Ljava/lang/String;

.field private duration:I

.field private extra:Landroid/os/Bundle;

.field private id:Ljava/lang/String;

.field private isFav:Z

.field private loadLyric:Z

.field private newPlayState:I

.field private packageName:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private playState:Z

.field private progress:I

.field private sourceType:I

.field private title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 74
    new-instance v0, Lof/mediaserver/hz/HzMediaInfo$1;

    invoke-direct {v0}, Lof/mediaserver/hz/HzMediaInfo$1;-><init>()V

    sput-object v0, Lof/mediaserver/hz/HzMediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "KEY_SUB_TYPE"

    .line 47
    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->KEY_SUB_TYPE:Ljava/lang/String;

    const-string v0, "KEY_HAS_PREVIOUS"

    .line 48
    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->KEY_HAS_PREVIOUS:Ljava/lang/String;

    const-string v0, "KEY_HAS_NEXT"

    .line 49
    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->KEY_HAS_NEXT:Ljava/lang/String;

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lof/mediaserver/hz/HzMediaInfo;->sourceType:I

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->id:Ljava/lang/String;

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->title:Ljava/lang/String;

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->artist:Ljava/lang/String;

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->album:Ljava/lang/String;

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lof/mediaserver/hz/HzMediaInfo;->duration:I

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lof/mediaserver/hz/HzMediaInfo;->progress:I

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->path:Ljava/lang/String;

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->cover:[B

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->coverUrl:Ljava/lang/String;

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->packageName:Ljava/lang/String;

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_5b

    move v0, v1

    goto :goto_5c

    :cond_5b
    move v0, v2

    :goto_5c
    iput-boolean v0, p0, Lof/mediaserver/hz/HzMediaInfo;->isFav:Z

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_66

    move v0, v1

    goto :goto_67

    :cond_66
    move v0, v2

    :goto_67
    iput-boolean v0, p0, Lof/mediaserver/hz/HzMediaInfo;->playState:Z

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_70

    goto :goto_71

    :cond_70
    move v1, v2

    :goto_71
    iput-boolean v1, p0, Lof/mediaserver/hz/HzMediaInfo;->loadLyric:Z

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lof/mediaserver/hz/HzMediaInfo;->newPlayState:I

    .line 71
    const-class v0, Lof/mediaserver/hz/HzMediaInfo;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, p0, Lof/mediaserver/hz/HzMediaInfo;->extra:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getAlbum()Ljava/lang/String;
    .registers 2

    .line 139
    iget-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->album:Ljava/lang/String;

    return-object v0
.end method

.method public getArtist()Ljava/lang/String;
    .registers 2

    .line 131
    iget-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->artist:Ljava/lang/String;

    return-object v0
.end method

.method public getCover()[B
    .registers 2

    .line 171
    iget-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->cover:[B

    return-object v0
.end method

.method public getCoverUrl()Ljava/lang/String;
    .registers 2

    .line 179
    iget-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getDuration()I
    .registers 2

    .line 147
    iget v0, p0, Lof/mediaserver/hz/HzMediaInfo;->duration:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .registers 2

    .line 115
    iget-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getNewPlayState()I
    .registers 2

    .line 219
    iget v0, p0, Lof/mediaserver/hz/HzMediaInfo;->newPlayState:I

    return v0
.end method

.method public getProgress()I
    .registers 2

    .line 155
    iget v0, p0, Lof/mediaserver/hz/HzMediaInfo;->progress:I

    return v0
.end method

.method public getSourceType()I
    .registers 2

    .line 107
    iget v0, p0, Lof/mediaserver/hz/HzMediaInfo;->sourceType:I

    return v0
.end method

.method public getSubType()I
    .registers 4

    .line 238
    iget-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->extra:Landroid/os/Bundle;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    .line 241
    :cond_6
    iget-object v2, p0, Lof/mediaserver/hz/HzMediaInfo;->KEY_SUB_TYPE:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 123
    iget-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hasNext()Z
    .registers 4

    .line 266
    iget-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->extra:Landroid/os/Bundle;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    .line 269
    :cond_6
    iget-object v2, p0, Lof/mediaserver/hz/HzMediaInfo;->KEY_HAS_NEXT:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public hasPrevious()Z
    .registers 4

    .line 252
    iget-object v0, p0, Lof/mediaserver/hz/HzMediaInfo;->extra:Landroid/os/Bundle;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    .line 255
    :cond_6
    iget-object v2, p0, Lof/mediaserver/hz/HzMediaInfo;->KEY_HAS_PREVIOUS:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isFav()Z
    .registers 2

    .line 195
    iget-boolean v0, p0, Lof/mediaserver/hz/HzMediaInfo;->isFav:Z

    return v0
.end method

.method public isLoadLyric()Z
    .registers 2

    .line 211
    iget-boolean v0, p0, Lof/mediaserver/hz/HzMediaInfo;->loadLyric:Z

    return v0
.end method

.method public isPlayState()Z
    .registers 2

    .line 203
    iget-boolean v0, p0, Lof/mediaserver/hz/HzMediaInfo;->playState:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HzMediaInfo{sourceType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lof/mediaserver/hz/HzMediaInfo;->sourceType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", playState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lof/mediaserver/hz/HzMediaInfo;->playState:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", newPlayState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lof/mediaserver/hz/HzMediaInfo;->newPlayState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lof/mediaserver/hz/HzMediaInfo;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", title=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lof/mediaserver/hz/HzMediaInfo;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", artist=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lof/mediaserver/hz/HzMediaInfo;->artist:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", album=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lof/mediaserver/hz/HzMediaInfo;->album:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", duration="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lof/mediaserver/hz/HzMediaInfo;->duration:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", progress="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lof/mediaserver/hz/HzMediaInfo;->progress:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", path="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lof/mediaserver/hz/HzMediaInfo;->path:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", isFav="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lof/mediaserver/hz/HzMediaInfo;->isFav:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", loadLyric="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lof/mediaserver/hz/HzMediaInfo;->loadLyric:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", cover=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lof/mediaserver/hz/HzMediaInfo;->cover:[B

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", coverUrl=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lof/mediaserver/hz/HzMediaInfo;->coverUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dest",
            "flags"
        }
    .end annotation

    .line 88
    iget p2, p0, Lof/mediaserver/hz/HzMediaInfo;->sourceType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    iget-object p2, p0, Lof/mediaserver/hz/HzMediaInfo;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 90
    iget-object p2, p0, Lof/mediaserver/hz/HzMediaInfo;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 91
    iget-object p2, p0, Lof/mediaserver/hz/HzMediaInfo;->artist:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 92
    iget-object p2, p0, Lof/mediaserver/hz/HzMediaInfo;->album:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 93
    iget p2, p0, Lof/mediaserver/hz/HzMediaInfo;->duration:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 94
    iget p2, p0, Lof/mediaserver/hz/HzMediaInfo;->progress:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 95
    iget-object p2, p0, Lof/mediaserver/hz/HzMediaInfo;->path:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 96
    iget-object p2, p0, Lof/mediaserver/hz/HzMediaInfo;->cover:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 97
    iget-object p2, p0, Lof/mediaserver/hz/HzMediaInfo;->coverUrl:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 98
    iget-object p2, p0, Lof/mediaserver/hz/HzMediaInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 99
    iget-boolean p2, p0, Lof/mediaserver/hz/HzMediaInfo;->isFav:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 100
    iget-boolean p2, p0, Lof/mediaserver/hz/HzMediaInfo;->playState:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 101
    iget-boolean p2, p0, Lof/mediaserver/hz/HzMediaInfo;->loadLyric:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 102
    iget p2, p0, Lof/mediaserver/hz/HzMediaInfo;->newPlayState:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    iget-object p2, p0, Lof/mediaserver/hz/HzMediaInfo;->extra:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    return-void
.end method
