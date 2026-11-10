.class public Lcom/hozonauto/netahome/dockcard/media/MediaManager;
.super Ljava/lang/Object;
.source "MediaManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/MediaManager$Holder;
    }
.end annotation


# instance fields
.field private final mCardList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mCurrentMode:Ljava/lang/Integer;

.field private mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

.field private mMediaInfoMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    .line 28
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCardList:Ljava/util/ArrayList;

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;

    .line 45
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->initCardList()V

    .line 46
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->loadLastMode()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaManager$1;)V
    .registers 2

    .line 25
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
    .registers 1

    .line 50
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager$Holder;->access$100()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    return-object v0
.end method

.method private initCardList()V
    .registers 3

    .line 59
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCardList:Ljava/util/ArrayList;

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCardList:Ljava/util/ArrayList;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCardList:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCardList:Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private loadLastMode()V
    .registers 4

    const-string v0, "media_sp"

    .line 54
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "last_media_mode"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "loadLastMode currentMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public addMediaInfo(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
    .registers 4

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->invalidateSource(I)V

    .line 138
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getCurrentMode()I
    .registers 3

    .line 155
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedExternalId()I

    move-result v0

    if-eqz v0, :cond_7

    return v0

    :cond_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    monitor-enter v0

    .line 156
    :try_start_a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_12
    move-exception v1

    .line 157
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_12

    throw v1
.end method

.method public getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
    .registers 4

    .line 148
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    const/4 p1, 0x0

    return-object p1

    .line 151
    :cond_e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    return-object p1
.end method

.method public getSourceName(I)Ljava/lang/String;
    .registers 3

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->externalName(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    packed-switch p1, :pswitch_data_34

    const-string p1, ""

    return-object p1

    .line 123
    :pswitch_d
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_yun_ting:I

    goto :goto_2a

    .line 120
    :pswitch_10
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_bili:I

    goto :goto_2a

    .line 126
    :pswitch_13
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_netease:I

    goto :goto_2a

    .line 114
    :pswitch_16
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_vohico:I

    goto :goto_2a

    .line 117
    :pswitch_19
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_xima:I

    goto :goto_2a

    .line 99
    :pswitch_1c
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_qq:I

    goto :goto_2a

    .line 108
    :pswitch_1f
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_mini_programe:I

    goto :goto_2a

    .line 111
    :pswitch_22
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_fm:I

    goto :goto_2a

    .line 105
    :pswitch_25
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_usb:I

    goto :goto_2a

    .line 102
    :pswitch_28
    sget p1, Lcom/hozonauto/netahome/dockcard/R$string;->media_source_name_bt:I

    .line 133
    :goto_2a
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_34
    .packed-switch 0x1
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
    .end packed-switch
.end method

.method public getSourceResId(I)I
    .registers 2

    packed-switch p1, :pswitch_data_22

    .line 91
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_bluetooth:I

    return p1

    .line 86
    :pswitch_6
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_kradio:I

    return p1

    .line 84
    :pswitch_9
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_bilibili:I

    return p1

    .line 88
    :pswitch_c
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_netease:I

    return p1

    .line 80
    :pswitch_f
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_vohico:I

    return p1

    .line 82
    :pswitch_12
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_xima:I

    return p1

    .line 72
    :pswitch_15
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_qq:I

    return p1

    .line 76
    :pswitch_18
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_miniprogram:I

    return p1

    .line 78
    :pswitch_1b
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_radio:I

    return p1

    .line 74
    :pswitch_1e
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_usb:I

    return p1

    nop

    :pswitch_data_22
    .packed-switch 0x2
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method public lyricChanged(ILjava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 234
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    if-eqz v0, :cond_7

    .line 235
    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateLyric(ILjava/util/List;)V

    :cond_7
    return-void
.end method

.method public mediaInfoChanged(I)V
    .registers 6

    .line 205
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onMetadataChanged(I)V

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v0

    if-nez v0, :cond_18

    const-string p1, "MediaManager"

    const-string v0, "mediaInfoChanged getMediaInfo is null"

    .line 207
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 212
    :cond_18
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_45

    .line 213
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    .line 214
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_28
    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    .line 215
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result v3

    if-eqz v3, :cond_28

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I

    move-result v3

    if-eq v3, p1, :cond_28

    const/4 v3, 0x0

    .line 216
    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setPlaying(Z)V

    goto :goto_28

    .line 222
    :cond_45
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    if-eqz p1, :cond_4c

    .line 223
    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    :cond_4c
    return-void
.end method

.method public mediaProgressChanged(I)V
    .registers 3

    .line 228
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onProgress(I)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    if-eqz v0, :cond_a

    .line 229
    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateProgress(I)V

    :cond_a
    return-void
.end method

.method public pauseAndPlaySource(II)V
    .registers 4

    if-ne p1, p2, :cond_3

    return-void

    .line 190
    :cond_3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 191
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_1a

    :cond_13
    const/4 v0, 0x7

    if-eq p1, v0, :cond_1a

    const/16 v0, 0x9

    if-ne p1, v0, :cond_21

    .line 192
    :cond_1a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlMediaPause(I)V

    .line 195
    :cond_21
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlMediaPlay(I)V

    return-void
.end method

.method public removeMediaInfo(I)V
    .registers 3

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->invalidateSource(I)V

    .line 143
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onMetadataRemoved(I)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public repeatModeChanged(II)V
    .registers 4

    .line 240
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    if-eqz v0, :cond_7

    .line 241
    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->repeatModeChanged(II)V

    :cond_7
    return-void
.end method

.method public setCurrentMode(I)V
    .registers 6

    .line 161
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onSourceChanged(I)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    monitor-enter v0

    :try_start_d
    const-string v1, "MediaManager"

    .line 162
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setCurrentMode mCurrentMode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", currentMode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, p1, :cond_37

    .line 164
    monitor-exit v0

    return-void

    .line 166
    :cond_37
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->updateCurCard(I)V

    .line 167
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    const/4 v1, 0x4

    if-eq p1, v1, :cond_72

    const/4 v1, 0x7

    if-eq p1, v1, :cond_72

    const/16 v1, 0x9

    if-ne p1, v1, :cond_4f

    goto :goto_72

    :cond_4f
    const-string v1, "MediaManager"

    .line 171
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "saveCurrentMode mCurrentMode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "media_sp"

    .line 172
    invoke-static {v1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    move-result-object v1

    const-string v2, "last_media_mode"

    invoke-virtual {v1, v2, p1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->putInt(Ljava/lang/String;I)V

    .line 173
    monitor-exit v0

    return-void

    .line 169
    :cond_72
    :goto_72
    monitor-exit v0

    return-void

    :catchall_74
    move-exception p1

    .line 173
    monitor-exit v0
    :try_end_76
    .catchall {:try_start_d .. :try_end_76} :catchall_74

    throw p1
.end method

.method public setMediaHolder(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V
    .registers 2

    .line 177
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    return-void
.end method

.method public setNewSongAudioSource(I)V
    .registers 3

    .line 199
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    if-eqz v0, :cond_7

    .line 200
    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->setNewSongAudioSource(I)V

    :cond_7
    return-void
.end method
