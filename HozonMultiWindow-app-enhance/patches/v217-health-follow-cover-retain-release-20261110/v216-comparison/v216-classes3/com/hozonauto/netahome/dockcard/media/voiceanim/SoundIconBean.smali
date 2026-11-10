.class public Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;
.super Ljava/lang/Object;
.source "SoundIconBean.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private mediaSource:I

.field private sourceName:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->mediaSource:I

    .line 11
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->sourceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMediaSource()I
    .registers 2

    .line 15
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->mediaSource:I

    return v0
.end method

.method public getSourceName()Ljava/lang/String;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->sourceName:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SoundIconBean{mediaSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->mediaSource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\uff0csourceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->sourceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
