# Normalized method deltas

Static comparison only. Debug/register-count directives are omitted; only labels declared in the method are renamed, in first-occurrence order outside strings. Instructions, registers, type descriptors, arguments and constants are retained. Equality is evidence, not a semantic proof.

## MediaManager.smali getCurrentMode()I

Original 219–248; current 221–255.

```diff
--- original
+++ current
@@ -1,16 +1,21 @@
 .method public getCurrentMode()I
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedExternalId()I
+move-result v0
+if-eqz v0, :L0
+return v0
+:L0
 iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
 monitor-enter v0
-:L0
+:L1
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
 invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I
 move-result v1
 monitor-exit v0
 return v1
-:L1
+:L2
 move-exception v1
 monitor-exit v0
-:L2
-.catchall {:L0 .. :L2} :L1
+:L3
+.catchall {:L1 .. :L3} :L2
 throw v1
 .end method
```

## MediaManager.smali mediaInfoChanged(I)V

Original 484–568; current 496–586.

```diff
--- original
+++ current
@@ -1,41 +1,47 @@
 .method public mediaInfoChanged(I)V
+invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z
+move-result v0
+if-nez v0, :L0
+return-void
+:L0
+invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onMetadataChanged(I)V
 invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
 move-result-object v0
-if-nez v0, :L0
+if-nez v0, :L1
 const-string p1, "MediaManager"
 const-string v0, "mediaInfoChanged getMediaInfo is null"
 invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
 return-void
-:L0
+:L1
 invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z
 move-result v1
-if-eqz v1, :L1
+if-eqz v1, :L2
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;
 invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;
 move-result-object v1
 invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
 move-result-object v1
-:L2
 :L3
+:L4
 invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
 move-result v2
-if-eqz v2, :L1
+if-eqz v2, :L2
 invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
 move-result-object v2
 check-cast v2, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
 invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z
 move-result v3
-if-eqz v3, :L2
+if-eqz v3, :L3
 invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I
 move-result v3
-if-eq v3, p1, :L2
+if-eq v3, p1, :L3
 const/4 v3, 0x0
 invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setPlaying(Z)V
-goto :L3
-:L1
+goto :L4
+:L2
 iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
-if-eqz p1, :L4
+if-eqz p1, :L5
 invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
-:L4
+:L5
 return-void
 .end method
```

## MediaManager.smali setCurrentMode(I)V

Original 669–800; current 691–828.

```diff
--- original
+++ current
@@ -1,7 +1,13 @@
 .method public setCurrentMode(I)V
+invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
+move-result v0
+if-nez v0, :L0
+return-void
+:L0
+invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onSourceChanged(I)V
 iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
 monitor-enter v0
-:L0
+:L1
 const-string v1, "MediaManager"
 new-instance v2, Ljava/lang/StringBuilder;
 invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
@@ -18,10 +24,10 @@
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
 invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I
 move-result v1
-if-ne v1, p1, :L1
+if-ne v1, p1, :L2
 monitor-exit v0
 return-void
-:L1
+:L2
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
 move-result-object v1
 invoke-virtual {v1, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->updateCurCard(I)V
@@ -29,13 +35,13 @@
 move-result-object v1
 iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
 const/4 v1, 0x4
-if-eq p1, v1, :L2
+if-eq p1, v1, :L3
 const/4 v1, 0x7
-if-eq p1, v1, :L2
+if-eq p1, v1, :L3
 const/16 v1, 0x9
-if-ne p1, v1, :L3
-goto :L4
-:L3
+if-ne p1, v1, :L4
+goto :L5
+:L4
 const-string v1, "MediaManager"
 new-instance v2, Ljava/lang/StringBuilder;
 invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
@@ -52,14 +58,14 @@
 invoke-virtual {v1, v2, p1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->putInt(Ljava/lang/String;I)V
 monitor-exit v0
 return-void
-:L2
-:L4
+:L3
+:L5
 monitor-exit v0
 return-void
-:L5
+:L6
 move-exception p1
 monitor-exit v0
-:L6
-.catchall {:L0 .. :L6} :L5
+:L7
+.catchall {:L1 .. :L7} :L6
 throw p1
 .end method
```

## MediaStatusManager.smali lambda$onMediaServiceConnected$2$MediaStatusManager()V

Original 2022–2191; current 2123–2300.

```diff
--- original
+++ current
@@ -17,7 +17,11 @@
 invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
 iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
+invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
+move-result v4
+if-eqz v4, :L1
 invoke-interface {v1, v2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V
+:L1
 const/4 v1, 0x0
 iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I
 iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
@@ -25,9 +29,9 @@
 invoke-interface {v2, v3, v1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaSourceState(II)I
 move-result v2
 const/16 v4, 0x14
-if-eq v2, v4, :L1
+if-eq v2, v4, :L2
 iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I
-:L1
+:L2
 sget-object v3, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$gEaox2g3GXvbOy0Uq1FOsHJUxFY;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$gEaox2g3GXvbOy0Uq1FOsHJUxFY;
 invoke-static {v3}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V
 iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
@@ -35,11 +39,11 @@
 invoke-interface {v3, v4, v1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaSourceState(II)I
 move-result v3
 const/4 v4, -0x1
-if-eq v3, v4, :L2
+if-eq v3, v4, :L3
 iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I
 sget-object v4, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$fuqRp6TwVdyBQgfJKIJwAWmZo1o;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$fuqRp6TwVdyBQgfJKIJwAWmZo1o;
 invoke-static {v4}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V
-:L2
+:L3
 new-instance v4, Ljava/lang/StringBuilder;
 invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
 const-string v5, "onMediaServiceConnected btState="
@@ -52,21 +56,25 @@
 move-result-object v2
 invoke-static {v0, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V
 const/16 v2, 0xe
-if-ne v3, v2, :L3
+if-ne v3, v2, :L4
 invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncUsbRepeatMode()V
-:L3
+:L4
 invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncQQRepeatMode()V
 invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncNetEaseRepeatMode()V
 iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
 iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
+invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
+move-result v4
+if-eqz v4, :L5
 invoke-interface {v2, v1, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;
 move-result-object v1
 iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;
 invoke-interface {v2, v1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V
-:L4
-.catch Ljava/lang/Exception; {:L0 .. :L4} :L5
-goto :L6
 :L5
+:L6
+.catch Ljava/lang/Exception; {:L0 .. :L6} :L7
+goto :L8
+:L7
 move-exception v1
 new-instance v2, Ljava/lang/StringBuilder;
 invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
@@ -76,6 +84,6 @@
 invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
 move-result-object v1
 invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V
-:L6
+:L8
 return-void
 .end method
```

## MediaStatusManager.smali lambda$updateCurCard$8$MediaStatusManager(I)V

Original 2224–2251; current 2338–2370.

```diff
--- original
+++ current
@@ -1,16 +1,21 @@
 .method public synthetic lambda$updateCurCard$8$MediaStatusManager(I)V
+invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
+move-result v0
+if-nez v0, :L0
+return-void
 :L0
+:L1
 iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaConnected:Z
-if-eqz v0, :L1
+if-eqz v0, :L2
 iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
 invoke-interface {v0, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V
-:L2
-.catch Landroid/os/RemoteException; {:L0 .. :L2} :L3
-goto :L4
 :L3
+.catch Landroid/os/RemoteException; {:L1 .. :L3} :L4
+goto :L5
+:L4
 move-exception p1
 invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V
-:L1
-:L4
+:L2
+:L5
 return-void
 .end method
```

## MediaStatusManager$5.smali onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V

Original 260–745; current 236–753.

```diff
--- original
+++ current
@@ -4,6 +4,17 @@
 Landroid/os/RemoteException;
 }
 .end annotation
+invoke-static/range {p0 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->dispatchOemInfo(Ljava/lang/Object;Ljava/lang/Object;)Z
+move-result v0
+if-eqz v0, :L0
+return-void
+:L0
+invoke-static/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemInfo(Ljava/lang/Object;)Z
+move-result v0
+if-nez v0, :L1
+return-void
+:L1
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V
 move-object/from16 v0, p0
 move-object/from16 v1, p1
 new-instance v2, Ljava/lang/StringBuilder;
@@ -15,9 +26,9 @@
 move-result-object v2
 const-string v3, "MediaStatusManager"
 invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
-if-nez v1, :L0
-return-void
-:L0
+if-nez v1, :L2
+return-void
+:L2
 invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getSourceType()I
 move-result v2
 invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getId()Ljava/lang/String;
@@ -46,136 +57,136 @@
 move-result-object v14
 invoke-virtual {v14, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
 move-result-object v14
-if-nez v14, :L1
+if-nez v14, :L3
 new-instance v14, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
 invoke-direct {v14, v2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;-><init>(I)V
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
 move-result-object v15
 invoke-virtual {v15, v2, v14}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->addMediaInfo(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
-:L1
+:L3
 const/4 v15, 0x1
 const/16 v16, 0x0
-if-ne v2, v15, :L2
+if-ne v2, v15, :L4
 const-string v15, "unknow"
 invoke-static {v15, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
 move-result v15
-if-eqz v15, :L3
-if-eqz v10, :L4
-return-void
-:L4
+if-eqz v15, :L5
+if-eqz v10, :L6
+return-void
+:L6
 move/from16 v7, v16
 move v8, v7
 const/4 v4, 0x0
 const/4 v5, 0x0
 const/4 v6, 0x0
-:L3
-if-nez v12, :L5
-move/from16 v15, v16
-goto :L6
 :L5
-array-length v15, v12
-:L6
-invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCoverUrl()Ljava/lang/String;
-move-result-object v1
-invoke-static {v9, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
-move-result v1
-if-eqz v1, :L7
-invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCoverSize()I
-move-result v1
-if-ne v1, v15, :L7
-move/from16 v1, v16
+if-nez v12, :L7
+move/from16 v15, v16
 goto :L8
 :L7
+array-length v15, v12
+:L8
+invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCoverUrl()Ljava/lang/String;
+move-result-object v1
+invoke-static {v9, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
+move-result v1
+if-eqz v1, :L9
+invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCoverSize()I
+move-result v1
+if-ne v1, v15, :L9
+move/from16 v1, v16
+goto :L10
+:L9
 const/4 v1, 0x1
-:L8
+:L10
 invoke-virtual {v14, v9}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setCoverUrl(Ljava/lang/String;)V
 invoke-virtual {v14, v15}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setCoverSize(I)V
 invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAlbum()Ljava/lang/String;
 move-result-object v9
 invoke-static {v6, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
 move-result v9
-if-eqz v9, :L9
+if-eqz v9, :L11
 invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getDuration()I
 move-result v9
-if-eq v7, v9, :L10
-goto :L11
-:L10
-move/from16 v15, v16
-goto :L12
-:L9
+if-eq v7, v9, :L12
+goto :L13
+:L12
+move/from16 v15, v16
+goto :L14
 :L11
+:L13
 const/4 v15, 0x1
-:L12
+:L14
 move/from16 v17, v15
 move v15, v1
 move/from16 v1, v17
-goto :L13
-:L2
+goto :L15
+:L4
 const/4 v1, 0x2
 const/4 v9, -0x1
-if-eq v2, v1, :L14
+if-eq v2, v1, :L16
 const/4 v1, 0x5
-if-eq v2, v1, :L14
+if-eq v2, v1, :L16
 const/16 v1, 0x8
-if-ne v2, v1, :L15
-goto :L16
-:L15
+if-ne v2, v1, :L17
+goto :L18
+:L17
 invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;
 move-result-object v1
 invoke-static {v4, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
 move-result v1
-if-eqz v1, :L17
+if-eqz v1, :L19
 invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getArtist()Ljava/lang/String;
 move-result-object v1
 invoke-static {v5, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
 move-result v1
-if-eqz v1, :L17
+if-eqz v1, :L19
 invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAlbum()Ljava/lang/String;
 move-result-object v1
 invoke-static {v6, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
 move-result v1
-if-nez v1, :L18
-goto :L19
-:L18
+if-nez v1, :L20
+goto :L21
+:L20
 invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;
 move-result-object v1
-if-eqz v1, :L20
-goto :L21
-:L17
+if-eqz v1, :L22
+goto :L23
 :L19
+:L21
 const/4 v1, 0x0
 invoke-virtual {v14, v9, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setLyricList(ILjava/util/List;)V
-goto :L22
-:L14
+goto :L24
 :L16
+:L18
 const/4 v1, 0x0
 invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getId()Ljava/lang/String;
 move-result-object v15
 invoke-static {v3, v15}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
 move-result v15
-if-nez v15, :L23
+if-nez v15, :L25
 invoke-virtual {v14, v9, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setLyricList(ILjava/util/List;)V
-:L22
+:L24
 const/4 v1, 0x1
-goto :L24
+goto :L26
+:L25
+invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;
+move-result-object v1
+if-eqz v1, :L22
 :L23
-invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;
-move-result-object v1
-if-eqz v1, :L20
-:L21
 move/from16 v1, v16
 move v15, v1
-goto :L13
-:L20
+goto :L15
+:L22
 move/from16 v1, v16
-:L24
+:L26
 const/4 v15, 0x1
-:L13
-if-eqz v10, :L25
+:L15
+if-eqz v10, :L27
 iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
 invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2200(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I
 move-result v9
-if-eq v9, v2, :L25
+if-eq v9, v2, :L27
 iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
 invoke-static {v9, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2202(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;
@@ -184,10 +195,20 @@
 invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I
 move-result v1
 invoke-virtual {v9, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedPointMediaCardPlay(I)V
-goto :L26
-:L25
+goto :L28
+:L27
 move/from16 v16, v1
-:L26
+:L28
+move/from16 v18, v2
+move-object/from16 v19, v14
+move-object/from16 v20, v3
+move-object/from16 v21, v4
+move-object/from16 v22, v5
+move-object/from16 v23, v6
+move/from16 v24, v7
+move/from16 v25, v16
+invoke-static/range {v18 .. v25}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->begin(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Object;
+move-result-object v17
 invoke-virtual {v14, v3}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setId(Ljava/lang/String;)V
 invoke-virtual {v14, v4}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setTitle(Ljava/lang/String;)V
 invoke-virtual {v14, v5}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setArtist(Ljava/lang/String;)V
@@ -209,29 +230,41 @@
 invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->hasNext()Z
 move-result v1
 invoke-virtual {v14, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setHasNext(Z)V
-if-eqz v15, :L27
-if-eqz v12, :L28
+if-nez v15, :L29
+move-object/from16 v3, v17
+invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->replacesPending(Ljava/lang/Object;)Z
+move-result v3
+if-eqz v3, :L30
+:L29
+if-eqz v12, :L31
 array-length v1, v12
 const/16 v3, 0x64
-if-ge v1, v3, :L29
-goto :L30
-:L29
+if-ge v1, v3, :L32
+goto :L33
+:L32
 iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
-new-instance v3, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;
-move/from16 v15, v16
-invoke-direct {v3, v0, v2, v12, v15}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;I[BZ)V
+move-object v3, v1
+move v4, v2
+move-object v5, v12
+move-object/from16 v6, v17
+invoke-static/range {v3 .. v6}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->work(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I[BLjava/lang/Object;)Ljava/lang/Runnable;
+move-result-object v3
 invoke-static {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2300(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Ljava/lang/Runnable;)V
 return-void
-:L28
-:L30
+:L31
+:L33
 move/from16 v15, v16
 const/4 v1, 0x0
 invoke-virtual {v14, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setCover(Landroid/graphics/Bitmap;)V
-goto :L31
-:L27
-move/from16 v15, v16
-:L31
+goto :L34
+:L30
+move/from16 v15, v16
+:L34
 iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
-invoke-static {v1, v2, v15}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZ)V
+move-object v3, v1
+move v4, v2
+move v5, v15
+move-object/from16 v6, v17
+invoke-static/range {v3 .. v6}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->notifyCurrent(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZLjava/lang/Object;)V
 return-void
 .end method
```

## MediaStatusManager$5.smali onMediaSourceChanged(I)V

Original 747–763; current 755–766.

```diff
--- original
+++ current
@@ -4,8 +4,7 @@
 Landroid/os/RemoteException;
 }
 .end annotation
-new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;
-invoke-direct {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;-><init>(I)V
-invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V
+iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
+invoke-static {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->onOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;I)V
 return-void
 .end method
```

## MediaStatusManager$5.smali onPlayStateChanged(IZ)V

Original 765–774; current 768–783.

```diff
--- original
+++ current
@@ -4,5 +4,11 @@
 Landroid/os/RemoteException;
 }
 .end annotation
+invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z
+move-result v0
+if-nez v0, :L0
+return-void
+:L0
+invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onPlaybackState(IZ)V
 return-void
 .end method
```

## SoundIconViewHelper.smali initSoundIconPics()V

Original 302–505; current 302–363.

```diff
--- original
+++ current
@@ -1,4 +1,5 @@
 .method private initSoundIconPics()V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->init(Ljava/lang/Object;)V
 const-string v0, "sound.mode.sp_1.0"
 invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;
 move-result-object v1
@@ -18,82 +19,13 @@
 move-result v1
 if-eqz v1, :L0
 invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundData()V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
 return-void
 :L0
 const-class v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;
-invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->jsonToArrayList(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;
+invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->restoreLegacy(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;
 move-result-object v0
 iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
-move-result v0
-const/4 v1, 0x4
-if-ge v0, v1, :L1
-invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundData()V
-return-void
-:L1
-const/4 v0, 0x0
-const/4 v1, 0x0
-iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
-move-result-object v3
-:L2
-:L3
-invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z
-move-result v4
-const/4 v5, 0x1
-const/16 v6, 0xa
-if-eqz v4, :L4
-invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;
-move-result-object v4
-check-cast v4, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;
-invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I
-move-result v7
-const/16 v8, 0x8
-if-ne v7, v8, :L5
-move-object v0, v4
-goto :L3
-:L5
-invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I
-move-result v4
-if-ne v4, v6, :L2
-move v1, v5
-goto :L3
-:L4
-if-nez v1, :L6
-new-instance v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;
-invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
-move-result-object v3
-invoke-virtual {v3, v6}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;
-move-result-object v3
-invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V
-iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-invoke-virtual {v3, v5, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
-:L6
-iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z
-if-eqz v1, :L7
-if-nez v0, :L7
-iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->netEaseIcon:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;
-invoke-virtual {v0, v5, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
-goto :L8
-:L7
-iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z
-if-nez v1, :L9
-if-eqz v0, :L9
-iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
-:L9
-:L8
-new-instance v0, Ljava/lang/StringBuilder;
-invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
-const-string v1, "initSoundIconPics--iconList:"
-invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
-iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-invoke-virtual {v1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;
-move-result-object v1
-invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
-invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
-move-result-object v0
-invoke-static {v2, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
 return-void
 .end method
```

## SoundIconViewHelper.smali init(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;)V

Original 964–977; current 751–776.

```diff
--- original
+++ current
@@ -1,6 +1,17 @@
 .method public init(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;)V
+invoke-static {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->prepareHelper(Ljava/lang/Object;Ljava/lang/Object;)Z
+move-result v0
+if-nez v0, :L0
+return-void
+:L0
 iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mContext:Landroid/content/Context;
 iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
+iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mHandler:Landroid/os/Handler;
+iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDelayRunnable:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;
+invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
+new-instance v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;
+invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V
+iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDelayRunnable:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;
 invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconView()V
 return-void
 .end method
```

## SoundIconViewHelper.smali initSoundIconView()V

Original 979–1059; current 778–861.

```diff
--- original
+++ current
@@ -31,6 +31,9 @@
 move-result-object v0
 invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getCurrentMode()I
 move-result v0
+invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->restoredId(Ljava/lang/Object;I)I
+move-result v0
+invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreSelection(I)V
 invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showCurIcon(I)V
 return-void
 .end method
```

## SoundIconViewHelper.smali lambda$setOnAudioSourceSelect$0$SoundIconViewHelper(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V

Original 1061–1076; current 863–874.

```diff
--- original
+++ current
@@ -1,8 +1,11 @@
 .method public synthetic lambda$setOnAudioSourceSelect$0$SoundIconViewHelper(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
-invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I
+invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->listenerCurrent(Ljava/lang/Object;)Z
 move-result v0
-invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I
-move-result v1
-invoke-interface {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;->onPageSelect(II)V
+if-nez v0, :L0
+return-void
+:L0
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;
+move-result-object v0
+invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreCardSelection(Ljava/lang/Object;Ljava/lang/Object;)V
 return-void
 .end method
```

## SoundIconViewHelper.smali setCurrentSource(I)V

Original 1084–1181; current 882–886.

```diff
--- original
+++ current
@@ -1,48 +1,4 @@
 .method public setCurrentSource(I)V
-iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z
-move-result v0
-if-eqz v0, :L0
-return-void
-:L0
-iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-const/4 v1, 0x0
-invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
-move-result-object v0
-check-cast v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;
-invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I
-move-result v0
-if-ne v0, p1, :L1
-return-void
-:L1
-const/4 v0, 0x0
-iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
-move-result-object v2
-:L2
-invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
-move-result v3
-if-eqz v3, :L3
-invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
-move-result-object v3
-check-cast v3, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;
-invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I
-move-result v4
-if-ne v4, p1, :L2
-move-object v0, v3
-:L3
-if-nez v0, :L4
-return-void
-:L4
-iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
-iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
-invoke-virtual {v2, v1, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
-const/4 v0, 0x1
-invoke-direct {p0, v0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V
-iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mOnAudioSourceSelect:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;
-if-eqz v0, :L5
-invoke-interface {v0, p1, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;->onPageSelect(II)V
-:L5
+invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->rejectUnleasedSource(Ljava/lang/Object;I)V
 return-void
 .end method
```

## SoundIconViewHelper.smali setOnAudioSourceSelect(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V

Original 1324–1338; current 898–917.

```diff
--- original
+++ current
@@ -1,4 +1,9 @@
 .method public setOnAudioSourceSelect(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
+invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->listenerCurrent(Ljava/lang/Object;)Z
+move-result v0
+if-nez v0, :L0
+return-void
+:L0
 iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mOnAudioSourceSelect:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;
 new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewHelper$-PxrjilJysBbj5RnjTN8l_X0Cmw;
 invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewHelper$-PxrjilJysBbj5RnjTN8l_X0Cmw;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
```

## SoundIconViewHelper.smali showCurIcon(I)V

Original 1340–1434; current 919–1006.

```diff
--- original
+++ current
@@ -31,12 +31,10 @@
 invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
 goto :L4
 :L3
-new-instance v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;
-invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
-move-result-object v0
-invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;
-move-result-object v0
-invoke-direct {v1, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V
+const/4 v0, 0x1
+const/4 v1, 0x0
+invoke-direct {p0, v0, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V
+return-void
 :L4
 iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;
 const/4 v0, 0x0
```

## DockCardMediaHolder.smali <init>(Landroid/view/View;)V

Original 41–185; current 41–204.

```diff
--- original
+++ current
@@ -34,8 +34,13 @@
 invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
 move-result-object p1
 iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->prepareCard(Ljava/lang/Object;)Z
+move-result v0
+if-nez v0, :L0
+invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initListener()V
+return-void
+:L0
 invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initMusicCardSize()V
-invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initNetEaseSource()V
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
 move-result-object p1
 invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;
@@ -46,6 +51,15 @@
 sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->init(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;)V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->constructionReady(Ljava/lang/Object;)Z
+move-result v0
+if-nez v0, :L1
+invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initListener()V
+return-void
+:L1
+invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initNetEaseSource()V
+const/4 v0, 0x1
+invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->onMusicCardSizeChanged(Z)V
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
 move-result-object p1
 new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$xrqjMjY3aiYuAedhv-f8MD_qyuA;
@@ -60,5 +74,7 @@
 new-instance v0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;
 invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V
 invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->addFontScaleChangedListener(Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;)V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->bind(Ljava/lang/Object;)V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->bind(Ljava/lang/Object;)V
 return-void
 .end method
```

## DockCardMediaHolder.smali initNetEaseSource()V

Original 421–490; current 440–472.

```diff
--- original
+++ current
@@ -11,23 +11,6 @@
 invoke-direct {v4}, Landroid/os/Handler;-><init>()V
 invoke-direct {v3, p0, v4, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/os/Handler;Landroid/content/ContentResolver;)V
 const/4 v4, 0x0
-invoke-virtual {v0, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
-invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
-move-result-object v0
-new-instance v1, Ljava/lang/StringBuilder;
-invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
-const-string v2, "initNetEaseSource init value="
-invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
-invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
-invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
-move-result-object v1
-const-string v2, "DockCardMediaHolder"
-invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
-invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
-move-result-object v1
-const-string v2, "1"
-invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
-move-result v0
-invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->setHasNetEaseSource(Z)V
+invoke-static {p0, v0, v2, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->registerCardObserver(Ljava/lang/Object;Landroid/content/ContentResolver;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
 return-void
 .end method
```

## DockCardMediaHolder.smali lambda$new$0$DockCardMediaHolder(II)V

Original 2333–2410; current 2321–2408.

```diff
--- original
+++ current
@@ -1,4 +1,14 @@
 .method public synthetic lambda$new$0$DockCardMediaHolder(II)V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z
+move-result v0
+if-nez v0, :L0
+return-void
+:L0
+invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectExternal(Ljava/lang/Object;II)Z
+move-result v0
+if-eqz v0, :L1
+return-void
+:L1
 new-instance v0, Ljava/lang/StringBuilder;
 invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
 const-string v1, "soundIconViewHelper onPageSelect fromSource="
@@ -21,13 +31,13 @@
 move-result-object p1
 invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
 move-result-object p1
-if-nez p1, :L0
+if-nez p1, :L2
 new-instance p1, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
 invoke-direct {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;-><init>(I)V
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
 move-result-object v0
 invoke-virtual {v0, p2, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->addMediaInfo(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
-:L0
+:L2
 iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
 iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;
 invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->resetCoverAnim()V
```

## DockCardMediaHolder.smali onMusicCardSizeChanged(Z)V

Original 2412–2579; current 2410–2599.

```diff
--- original
+++ current
@@ -1,4 +1,10 @@
 .method public onMusicCardSizeChanged(Z)V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderMediaReady(Ljava/lang/Object;)Z
+move-result v0
+if-nez v0, :L0
+return-void
+:L0
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V
 invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;
 move-result-object v0
 invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
@@ -24,43 +30,49 @@
 invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V
 invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
 move-result p1
-if-eqz p1, :L0
+if-eqz p1, :L1
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
 return-void
-:L0
+:L1
 iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z
 const-string v1, "1"
 invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
 move-result v1
-if-nez v1, :L1
+if-nez v1, :L2
 const-string v1, "00"
 invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v0
-if-eqz v0, :L2
-goto :L3
-:L2
+if-eqz v0, :L3
+goto :L4
+:L3
 const/4 v0, 0x0
 iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z
-goto :L4
-:L1
-:L3
+goto :L5
+:L2
+:L4
 const/4 v0, 0x1
 iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z
-:L4
+:L5
 iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z
-if-ne v0, p1, :L5
+if-ne v0, p1, :L6
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
 return-void
-:L5
+:L6
 invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;
 move-result-object p1
 invoke-virtual {p1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
 move-result-object p1
 iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z
-if-eqz v0, :L6
+if-eqz v0, :L7
 sget v0, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_58:I
-goto :L7
-:L6
+goto :L8
+:L7
 sget v0, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_42:I
-:L7
+:L8
 invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
 move-result p1
 iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
@@ -74,9 +86,15 @@
 move-result-object v0
 invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
 move-result-object p1
-if-nez p1, :L8
+if-nez p1, :L9
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
 return-void
-:L8
+:L9
 invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
 return-void
 .end method
```

## DockCardMediaHolder.smali updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

Original 2792–3716; current 2824–3778.

```diff
--- original
+++ current
@@ -2,6 +2,18 @@
 .annotation build Landroidx/annotation/NonNull;
 .end annotation
 .end param
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z
+move-result v0
+if-nez v0, :L0
+return-void
+:L0
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->renderExternal(Ljava/lang/Object;)Z
+move-result v0
+if-eqz v0, :L1
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
+return-void
+:L1
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
 move-result-object v0
 invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I
@@ -20,12 +32,14 @@
 invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I
 move-result v1
-if-eq v0, v1, :L0
+if-eq v0, v1, :L2
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z
 move-result v0
-if-nez v0, :L1
-return-void
-:L1
+if-nez v0, :L3
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
+return-void
+:L3
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I
 move-result v0
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
@@ -34,35 +48,39 @@
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
 move-result-object v1
 invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setCurrentMode(I)V
-:L0
+:L2
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;
 move-result-object v1
 invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
 move-result v1
-if-eqz v1, :L2
+if-eqz v1, :L4
 invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateEmptyView(I)V
-return-void
-:L2
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
+return-void
+:L4
 const/4 v1, 0x1
-if-ne v0, v1, :L3
+if-ne v0, v1, :L5
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
 move-result-object v3
 invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getBtConnectState()I
 move-result v3
-if-ne v3, v1, :L4
-:L3
+if-ne v3, v1, :L6
+:L5
 const/16 v3, 0xa
 const/4 v4, 0x2
-if-ne v0, v4, :L5
+if-ne v0, v4, :L7
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
 move-result-object v5
 invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getUsbConnectState()I
 move-result v5
-if-ne v5, v3, :L5
-:L4
+if-ne v5, v3, :L7
+:L6
 invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateEmptyView(I)V
-return-void
-:L5
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
+return-void
+:L7
 iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;
 invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
 move-result-object v5
@@ -74,7 +92,7 @@
 const/4 v7, 0x0
 invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->setVisibility(I)V
 const/4 v5, 0x5
-if-ne v0, v4, :L6
+if-ne v0, v4, :L8
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
 move-result-object v8
 invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getUsbRepeatMode()I
@@ -108,9 +126,9 @@
 iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;
 invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V
-goto/16 :L7
-:L6
-if-ne v0, v5, :L8
+goto/16 :L9
+:L8
+if-ne v0, v5, :L10
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
 move-result-object v8
 invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getQQRepeatMode()I
@@ -140,9 +158,9 @@
 iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;
 invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V
-goto/16 :L7
-:L8
-if-ne v0, v6, :L9
+goto/16 :L9
+:L10
+if-ne v0, v6, :L11
 invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
 move-result-object v8
 invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getNetEaseRepeatMode()I
@@ -162,31 +180,31 @@
 invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getSubType()I
 move-result v8
-if-ne v8, v1, :L10
+if-ne v8, v1, :L12
 iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
 iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;
 invoke-virtual {v8, v7}, Landroid/widget/Button;->setEnabled(Z)V
 iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
 iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;
 invoke-virtual {v8, v7}, Landroid/widget/Button;->setEnabled(Z)V
-goto :L11
-:L10
-iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
-iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;
-invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V
-iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
-iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;
-invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V
+goto :L13
+:L12
+iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
+iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;
+invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V
+iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
+iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;
+invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V
+:L13
+iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
+iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;
+invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V
+iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
+iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;
+invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V
+goto :L9
 :L11
-iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
-iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;
-invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V
-iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
-iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;
-invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V
-goto :L7
-:L9
-if-ne v0, v3, :L12
+if-ne v0, v3, :L14
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav()Z
 move-result v8
 invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateFavStateView(Z)V
@@ -219,8 +237,8 @@
 iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;
 invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V
-goto :L7
-:L12
+goto :L9
+:L14
 iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
 iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;
 invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V
@@ -236,7 +254,7 @@
 iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;
 invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V
-:L7
+:L9
 iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlSmallContent:Landroid/widget/RelativeLayout;
 invoke-virtual {v8, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V
@@ -253,29 +271,29 @@
 move-result-object v8
 invoke-static {v2, v8}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
 iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I
-if-ne v2, v0, :L13
+if-ne v2, v0, :L15
 iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
 iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;
 invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->resetCoverAnim()V
-:L13
+:L15
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getArtist()Ljava/lang/String;
 move-result-object v2
 const/4 v8, 0x6
-if-eq v0, v8, :L14
-if-ne v0, v3, :L15
-:L14
+if-eq v0, v8, :L16
+if-ne v0, v3, :L17
+:L16
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAlbum()Ljava/lang/String;
 move-result-object v2
-:L15
+:L17
 iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z
-if-eqz v3, :L16
+if-eqz v3, :L18
 iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
 invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
 move-result-object v3
 invoke-virtual {v3, v7}, Landroid/view/ViewGroup;->setVisibility(I)V
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isLoadLyric()Z
 move-result v3
-if-nez v3, :L17
+if-nez v3, :L19
 const/4 v1, -0x1
 iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
@@ -305,24 +323,24 @@
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;
 invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
-goto :L18
-:L17
-iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I
-if-ne v2, v0, :L19
 goto :L20
 :L19
+iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I
+if-ne v2, v0, :L21
+goto :L22
+:L21
 move v1, v7
-:L20
+:L22
 invoke-direct {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateBigCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V
-goto :L18
-:L16
+goto :L20
+:L18
 iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
 invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
 move-result-object v3
 invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->setVisibility(I)V
-if-eq v0, v5, :L21
-if-eq v0, v4, :L21
-if-eq v0, v6, :L21
+if-eq v0, v5, :L23
+if-eq v0, v4, :L23
+if-eq v0, v6, :L23
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;
 invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setVisibility(I)V
@@ -341,20 +359,20 @@
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;
 invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
-goto :L18
-:L21
+goto :L20
+:L23
 iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I
-if-ne v2, v0, :L22
-goto :L23
-:L22
+if-ne v2, v0, :L24
+goto :L25
+:L24
 move v1, v7
-:L23
+:L25
 invoke-direct {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateSmallCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V
-:L18
+:L20
 invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updatePlayState(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;
 move-result-object v1
-if-eqz v1, :L24
+if-eqz v1, :L26
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;
@@ -365,8 +383,8 @@
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;
 move-result-object v2
 invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setCover(Landroid/graphics/Bitmap;)V
-goto :L25
-:L24
+goto :L27
+:L26
 iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;
 sget v2, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_default_cover_ep32:I
@@ -375,24 +393,28 @@
 iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;
 const/4 v2, 0x0
 invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setCover(Landroid/graphics/Bitmap;)V
-:L25
+:L27
 iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z
-if-nez v1, :L26
+if-nez v1, :L28
 iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;
 invoke-virtual {p1, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V
-return-void
-:L26
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
+return-void
+:L28
 invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getDuration()I
 move-result v1
 const/16 v2, -0x64
-if-ne v1, v2, :L27
-if-ne v0, v8, :L27
+if-ne v1, v2, :L29
+if-ne v0, v8, :L29
 iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;
 invoke-virtual {p1, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V
-return-void
-:L27
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
+return-void
+:L29
 iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
 iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;
 invoke-virtual {v0, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V
@@ -424,5 +446,7 @@
 invoke-static {v1, v2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;
 move-result-object p1
 invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V
+invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V
 return-void
 .end method
```

## MainActivity.smali onDestroy()V

Original 3454–3617; current 3687–3857.

```diff
--- original
+++ current
@@ -1,4 +1,8 @@
 .method protected onDestroy()V
+invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->desktopDestroyed(Landroid/app/Activity;)V
+invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssRelease(Landroid/app/Activity;)V
+invoke-static {p0}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->release(Landroid/app/Activity;)V
+invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->detach(Landroid/app/Activity;)V
 invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V
 iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mWidgetButtonManager:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;
 if-eqz v0, :L0
```

