.method private initSoundIconPics()V
    .locals 9

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->init(Ljava/lang/Object;)V
    const-string v0, "sound.mode.sp_1.0"

    .line 198
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initSoundIconPics--soundList:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SoundIconViewHelper"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 201
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundData()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
    return-void

    .line 205
    :cond_0
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->restoreLegacy(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    .line 206
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 207
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundData()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
    return-void

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 213
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    const/16 v6, 0xa

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    .line 214
    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v7

    const/16 v8, 0x8

    if-ne v7, v8, :cond_3

    move-object v0, v4

    goto :goto_0

    .line 216
    :cond_3
    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v4

    if-ne v4, v6, :cond_2

    move v1, v5

    goto :goto_0

    :cond_4
    if-nez v1, :cond_5

    .line 222
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v3

    invoke-virtual {v3, v6}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V

    .line 223
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v3, v5, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 225
    :cond_5
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    if-eqz v1, :cond_6

    if-nez v0, :cond_6

    .line 226
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->netEaseIcon:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v0, v5, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 227
    :cond_6
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    if-nez v1, :cond_7

    if-eqz v0, :cond_7

    .line 228
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 231
    :cond_7
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initSoundIconPics--iconList:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
    return-void
.end method