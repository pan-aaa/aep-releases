# Static excerpts

2026-11-19. Actual source excerpts only. No generated runtime events or simulation. Line numbers refer to the bound source bytes in INPUTS.json.

## Metadata replay and receipt

`target/java/com/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot.java`

```text
70:     static boolean dispatchNative(Object callback, Object value) {
71:         if (value == null) { trace(FollowDiagnostics.nextRouteSequence(),0,FollowDiagnostics.ROUTE_META_IN,1,0,null,-1); return false; } // Original null diagnostic remains authoritative.
72:         final boolean main = Looper.myLooper() == Looper.getMainLooper();
73:         if (main && replayCallback == callback && replayValue == value) return false;
74:         final long sequence=FollowDiagnostics.nextRouteSequence();
75:         final int id;
76:         try { id = source(value); }
77:         catch (ReflectiveOperationException | RuntimeException invalid) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,2,0,null,-1); return false; }
78:         if (!SourceCatalog.isOem(id)) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,3,id,null,-1); return false; }
79:         try { OemPackageDiagnostics.metadata(id,value,sequence); } catch(Throwable ignored) { }
80:         final Packet packet;
81:         synchronized (LOCK) {
82:             Object revision = new Object(); REVISIONS[id] = revision;
83:             if (!SourceRuntime.allowOemMetadata(id)) { trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,4,id,SelectionGuard.current(),-1); return true; }
84:             packet = new Packet(callback, value, id, SelectionGuard.current(), revision,sequence);
85:             trace(sequence,0,FollowDiagnostics.ROUTE_META_IN,0,id,packet.stamp,packet.at);
86:             if (!main) {
87:                 if(pendingNative!=null) trace(pendingNative.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,6,pendingNative.id,pendingNative.stamp,pendingNative.at);
88:                 pendingNative = packet;
89:                 if (!nativePosted) { nativePosted = true; MAIN.post(NATIVE_DELIVERY); }
90:                 return true;
91:             }
92:         }
93:         // Synchronous delivery uses the same replay guard, so the original body still runs exactly once.
94:         deliverNative(packet);
95:         return true;
96:     }
97:     private static void deliverNative(Packet packet) {
98:         if (packet == null) return;
99:         if (!SelectionGuard.accepts(packet.stamp)) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,1,packet.id,packet.stamp,packet.at); return; }
100:         if (!SourceRuntime.allowOemMetadata(packet.id)) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,2,packet.id,packet.stamp,packet.at); return; }
101:         long age = SystemClock.elapsedRealtime() - packet.at;
102:         if (age < 0 || age > DEADLINE_MS) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,3,packet.id,packet.stamp,packet.at); return; }
103:         synchronized (LOCK) { if (REVISIONS[packet.id] != packet.revision) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,4,packet.id,packet.stamp,packet.at); return; } }
104:         if (!invokeTraced(packet.callback,packet.value,packet.traceSequence,0,packet.id,packet.stamp,packet.at)) return;
105:         trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,0,packet.id,packet.stamp,packet.at);
106:         synchronized (LOCK) {
107:             if (REVISIONS[packet.id] != packet.revision) { trace(packet.traceSequence,0,FollowDiagnostics.ROUTE_META_DELIVERY,5,packet.id,packet.stamp,packet.at); return; }
108:             com.hozonauto.netahome.dockcard.media.McLyricEngine.acceptNativeMetadataPause(packet.pause);
109:         }
171:     private static final class Packet {
172:         final Object callback, value, revision; final int id; final SelectionGuard.Stamp stamp;
173:         final long at = SystemClock.elapsedRealtime();
174:         final com.hozonauto.netahome.dockcard.media.McLyricEngine.NativeMetadataPause pause;
175:         final long traceSequence;
176:         Packet(Object sink, Object info, int source, SelectionGuard.Stamp captured, Object sequence,long diagnosticSequence) {
177:             callback = sink; value = info; id = source; stamp = captured; revision = sequence; traceSequence=diagnosticSequence;
178:             pause = com.hozonauto.netahome.dockcard.media.McLyricEngine.captureNativeMetadataPause(info, at, stamp);
```

## Main-thread dispatch is always queued

`target/decoded/smali_classes2/com/hozonauto/commonbase/utils/ThreadUtils.smali`

```text
39: .method public static runOnMainThread(Ljava/lang/Runnable;)V
40:     .locals 1
41: 
42:     .line 22
43:     sget-object v0, Lcom/hozonauto/commonbase/utils/ThreadUtils;->handler:Landroid/os/Handler;
44: 
45:     invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
46: 
47:     return-void
48: .end method
49: 
50: .method public static runOnMainThread(Ljava/lang/Runnable;J)V
51:     .locals 1
52: 
53:     .line 32
54:     sget-object v0, Lcom/hozonauto/commonbase/utils/ThreadUtils;->handler:Landroid/os/Handler;
55: 
56:     invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
57: 
58:     return-void
59: .end method
```

## OEM metadata ingress

`target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager$5.smali`

```text
236: .method public onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V
237:     .locals 26
238:     .annotation system Ldalvik/annotation/Throws;
239:         value = {
240:             Landroid/os/RemoteException;
241:         }
242:     .end annotation
243: 
244:     invoke-static/range {p0 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->dispatchOemInfo(Ljava/lang/Object;Ljava/lang/Object;)Z
245:     move-result v0
246:     if-eqz v0, :follow_metadata_main
247:     return-void
248:     :follow_metadata_main
249:     invoke-static/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemInfo(Ljava/lang/Object;)Z
250:     move-result v0
251:     if-nez v0, :sources_oem_info
252:     return-void
253:     :sources_oem_info
254:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V
255:     move-object/from16 v0, p0
641:     invoke-virtual {v14, v3}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setId(Ljava/lang/String;)V
642: 
643:     .line 588
644:     invoke-virtual {v14, v4}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setTitle(Ljava/lang/String;)V
645: 
646:     .line 589
647:     invoke-virtual {v14, v5}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setArtist(Ljava/lang/String;)V
648: 
649:     .line 590
650:     invoke-virtual {v14, v6}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setAlbum(Ljava/lang/String;)V
651: 
652:     .line 591
653:     invoke-virtual {v14, v7}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setDuration(I)V
654: 
655:     .line 592
656:     invoke-virtual {v14, v8}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setProgress(I)V
657: 
658:     .line 593
659:     invoke-virtual {v14, v10}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setPlaying(Z)V
660: 
661:     .line 594
662:     invoke-virtual {v14, v11}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setNewPlayState(I)V
721:     invoke-static/range {v3 .. v6}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->work(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I[BLjava/lang/Object;)Ljava/lang/Runnable;
722:     move-result-object v3
723: 
724:     invoke-static {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2300(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Ljava/lang/Runnable;)V
725: 
726:     return-void
727: 
728:     :cond_11
729:     :goto_b
730:     move/from16 v15, v16
731: 
732:     const/4 v1, 0x0
733: 
734:     .line 606
735:     invoke-virtual {v14, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setCover(Landroid/graphics/Bitmap;)V
736: 
737:     goto :goto_c
738: 
739:     :cond_12
740:     move/from16 v15, v16
741: 
742:     .line 623
743:     :goto_c
744:     iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
745: 
746:     move-object v3, v1
747:     move v4, v2
748:     move v5, v15
749:     move-object/from16 v6, v17
750:     invoke-static/range {v3 .. v6}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->notifyCurrent(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZLjava/lang/Object;)V
768: .method public onPlayStateChanged(IZ)V
769:     .locals 1
770:     .annotation system Ldalvik/annotation/Throws;
771:         value = {
772:             Landroid/os/RemoteException;
773:         }
774:     .end annotation
775: 
776:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z
777:     move-result v0
778:     if-nez v0, :sources_state_ingress
779:     return-void
780:     :sources_state_ingress
781:     invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onPlaybackState(IZ)V
782:     return-void
783: .end method
784: 
785: .method public onProgressChanged(I)V
786:     .locals 2
787: 
788:     .line 493
789:     new-instance v0, Ljava/lang/StringBuilder;
790: 
791:     invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
792: 
793:     const-string v1, "of_updateProgress progress="
794: 
795:     invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
796: 
797:     invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
798: 
799:     invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
800: 
801:     move-result-object v0
802: 
803:     const-string v1, "MediaStatusManager"
804: 
805:     invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
806: 
807:     .line 494
808:     new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$d_Az3olXSpii_h-u0dZQm_BSgeA;
809: 
810:     invoke-direct {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$d_Az3olXSpii_h-u0dZQm_BSgeA;-><init>(I)V
811: 
812:     invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->guardProgressTask(Ljava/lang/Runnable;)Ljava/lang/Runnable;
813: 
814:     move-result-object v0
815: 
816:     invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
817:     move-result-object v0
818:     invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V
819: 
820:     return-void
```

## OEM queued notification and five-second timer

`target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali`

```text
647: .method static synthetic lambda$mediaInfoChanged$6(ZI)V
648:     .locals 0
649: 
650:     if-eqz p0, :cond_0
651: 
652:     .line 700
653:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
654: 
655:     move-result-object p0
656: 
657:     invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setNewSongAudioSource(I)V
658: 
659:     .line 702
660:     :cond_0
661:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
662: 
663:     move-result-object p0
664: 
665:     invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mediaInfoChanged(I)V
666: 
667:     return-void
668: .end method
669: 
670: .method static synthetic lambda$new$7()V
671:     .locals 2
672: 
673:     .line 706
674:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
675: 
676:     move-result-object v0
677: 
678:     const/4 v1, -0x1
679: 
680:     invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setNewSongAudioSource(I)V
681: 
682:     return-void
683: .end method
760: .method private mediaInfoChanged(IZ)V
761:     .locals 3
762: 
763:     if-eqz p2, :cond_0
764: 
765:     .line 694
766:     iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->canNewSongRunnable:Ljava/lang/Runnable;
767: 
768:     invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->removeCallbacks(Ljava/lang/Runnable;)V
769: 
770:     .line 695
771:     iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->canNewSongRunnable:Ljava/lang/Runnable;
772: 
773:     const-wide/16 v1, 0x1388
774: 
775:     invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;J)V
776: 
777:     .line 698
778:     :cond_0
779:     new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;
780: 
781:     invoke-direct {v0, p2, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;-><init>(ZI)V
782: 
783:     invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
784:     move-result-object v0
785:     invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V
786: 
787:     return-void
788: .end method
```

## Map put, metadata callback, and timer wrapper

`target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaManager.smali`

```text
204: .method public addMediaInfo(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
205:     .locals 1
206: 
207:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->invalidateSource(I)V
208: 
209:     .line 138
210:     iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;
211: 
212:     invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
213: 
214:     move-result-object p1
215: 
216:     invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
217: 
218:     return-void
219: .end method
496: .method public mediaInfoChanged(I)V
497:     .locals 4
498: 
499:     .line 205
500:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z
501:     move-result v0
502:     if-nez v0, :sources_oem_only
503:     return-void
504:     :sources_oem_only
505:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onMetadataChanged(I)V
506:     invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
507: 
508:     move-result-object v0
839: .method public setNewSongAudioSource(I)V
840:     .locals 1
841: 
842:     .line 199
843:     iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
844: 
845:     if-eqz v0, :cond_0
846: 
847:     .line 200
848:     invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->setNewSongAudioSource(I)V
849: 
850:     :cond_0
851:     return-void
852: .end method
```

## Actual holder timer setter

`target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali`

```text
2649: .method public setNewSongAudioSource(I)V
2650:     .locals 3
2651: 
2652:     .line 391
2653:     iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I
2654: 
2655:     const/16 v1, 0x8
2656: 
2657:     const/4 v2, 0x5
2658: 
2659:     if-eq v0, v2, :cond_0
2660: 
2661:     if-eq v0, v1, :cond_0
2662: 
2663:     const/4 v2, 0x2
2664: 
2665:     if-eq v0, v2, :cond_0
2666: 
2667:     .line 392
2668:     iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I
2669: 
2670:     return-void
2671: 
2672:     .line 396
2673:     :cond_0
2674:     iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I
2675: 
2676:     const/4 v0, -0x1
2677: 
2678:     if-ne p1, v0, :cond_1
2679: 
2680:     .line 397
2681:     iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z
2682: 
2683:     if-eqz p1, :cond_1
2684: 
2685:     .line 398
2686:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
2687: 
2688:     iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricProgressBar:Lcom/hozonauto/commonbase/widget/HzProgressBar;
2689: 
2690:     invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V
2691: 
2692:     .line 399
2693:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
2694: 
2695:     iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;
2696: 
2697:     invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V
2698: 
2699:     .line 400
2700:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
2701: 
2702:     iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;
2703: 
2704:     invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V
2705: 
2706:     .line 401
2707:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
2708: 
2709:     iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;
2710: 
2711:     const/4 v0, 0x0
2712: 
2713:     invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V
2714: 
2715:     :cond_1
2716:     return-void
2717: .end method
2718: 
2719: .method public setWidget(Landroid/appwidget/AppWidgetHostView;I)V
2720:     .locals 0
2721:     .param p1    # Landroid/appwidget/AppWidgetHostView;
```

## Original receipt and track lifetime

`target/java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java`

```text
82:     private static final Runnable APPLY_STATE = new Runnable() {
83:         @Override public void run() {
84:             PendingState update;
85:             synchronized (McLyricEngine.class) { update = pendingState; pendingState = null; }
86:             if (update == null || update.revision != INGRESS.get()
87:                     || !SelectionGuard.accepts(update.selection) || !SelectionGuard.permitsAnonymousOem()) return;
88:             try { if (host != null) refreshTrack(); }
89:             catch (ReflectiveOperationException | RuntimeException error) {
90:                 clearTrack(9); diagnostic("playback_track", error); return;
91:             }
92:             if (update != null && update.identity == track && track != null && update.source == track.source) {
93:                 long age = SystemClock.elapsedRealtime() - update.receivedMs;
94:                 PausedDisplay held = retainedPause();
95:                 // Reject a late duplicate before it can change either the display or captured sample.
96:                 if (!update.playing && (age < 0 || age > 5000L)
97:                         && pausedDocumentAt(update.positionMs)) return;
98:                 explicitPlayback = true;
99:                 age = Math.max(0L, age);
100:                 if (held == null || update.playing || update.positionMs != held.progressMs || age > 5000L)
101:                     invalidatePausedDisplay(16);
102:                 confirmedPause = null; confirmedPauseSelection = null;
103:                 setPosition(update.positionMs + (update.playing ? age : 0L), update.playing);
104:                 captureHistorical(update.receivedMs, update.positionMs, update.playing);
105:                 // Metadata/progress getters alone cannot establish a real pause episode.
106:                 if (!update.playing && age <= 5000L && historicalSample != null
107:                         && historicalSample.track == track && historicalSample.state == LyricProtocol.PAUSED
108:                         && historicalSample.observedElapsedMs == update.receivedMs) {
109:                     confirmedPause = historicalSample; confirmedPauseSelection = update.selection;
110:                 }
111:                 render();
112:             }
113:         }
114:     };
173:     public static synchronized void onNativeIngress() {
174:         INGRESS.incrementAndGet();
175:         HISTORICAL.cancelPending();
176:         MAIN.removeCallbacks(INVALIDATE); MAIN.post(INVALIDATE);
195:     public static NativeMetadataPause captureNativeMetadataPause(Object info, long receivedMs,
196:                                                                  SelectionGuard.Stamp selection) {
197:         final LyricHost capturedHost = host;
198:         final long expectedIngress = INGRESS.get() + 1L;
199:         if (capturedHost == null || info == null || !SelectionGuard.accepts(selection)
200:                 || !SelectionGuard.permitsAnonymousOem()) return null;
201:         try {
202:             long age = SystemClock.elapsedRealtime() - receivedMs;
203:             int source = ((Integer) LyricHost.call(info, "getSourceType")).intValue();
204:             if (source < 1 || source > 10 || (selection.uiId != 0 && selection.uiId != source)
205:                     || age < 0 || age > 5000L
206:                     || ((Boolean) LyricHost.call(info, "isPlayState")).booleanValue()
207:                     || ((Integer) LyricHost.call(info, "getNewPlayState")).intValue() != 2) return null;
208:             LyricProtocol.Track song = LyricHost.track(source, info, 0L);
209:             long position = ((Integer) LyricHost.call(info, "getProgress")).longValue();
210:             if (song == null || position < 0 || (song.durationMs > 0 && position > song.durationMs)
211:                     || ((Integer) LyricHost.call(info, "getDuration")).longValue() < 0
212:                     || expectedIngress != INGRESS.get() + 1L) return null;
213:             OfflineMusicDiagnostics.repair(38, 0, OfflineMusicDiagnostics.capture(selection));
214:             return new NativeMetadataPause(song, capturedHost, selection, receivedMs, position, expectedIngress);
215:         } catch (ReflectiveOperationException | RuntimeException error) {
216:             diagnostic("metadata_pause_capture", error); return null;
217:         }
218:     }
219: 
220:     /** Confirm only the new Track produced by that exact successfully applied native notification. */
221:     public static void acceptNativeMetadataPause(NativeMetadataPause observed) {
222:         if (!mainThread() || observed == null || host == null || host != observed.owner
223:                 || !host.root.isAttachedToWindow()
224:                 || !SelectionGuard.accepts(observed.selection) || !SelectionGuard.permitsAnonymousOem()
225:                 || observed.expectedIngress != INGRESS.get() || historicalAwaitProgress) {
226:             if (observed != null) OfflineMusicDiagnostics.repair(38, 10, observed.diagnosticTrace);
227:             return;
228:         }
229:         try {
230:             long age = SystemClock.elapsedRealtime() - observed.receivedMs;
231:             if (age < 0 || age > 5000L || LyricHost.source() != observed.song.source) {
232:                 OfflineMusicDiagnostics.repair(38, 10, observed.diagnosticTrace); return;
233:             }
234:             refreshTrack();
235:             Object info = LyricHost.media(observed.song.source);
236:             if (track == null || !observed.song.sameSong(track) || info == null
237:                     || !observed.song.sameSong(LyricHost.track(observed.song.source, info, 0L))
238:                     || ((Integer) LyricHost.call(info, "getProgress")).longValue() != observed.positionMs
239:                     || ((Boolean) LyricHost.call(info, "isPlaying")).booleanValue()
240:                     || ((Integer) LyricHost.call(info, "getNewPlayState")).intValue() != 2) {
241:                 OfflineMusicDiagnostics.repair(38, 17, observed.diagnosticTrace); return;
242:             }
243:             synchronized (McLyricEngine.class) {
244:                 if (trackIngress != observed.expectedIngress || trackIngress != INGRESS.get()
245:                         || host != observed.owner || !SelectionGuard.accepts(observed.selection)
246:                         || historicalAwaitProgress) {
247:                     OfflineMusicDiagnostics.repair(38, 10, observed.diagnosticTrace); return;
248:                 }
249:                 explicitPlayback = true;
250:                 confirmedPause = null; confirmedPauseSelection = null;
251:                 setPosition(observed.positionMs, false);
252:                 captureHistorical(observed.receivedMs, observed.positionMs, false);
253:                 if (historicalSample != null && historicalSample.track == track
254:                         && historicalSample.state == LyricProtocol.PAUSED
255:                         && historicalSample.observedElapsedMs == observed.receivedMs
256:                         && historicalSample.positionMs == observed.positionMs) {
257:                     confirmedPause = historicalSample; confirmedPauseSelection = observed.selection;
258:                     OfflineMusicDiagnostics.repair(38, 1, OfflineMusicDiagnostics.track(track));
259:                 }
260:             }
261:             render();
262:         } catch (ReflectiveOperationException | RuntimeException error) {
263:             OfflineMusicDiagnostics.repair(38, 15, observed.diagnosticTrace);
264:             diagnostic("metadata_pause_apply", error);
265:         }
335:     public static void onProgress(int positionMs) {
336:         if (!mainThread() || host == null || positionMs < 0) return;
337:         try {
338:             refreshTrack();
339:             if (track == null) return;
340:             long receivedMs = historicalProgressReceiptMs >= 0
341:                     ? historicalProgressReceiptMs : SystemClock.elapsedRealtime();
342:             long age = SystemClock.elapsedRealtime() - receivedMs;
343:             PausedDisplay held = retainedPause();
344:             if (!playing && (age < 0 || age > 5000L) && pausedDocumentAt(positionMs)) return;
345:             age = Math.max(0L, age);
346:             // Native windows have no timestamps: discard them on a backwards seek or a large jump.
347:             long expected = positionNow();
348:             if (positionMs < progressMs || Math.abs(positionMs - expected) > 5000L) {
349:                 nativeWindow = null; nativeIndex = -1;
350:                 metadataFallback = true;
351:             }
352:             historicalAwaitProgress = false;
353:             if (held == null || playing || positionMs != held.progressMs || age > 5000L) invalidatePausedDisplay(16);
354:             setPosition(positionMs + (playing ? age : 0L), playing);
355:             captureHistorical(receivedMs, positionMs, playing); render();
356:         } catch (ReflectiveOperationException | RuntimeException error) { diagnostic("progress", error); }
357:     }
358: 
359:     /** Binder callback captures identity before posting; only one pending state event is retained. */
360:     public static void onPlaybackState(int source, boolean active) {
361:         OfflineMusicDiagnostics.record(26,0,OfflineMusicDiagnostics.source(source));
362:         LyricProtocol.Track identity = track;
363:         if (identity == null || identity.source != source) return;
364:         synchronized (McLyricEngine.class) {
365:             pendingState = new PendingState(identity, source, active);
366:             MAIN.removeCallbacks(APPLY_STATE);
367:             MAIN.post(APPLY_STATE);
368:         }
369:     }
370: 
371:     private static void refreshTrack() throws ReflectiveOperationException {
372:         if (SelectionGuard.externalSelected()) { if (track != null) clearTrack(8); return; }
373:         long revision = INGRESS.get();
374:         int source = LyricHost.source();
375:         Object info = LyricHost.media(source);
376:         LyricProtocol.Track next = info == null ? null : LyricHost.track(source, info, generation + 1);
377:         if (revision != INGRESS.get()) return;
378:         if (next == null) { if (track != null) clearTrack(6); return; }
379:         if (!next.sameSong(track) || trackIngress != revision) {
380:             clearTrack(7);
381:             long receivedMs = SystemClock.elapsedRealtime();
382:             long position = ((Integer) LyricHost.call(info, "getProgress")).longValue();
383:             boolean active = ((Boolean) LyricHost.call(info, "isPlaying")).booleanValue();
384:             synchronized (McLyricEngine.class) {
385:                 if (revision != INGRESS.get()) return;
386:                 track = new LyricProtocol.Track(source, next.id, next.title, next.artist, next.album,
387:                         next.durationMs, generation);
388:                 trackIngress = revision;
389:                 healthChanged();
390:             }
391:             setPosition(position, active);
392:             // Historical receipt of OEM metadata, not a source-atomic sample for strict admission.
393:             if (!historicalAwaitProgress) captureHistorical(receivedMs, position, active);
394:         } else if (!explicitPlayback && session == null) {
395:             boolean active = ((Boolean) LyricHost.call(info, "isPlaying")).booleanValue();
396:             if (active != playing) setPosition(positionNow(), active);
397:         }
398:     }
399: 
400:     private static void clearTrack(int diagnosticReason) {
401:         if(host!=null) { host.health.lastClear=diagnosticReason;host.health.display=LyricHealth.CLEARED; }
402:         if (track != null) OfflineMusicDiagnostics.record(23,0,OfflineMusicDiagnostics.track(track));
403:         generation++;
404:         track = null; trackIngress = -1; historicalSample = null; historicalAttempt = -1;
405:         nativeWindow = null; providerDocument = null; nativeIndex = -1;
406:         providerDocumentPresented = false; invalidatePausedDisplay(17);
407:         confirmedPause = null; confirmedPauseSelection = null;
408:         progressMs = 0; positionAtMs = 0; nativeAtMs = 0; nativeLineAtMs = 0;
409:         nativeLineProgressMs = 0; nativeDurationMs = 8000L; playing = false;
410:         explicitPlayback = false; metadataFallback = true;
411:         if (session != null) session.closed = true;
412:         session = null;
413:         HISTORICAL.stop();
414:         MAIN.removeCallbacks(EXPIRY);
415:         synchronized (McLyricEngine.class) {
416:             pendingState = null; pendingNative = null;
417:             MAIN.removeCallbacks(APPLY_STATE); MAIN.removeCallbacks(APPLY_NATIVE);
418:         }
419:         if (host != null) { host.restore(); host.view.clear(); }
```

## Retirement, retention, and render

`target/java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java`

```text
491:     static void disconnect(LyricProtocol.Session sender) {
492:         sender.closed = true;
493:         if (sender == session) {
494:             session = null; providerDocument = null; providerDocumentPresented = false; invalidatePausedDisplay(16);
495:             restorePlayback(); render();
496:         } else if (pausedDisplay != null && pausedDisplay.owner == sender) {
497:             invalidatePausedDisplay(16); restorePlayback(); render();
498:         }
499:     }
500: 
501:     /** Retire only the historical Run's already accepted stale paused sample, without renewing a lease. */
502:     static boolean retireHistoricalPause(LyricProtocol.Session sender, HistoricalLyricProvider.Sample sample) {
503:         LyricProtocol.requireLocalMain();
504:         synchronized (McLyricEngine.class) {
505:             long now = SystemClock.elapsedRealtime();
506:             int pauseCause = pauseRetirementRejection(sender, sample, now);
507:             OfflineMusicDiagnostics.pauseRetirementBoundary(sender == null ? track : sender.track, pauseCause);
508:             if (pauseCause != 0) {
509:                 if (confirmedPauseSelection != null && sender != null && sender == session
510:                         && track != null && sender.track == track && sample == historicalSample)
511:                     OfflineMusicDiagnostics.repair(39, 7, OfflineMusicDiagnostics.capture(confirmedPauseSelection));
512:                 return false;
513:             }
514:             pausedDisplay = new PausedDisplay(sender, sample, confirmedPauseSelection, documentPositionNow());
515:             OfflineMusicDiagnostics.repair(39, 1, OfflineMusicDiagnostics.track(track));
516:             sender.closed = true; session = null; providerDocument = null; providerDocumentPresented = false;
517:         }
518:         render();
519:         return true;
520:     }
521: 
522:     /** First failed original short-circuit group; never evaluates a later gate for logging. */
523:     private static int pauseRetirementRejection(LyricProtocol.Session sender, HistoricalLyricProvider.Sample sample, long now) {
524:         if (sender == null
525:                 || sender != session
526:                 || sender.closed
527:                 || !"historical.metadata.search".equals(sender.provider)) return 1;
528:         if (host == null
529:                 || !host.root.isAttachedToWindow()
530:                 || track == null) return 2;
531:         if (sender.track != track) return 3;
532:         if (sender.ingress != trackIngress
533:                 || trackIngress != INGRESS.get()) return 4;
534:         if (sample == null
535:                 || sample != historicalSample
536:                 || sample.track != track) return 5;
537:         if (sample.state != LyricProtocol.PAUSED) return 6;
538:         if (sample.positionMs != progressMs) return 7;
539:         if (now < sample.observedElapsedMs
540:                 || now - sample.observedElapsedMs <= 5000L) return 8;
541:         if (now < sender.lastReceivedMs
542:                 || now - sender.lastReceivedMs >= LyricProtocol.LEASE_MS) return 9;
543:         if (playing) return 10;
544:         if (!explicitPlayback) return 11;
545:         if (historicalAwaitProgress) return 12;
546:         if (confirmedPause == null
547:                 || confirmedPause.track != track
548:                 || confirmedPause.state != LyricProtocol.PAUSED) return 13;
549:         if (sample.sequence < confirmedPause.sequence
550:                 || sample.observedElapsedMs < confirmedPause.observedElapsedMs) return 14;
551:         if (!SelectionGuard.accepts(confirmedPauseSelection)
552:                 || !SelectionGuard.permitsAnonymousOem()) return 15;
553:         if (confirmedPause.positionMs != sample.positionMs) return 16;
554:         if (!pauseDocumentAvailable()) return 17;
555:         return 0;
556:     }
557: 
558:     /** Read-only duplicate rejection also covers the interval before the first Run retirement. */
559:     private static boolean pausedDocumentAt(long position) {
560:         PausedDisplay held = retainedPause();
561:         if (held != null) return position == held.progressMs;
562:         return host != null && host.root.isAttachedToWindow() && track != null
563:                 && trackIngress == INGRESS.get() && !playing && explicitPlayback && !historicalAwaitProgress
564:                 && position == progressMs && session != null && !session.closed
565:                 && session.track == track && session.ingress == trackIngress
566:                 && "historical.metadata.search".equals(session.provider)
567:                 && pauseDocumentAvailable()
568:                 && confirmedPause != null && confirmedPause.track == track
569:                 && confirmedPause.state == LyricProtocol.PAUSED && confirmedPause.positionMs == position
570:                 && SelectionGuard.accepts(confirmedPauseSelection) && SelectionGuard.permitsAnonymousOem()
571:                 && historicalSample != null && historicalSample.track == track
572:                 && historicalSample.state == LyricProtocol.PAUSED && historicalSample.positionMs == position
573:                 && historicalSample.sequence >= confirmedPause.sequence
574:                 && historicalSample.observedElapsedMs >= confirmedPause.observedElapsedMs;
575:     }
576: 
577:     /** Native priority need not discard an already accepted timed document at pause retirement. */
578:     private static boolean pauseDocumentAvailable() {
579:         return providerDocument != null && providerDocument.timed()
580:                 && (providerDocumentPresented || nativeWindow != null
581:                     || session!=null && !session.closed && session.track==track && session.ingress==trackIngress
582:                     && host!=null && host.retainsRestDocument(providerDocument,session,track,documentPositionNow()));
583:     }
584: 
585:     private static void invalidatePausedDisplay(int reason) {
586:         PausedDisplay previous = pausedDisplay;
587:         if (previous != null) OfflineMusicDiagnostics.repair(40, reason, previous.diagnosticTrace);
588:         pausedDisplay = null;
589:     }
590: 
591:     private static PausedDisplay retainedPause() {
592:         PausedDisplay held = pausedDisplay;
593:         return held != null && held.host == host && host != null && host.root.isAttachedToWindow()
594:                 && held.track == track && held.ingress == trackIngress && trackIngress == INGRESS.get()
595:                 && historicalSample != null && historicalSample.track == track
596:                 && historicalSample.state == LyricProtocol.PAUSED && historicalSample.positionMs == held.progressMs
597:                 && historicalSample.sequence >= held.sample.sequence
598:                 && historicalSample.observedElapsedMs >= held.sample.observedElapsedMs
599:                 && !playing && held.progressMs == progressMs
600:                 && !historicalAwaitProgress && SelectionGuard.accepts(held.selection)
601:                 && SelectionGuard.permitsAnonymousOem() ? held : null;
602:     }
632:     static void render() {
633:         if (!mainThread() || host == null) return;
634:         if (SelectionGuard.externalSelected()) {
635:             if (track != null) clearTrack(8);
636:             ExternalLyrics.present(host);
637:             LyricDiagnostics.record(LyricDiagnostics.EXTERNAL_ROUTE);
638:             return;
639:         }
640:         ExternalLyrics.stop();
641:         if (track != null && trackIngress != INGRESS.get()) clearTrack(1);
642:         ensureHistoricalProvider();
643:         long now = SystemClock.elapsedRealtime();
644:         if (session != null && now - session.lastReceivedMs >= LyricProtocol.LEASE_MS) {
645:             session.closed = true; session = null; providerDocument = null;
646:             providerDocumentPresented = false;
647:             restorePlayback();
648:         }
649:         if (nativeWindow != null && now - nativeAtMs >= NATIVE_LEASE_MS) {
650:             nativeWindow = null; nativeIndex = -1; metadataFallback = true;
651:         }
652:         PausedDisplay held = retainedPause();
653:         if (held == null) {
654:             invalidatePausedDisplay(10);
655:         }
656:         LyricDocument selected = displayDocument();
657:         long lyricPosition = held != null && selected == held.document ? held.positionMs : documentPositionNow();
658:         int index = selected == null ? -1 : selected == nativeWindow ? nativeIndex : selected.indexAt(lyricPosition);
659:         long duration = selected == nativeWindow ? nativeDurationMs
660:                 : selected == null ? 8000L : selected.lineDuration(index, track == null ? 0 : track.durationMs);
661:         long elapsed = selected == nativeWindow ? Math.max(0, positionNow() - nativeLineProgressMs)
662:                 : selected == null ? 0 : selected.elapsedInLine(index, lyricPosition);
663:         synchronized (McLyricEngine.class) {
664:             boolean current = track != null && trackIngress == INGRESS.get();
665:             LyricFrame frame=host.frame(current?selected:null,
666:                     selected==nativeWindow?selected:held!=null && selected==held.document?held:session,track);
667:             frame.clock(progressMs,lyricPosition,positionAtMs<=0?-1:now-positionAtMs,playing?1f:0f,playing);
668:             frame.event(LyricFrame.CLOCK,current?LyricFrame.READY:LyricFrame.INVALID_IDENTITY,
669:                     LyricFrame.NONE,host.view.healthRevision(),current?index:-1,false);
670:             boolean presented = host.present(current ? selected : null, current ? index : -1, duration, elapsed, playing,
671:                     generation, metadataFallback || !current, track,frame);
672:             providerDocumentPresented = presented && current && selected != null && selected == providerDocument
673:                     && session != null && !session.closed;
674:         }
675:         scheduleExpiry();
676:     }
677: 
678:     /** Explicit selected external adapter; anonymous OEM ingress stays unchanged. */
679:     public static void refreshExternal() { if (mainThread()) render(); }
680: 
681:     private static void scheduleExpiry() {
682:         MAIN.removeCallbacks(EXPIRY);
683:         long now = SystemClock.elapsedRealtime(), deadline = Long.MAX_VALUE;
684:         if (session != null) deadline = Math.min(deadline, session.lastReceivedMs + LyricProtocol.LEASE_MS);
685:         if (nativeWindow != null) deadline = Math.min(deadline, nativeAtMs + NATIVE_LEASE_MS);
686:         if (playing && nativeWindow == null && providerDocument != null) {
687:             long delay = providerDocument.nextChangeDelay(documentPositionNow());
688:             if (delay != Long.MAX_VALUE) deadline = Math.min(deadline, now + delay);
689:         }
690:         if (host != null && deadline != Long.MAX_VALUE) MAIN.postDelayed(EXPIRY, Math.max(1L, deadline - now));
691:     }
692: 
693:     private static void captureHistorical(long observed, long position, boolean active) {
694:         if (track == null || trackIngress != INGRESS.get() || historicalObservation == Long.MAX_VALUE
695:                 || observed < 0 || position < 0 || position > Integer.MAX_VALUE
696:                 || (track.durationMs > 0 && position > track.durationMs)) return;
697:         historicalSample = new HistoricalLyricProvider.Sample(track, ++historicalObservation, observed,
698:                 active ? LyricProtocol.PLAYING : LyricProtocol.PAUSED, position);
699:     }
700: 
701:     private static void ensureHistoricalProvider() {
702:         if (host == null || !host.root.isAttachedToWindow() || track == null || historicalAwaitProgress
703:                 || trackIngress != INGRESS.get() || historicalSample == null
704:                 || retainedPause() != null
705:                 || HISTORICAL.runningFor(track) || (session != null && !session.closed)
706:                 || historicalAttempt == historicalSample.sequence) return;
707:         historicalAttempt = historicalSample.sequence;
708:         HISTORICAL.start(host.root.getContext().getApplicationContext(), track);
709:     }
710: 
711:     private static long documentPositionNow() {
712:         long value = positionNow();
713:         // Original empirical +500ms is applied only here, never to playback or incoming timestamps.
714:         if (session != null && "historical.metadata.search".equals(session.provider)) value += 500L;
715:         return track != null && track.durationMs > 0 ? Math.min(value, track.durationMs) : value;
736:     }
737: 
738:     private static final class PendingState {
739:         final SelectionGuard.Stamp selection = SelectionGuard.current();
740:         final LyricProtocol.Track identity;
741:         final int source;
742:         final boolean playing;
743:         final long revision, receivedMs, positionMs;
744:         PendingState(LyricProtocol.Track key, int src, boolean active) {
745:             identity = key; source = src; playing = active; revision = INGRESS.get();
746:             receivedMs = SystemClock.elapsedRealtime(); positionMs = positionNow();
747:         }
748:     }
749: 
750:     /** One display-only record; it cannot submit, fetch, advance playback or schedule work. */
751:     private static final class PausedDisplay {
752:         final LyricProtocol.Session owner;
753:         final LyricProtocol.Track track;
754:         final LyricHost host;
755:         final LyricDocument document;
756:         final HistoricalLyricProvider.Sample sample;
757:         final OfflineMusicDiagnostics.Trace diagnosticTrace;
758:         final SelectionGuard.Stamp selection;
759:         final long ingress, progressMs, positionMs;
760:         PausedDisplay(LyricProtocol.Session retired, HistoricalLyricProvider.Sample accepted,
761:                       SelectionGuard.Stamp selected, long position) {
762:             owner = retired; track = McLyricEngine.track; host = McLyricEngine.host;
763:             document = providerDocument; sample = accepted; selection = selected;
764:             diagnosticTrace = OfflineMusicDiagnostics.track(track);
765:             ingress = trackIngress; progressMs = McLyricEngine.progressMs; positionMs = position;
766:         }
767:     }
```

## Real five-second Run exit

`target/java/com/hozonauto/netahome/dockcard/media/HistoricalLyricProvider.java`

```text
109:         void open() {
110:             // Capture the Run before connect: an old reply can never obtain a replacement Session.
111:             session = LyricProtocol.connect(LyricProtocol.VERSION, "historical.metadata.search");
112:             if (session.track() != track || !observe()) { close(); return; }
113:             request(); if (live()) main.postDelayed(this, POLL_MS);
114:         }
115: 
116:         boolean live() {
117:             return !closed && !cancelled && current == this && session != null && !session.closed
118:                     && session.track == track;
119:         }
120: 
121:         boolean observe() {
122:             if (!live()) { OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 1, 1); return false; }
123:             Sample sample = playback.read(track);
124:             long now = SystemClock.elapsedRealtime();
125:             int pauseCause = sampleRejection(sample, now);
126:             if (pauseCause != 0) {
127:                 OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 1, pauseCause);
128:                 LyricDiagnostics.record(LyricDiagnostics.SAMPLE_REJECTED, diagnosticRequest); return false;
129:             }
130:             if (now - sample.observedElapsedMs > MAX_AGE_MS) {
131:                 if (sample != last) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 1);
132:                 else if (!documentSent) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 2);
133:                 else if (sample.state != LyricProtocol.PAUSED) OfflineMusicDiagnostics.pauseBoundary(diagnosticRequest, 2, 3);
134:                 else if (McLyricEngine.retireHistoricalPause(session, sample)) {
135:                     // The engine closed this session. Normal close below still cancels every Run task;
136:                     // it must not issue a real disconnect for the separate display-only record.
137:                     session = null;
138:                 }
139:                 LyricDiagnostics.record(LyricDiagnostics.SAMPLE_REJECTED, diagnosticRequest); return false;
140:             }
141:             if (sample.sequence == lastObservation) return sample == last;
142:             last = sample; lastObservation = sample.sequence;
143:             if (!send(LyricProtocol.POSITION, null)) return false;
144:             return sample.state != LyricProtocol.STOPPED;
145:         }
146: 
147:         /** Same original observe predicate, grouped only to expose the first rejection. */
148:         int sampleRejection(Sample sample, long now) {
149:             if (!live()) return 1;
150:             if (sample == null
151:                     || sample.track != track) return 2;
152:             if (sample.sequence <= 0
153:                     || sample.sequence < lastObservation) return 3;
154:             if (sample.observedElapsedMs < 0
155:                     || now < sample.observedElapsedMs) return 4;
156:             if (sample.state < LyricProtocol.PLAYING
157:                     || sample.state > LyricProtocol.STOPPED) return 5;
158:             if (sample.positionMs < 0
159:                     || sample.positionMs > Integer.MAX_VALUE) return 6;
160:             if (sample.positionMs > track.durationMs) return 7;
161:             if ((last != null && sample.observedElapsedMs < last.observedElapsedMs)) return 8;
162:             return 0;
163:         }
164: 
165:         boolean send(int kind, String lrc) {
166:             if (!live() || last == null || eventSequence == Long.MAX_VALUE) return false;
167:             long now = SystemClock.elapsedRealtime();
168:             long age = now - last.observedElapsedMs;
169:             if (age < 0 || age > MAX_AGE_MS) return false;
170:             long position = last.positionMs;
171:             if (last.state == LyricProtocol.PLAYING) position += age;
172:             position = Math.min(track.durationMs, position);
173:             // Keep the original observation timestamp. Network completion cannot renew playback health.
174:             boolean accepted = session.submit(LyricProtocol.VERSION, track, ++eventSequence, last.observedElapsedMs,
175:                     LyricProtocol.TIME_UNIT, kind, last.state, position, lrc);
176:             if (kind == LyricProtocol.DOCUMENT) LyricDiagnostics.record(accepted
177:                     ? LyricDiagnostics.DOCUMENT_ACCEPTED : LyricDiagnostics.DOCUMENT_REJECTED, diagnosticRequest);
178:             return accepted;
181:         @Override public void run() {
182:             try {
183:                 if (!observe()) { close(); return; }
184:                 if (!documentSent && !busy) request();
185:                 if (live()) main.postDelayed(this, POLL_MS);
186:             } catch (RuntimeException unavailable) {
187:                 close(); McLyricEngine.diagnostic("historical_poll", unavailable);
188:             }
189:         }
190: 
191:         void request() {
192:             if (!live() || busy || documentSent) return;
193:             String hit = cached(key);
194:             if (hit != null) {
195:                 diagnosticCache=1;
196:                 LyricDiagnostics.record(LyricDiagnostics.CACHE_HIT, diagnosticRequest);
197:                 documentSent = send(LyricProtocol.DOCUMENT, hit);
198:                 if (!documentSent) close();
199:                 return;
200:             }
268:         void close() {
269:             if (closed) return;
270:             closed = true;
271:             if (current == this) current = null;
272:             main.removeCallbacks(this); main.removeCallbacks(requestTimeout); cancelWork(); last = null;
273:             LyricProtocol.Session previous = session; session = null;
274:             if (previous != null) previous.close();
275:         }
276:     }
277: 
278:     private static String cacheKey(LyricProtocol.Track track) {
279:         return track.source + ":" + part(track.id) + part(track.title) + part(track.artist)
280:                 + part(track.album) + track.durationMs;
281:     }
282:     private static String part(String value) { return value.length() + ":" + value; }
283: 
284:     private String cached(String key) {
285:         long now = SystemClock.elapsedRealtime();
286:         Iterator<Map.Entry<String, Cached>> iterator = cache.entrySet().iterator();
287:         while (iterator.hasNext()) {
288:             Cached item = iterator.next().getValue();
289:             if (now < item.created || now - item.created > CACHE_TTL_MS) { cachedChars -= item.lrc.length(); iterator.remove(); }
290:         }
291:         Cached value = cache.get(key); return value == null ? null : value.lrc;
292:     }
293: 
294:     private void put(String key, String lrc) {
295:         Cached previous = cache.put(key, new Cached(lrc, SystemClock.elapsedRealtime()));
296:         if (previous != null) cachedChars -= previous.lrc.length();
297:         cachedChars += lrc.length();
298:         Iterator<Map.Entry<String, Cached>> iterator = cache.entrySet().iterator();
299:         while ((cache.size() > CACHE_ENTRIES || cachedChars > CACHE_CHARS) && iterator.hasNext()) {
300:             cachedChars -= iterator.next().getValue().lrc.length(); iterator.remove();
301:         }
302:     }
303: 
304:     private void backoff() {
305:         failures = Math.min(4, failures + 1);
306:         retryAfter = SystemClock.elapsedRealtime() + Math.min(300000L, 60000L << (failures - 1));
307:     }
308: 
```

## Song equivalence versus identity

`target/java/com/hozonauto/netahome/dockcard/media/LyricProtocol.java`

```text
18:     public static final class Track {
19:         public final int source;
20:         public final String id, title, artist, album;
21:         public final long durationMs, generation;
22:         Track(int src, String key, String name, String singer, String record, long duration, long epoch) {
23:             source = src; id = key; title = name; artist = singer; album = record;
24:             durationMs = duration; generation = epoch;
25:         }
26:         boolean sameSong(Track other) {
27:             return other != null && source == other.source && id.equals(other.id)
28:                     && title.equals(other.title) && artist.equals(other.artist)
29:                     && album.equals(other.album) && durationMs == other.durationMs;
30:         }
31:     }
42:         public final String provider;
43:         final Track track;
44:         final long ingress;
45:         long lastSequence = -1, lastReceivedMs;
46:         boolean closed;
47:         Session(String name, Track identity, long revision) {
48:             provider = name; track = identity; ingress = revision; lastReceivedMs = SystemClock.elapsedRealtime();
49:         }
50:         public Track track() { requireLocalMain(); return track; }
51: 
52:         /** Every event carries version, identity, strictly increasing sequence and sender clock. */
53:         public boolean submit(int version, Track identity, long sequence, long sentElapsedMs,
54:                               String timeUnit, int kind, int state, long positionMs, String lrc) {
55:             requireLocalMain();
56:             long age = SystemClock.elapsedRealtime() - sentElapsedMs;
57:             if (closed || version != VERSION || identity != track || sequence < 0
58:                     || sequence <= lastSequence || !TIME_UNIT.equals(timeUnit) || age < 0 || age > 5000L
59:                     || state < PLAYING || state > STOPPED || kind < DOCUMENT || kind > DISCONNECT
60:                     || positionMs < 0 || positionMs > Integer.MAX_VALUE
61:                     || (track.durationMs > 0 && positionMs > track.durationMs)) return false;
62:             if (lrc != null && lrc.length() > LyricDocument.MAX_CHARS) return false;
63:             if (kind != DOCUMENT && lrc != null) return false;
64:             return McLyricEngine.submit(this, sequence, kind, state, positionMs, lrc);
65:         }
66:         public void close() {
67:             requireLocalMain();
68:             McLyricEngine.disconnect(this);
69:         }
70:     }
```

## Cover guard does not directly render

`target/java/com/hozonauto/netahome/dockcard/media/OemCoverGuard.java`

```text
25:     public static Object begin(int source, CardMediaInfo target, String id, String title,
26:             String artist, String album, int duration, boolean newSong) {
27:         main();
28:         if (source < 1 || source >= CURRENT.length || target == null) return null;
29:         synchronized (LOCK) {
30:             Ticket previous = CURRENT[source];
31:             boolean pending = previous != null && previous.work != null;
32:             SelectionGuard.Stamp stamp = SelectionGuard.current();
33:             TrackIdentity track = new TrackIdentity(id, title, artist, album, duration);
34:             // The host comparison is coarse; do not carry an older song's true into another tuple.
35:             boolean carry = !newSong && previous != null && previous.target.get() == target
36:                     && previous.stamp == stamp && freshLocked(previous)
37:                     && track.same(previous.track) && previous.pendingNewSong;
38:             invalidateLocked(source);
39:             Ticket next = new Ticket(source, target, stamp, pending, track, newSong || carry);
40:             CURRENT[source] = next;
41:             return next;
42:         }
48:         }
49:     }
50:     /** Invalidates before either map.put or map.remove. No UI, Binder or decode here. */
51:     public static void invalidateSource(int source) {
52:         if (source < 1 || source >= CURRENT.length) return;
53:         synchronized (LOCK) { invalidateLocked(source); }
82:     public static Runnable work(MediaStatusManager owner, int source, byte[] encoded, Object revision) {
83:         main();
84:         if (!(revision instanceof Ticket) || encoded == null) return EMPTY;
85:         synchronized (LOCK) {
86:             Ticket ticket = (Ticket) revision;
87:             if (ticket.source != source || !freshLocked(ticket) || ticket.work != null) return EMPTY;
88:             Work next = new Work(owner, ticket, encoded);
89:             ticket.work = next;
90:             return next;
91:         }
92:     }
93:     /** Both synchronous metadata notification and decoded delivery consume the current track bit. */
94:     public static void notifyCurrent(MediaStatusManager owner, int source, boolean newSong, Object revision) {
95:         main();
96:         if (owner == null) return;
97:         if (!(revision instanceof Ticket)) {
98:             // Preserve the original synchronous callback for an out-of-scope source.
99:             MediaStatusManager.access$2400(owner, source, newSong);
100:             return;
101:         }
102:         final boolean changed;
103:         synchronized (LOCK) {
104:             Ticket ticket = (Ticket) revision;
105:             if (ticket.source != source || !freshLocked(ticket)
106:                     || MediaManager.getInstance().getMediaInfo(source) != ticket.target.get()) return;
107:             changed = ticket.pendingNewSong;
108:             ticket.pendingNewSong = false;
109:         }
110:         // Keep the original five-second bookkeeping and queued UI notification body intact.
111:         MediaStatusManager.access$2400(owner, source, changed);
112:     }
113:     private static boolean freshLocked(Ticket ticket) {
114:         return CURRENT[ticket.source] == ticket && SelectionGuard.accepts(ticket.stamp)
115:                 && SourceRuntime.allowOemMetadata(ticket.source) && ticket.target.get() != null;
116:     }
117:     private static void recycle(Bitmap bitmap) {
181:                 if (!MAIN.post(delivery)) {
182:                     decoded = null;
183:                     if (ticket.work == this) ticket.work = null;
184:                     recycle(result);
185:                 }
186:             }
187:         }
188:         private void deliver() {
189:             main();
190:             final MediaStatusManager manager;
191:             synchronized (LOCK) {
192:                 Bitmap result = decoded;
193:                 decoded = null;
194:                 if (ticket.work == this) ticket.work = null;
195:                 CardMediaInfo target = ticket.target.get();
196:                 manager = owner.get();
197:                 if (cancelled || !freshLocked(ticket) || manager == null
198:                         || MediaManager.getInstance().getMediaInfo(ticket.source) != target) {
199:                     recycle(result);
200:                     return;
201:                 }
202:                 target.setCover(result); // MAIN; ownership transfers to the original cache/view.
203:             }
204:             // Original callback body still owns new-song bookkeeping and queued UI notification.
205:             notifyCurrent(manager, ticket.source, false, ticket);
206:         }
```

## Overlay owner, Host gates, and geometry

`target/java/com/hozonauto/netahome/dockcard/media/LyricHost.java`

```text
43:     final LyricHealth health=new LyricHealth();
44: 
45:     LyricHost(Object owner) throws ReflectiveOperationException {
46:         holder = new WeakReference<Object>(owner);
47:         Object binding = field(owner, "mDockCardItemMediaBinding");
48:         root = (ViewGroup) call(binding, "getRoot");
49:         bigField = owner.getClass().getDeclaredField("isBigMusicCard");
50:         bigField.setAccessible(true);
51:         expand = required("dock_card_cl_type_expand");
52:         progress = required("rl_music_progress");
53:         panel = required("dock_card_cl_play_panel");
54:         cover = required("media_cover_view");
55:         coverContainer = required("dock_card_media_cover");
56:         nativeLyric = required("lyric_view");
57:         spinner = required("lyric_progress_bar");
58:         small = required("rl_small_content");
59:         thumbnail = required("iv_small_cover");
60:         empty = required("dock_card_media_empty");
61:         title = (TextView) required("tv_music_title");
62:         subtitle = (TextView) required("tv_music_subtitle");
63:         view = new SmallLyricView(root.getContext());
64:         view.setTextColors(title.getCurrentTextColor(), subtitle.getCurrentTextColor());
65:         root.getOverlay().add(view);
66:         root.addOnAttachStateChangeListener(this);
67:         root.getViewTreeObserver().addOnPreDrawListener(this);
68:         view.setHealthOwner(this);
118:     private boolean present(LyricDocument doc, int index, long duration, long elapsed, boolean playing, long epoch,
119:                             boolean metadataFallback, LyricProtocol.Track track, String status,LyricFrame identity,int statusCause) {
120:         try {
121:         view.setFrameIdentity(identity);
122:         if(status==null && identity!=null && (identity.retired
123:                 || !com.hozonauto.netahome.dockcard.media.sources.SelectionGuard.accepts(identity.selection))) {
124:             identity.event(LyricFrame.HOST,LyricFrame.INVALID_IDENTITY,LyricFrame.NONE,view.healthRevision(),-1,false);
125:             restore();view.clear(LyricFrame.INVALID_IDENTITY);return false;
126:         }
127:         if (disposed || !root.isAttachedToWindow() || !root.isShown() || empty.isShown()
128:                 || !panel.isShown()) {
129:             health.display=disposed?LyricHealth.DISPOSED:!root.isAttachedToWindow()?LyricHealth.NOT_ATTACHED:
130:                     !root.isShown()?LyricHealth.ROOT_HIDDEN:empty.isShown()?LyricHealth.EMPTY_UI:LyricHealth.PANEL_HIDDEN;
131:             LyricDiagnostics.record(LyricDiagnostics.HOST_HIDDEN, OfflineMusicDiagnostics.track(track));
132:             if(identity!=null) identity.event(LyricFrame.HOST,LyricFrame.HIDDEN,LyricFrame.NONE,view.healthRevision(),-1,false);
133:             restore(); view.clear(LyricFrame.HIDDEN); return false;
175:             }
176:             applyProgressPolicy(compact);
177:             Rect source = box(expand), controls = box(panel);
178:             int top, bottom;
179:             if (big && status == null && (track == null || (track.source >= 1 && track.source <= 10))) {
180:                 // Preserve the disc while enhanced lyrics occupy the measured area below it.
181:                 override(coverContainer, View.VISIBLE);
182:                 override(cover, View.VISIBLE);
183:                 Rect disk = box(cover);
184:                 if (disk.height() <= 0 || disk.width() <= 0) {
185:                     geometry(OfflineMusicDiagnostics.GEOMETRY_DISC, track);
186:                     restoreOverlay(); view.clear(LyricFrame.GEOMETRY); return false;
187:                 }
188:                 top = Math.max(source.bottom + 9, disk.bottom + 20);
189:                 bottom = Math.min(box(progress).top - 30, controls.top - 9);
190:             } else {
191:                 top = source.bottom + 9;
192:                 bottom = controls.top - 9;
193:                 if (progress.isShown()) bottom = Math.min(bottom, box(progress).top - 9);
194:             }
195:             // Historical width is 546px; clamp it to the available target card width.
196:             int left = root.getPaddingLeft();
197:             int right = Math.min(root.getWidth() - root.getPaddingRight(), left + 546);
198:             top = Math.max(root.getPaddingTop(), top);
199:             bottom = Math.min(root.getHeight() - root.getPaddingBottom(), bottom);
200:             int height = Math.min(big ? bottom - top : 145, bottom - top);
201:             int minimumHeight = external && !big ? EXTERNAL_COMPACT_MIN_HEIGHT : 90;
202:             if (right <= left || height < minimumHeight) {
203:                 geometry(right <= left ? OfflineMusicDiagnostics.GEOMETRY_WIDTH
204:                         : OfflineMusicDiagnostics.GEOMETRY_HEIGHT, track);
205:                 restoreOverlay(); view.clear(LyricFrame.GEOMETRY); return false;
206:             }
207:             override(nativeLyric, View.INVISIBLE);
208:             override(spinner, View.INVISIBLE);
209:             // The paired XML moves title/artist/art above the lyrics, so keep it visible.
210:             if (view.getLeft() != left || view.getTop() != top || view.getRight() != right
211:                     || view.getBottom() != top + height) { view.cancelMotion();view.layout(left, top, right, top + height); }
212:             if (status != null) {
213:                 if(identity!=null) identity.event(LyricFrame.HOST,statusCause,
214:                         statusPreview.isEmpty()?LyricFrame.STATUS:LyricFrame.PRELUDE,view.healthRevision(),index,false);
215:                 view.setStatus(status, statusPreview,statusCause); return false;
216:             }
217:             view.setDiagnosticTrace(OfflineMusicDiagnostics.track(track));
218:             view.setFrame(doc, index, duration, elapsed, playing, epoch, big,rest,identity);
219:             health.display=LyricHealth.SUBMITTED;health.frame(view.healthRevision());
220:             LyricDiagnostics.record(LyricDiagnostics.HOST_PRESENT, OfflineMusicDiagnostics.track(track));
221:             if(identity!=null) identity.event(LyricFrame.HOST,LyricFrame.READY,rest?LyricFrame.REST:LyricFrame.LYRIC,
222:                     view.healthRevision(),index,view.transitioning());
223:             return !rest;
224:         } catch (ReflectiveOperationException | RuntimeException error) {
225:             health.display=LyricHealth.EXCEPTION;
226:             restoreOverlay(); view.clear(LyricFrame.FAILED); McLyricEngine.diagnostic("host_geometry", error); return false;
277:         if (!metadataMode) {
278:             restoreOverlay(); oldTitle = title.getText(); oldSubtitle = subtitle.getText(); metadataMode = true;
279:         }
280:         if (track != null) {
281:             if (!track.title.contentEquals(title.getText())) title.setText(track.title);
282:             if (!track.artist.contentEquals(subtitle.getText())) subtitle.setText(track.artist);
283:         }
284:         override(nativeLyric, View.INVISIBLE); override(spinner, View.INVISIBLE);
285:         int visibility = track == null ? View.INVISIBLE : View.VISIBLE;
286:         override(small, visibility); override(thumbnail, visibility);
287:         override(title, visibility); override(subtitle, visibility);
288:         // External art is the real app/metadata thumbnail supplied by SourceCard.
289:         if (big && (track == null || (track.source >= 1 && track.source <= 10))) {
290:             override(coverContainer, View.VISIBLE); override(cover, View.VISIBLE);
291:         }
292:     }
293: 
294:     void dispose(boolean reattach) {
295:         if (disposed) return;
296:         health.stop(this,reattach);
297:         disposed = true;
298:         restore(); view.clear(LyricFrame.DISPOSED);
299:         root.removeOnAttachStateChangeListener(this);
300:         if (root.getViewTreeObserver().isAlive()) root.getViewTreeObserver().removeOnPreDrawListener(this);
301:         view.setHealthOwner(null);
302:         root.getOverlay().remove(view);
303:         if (reattach) root.addOnAttachStateChangeListener(new Rebind(holder.get()));
304:         holder.clear();
305:     }
306: 
307:     @Override public boolean onPreDraw() {
308:         // OEM skin updates invalidate these TextViews even while playback is paused.
309:         view.setTextColors(title.getCurrentTextColor(), subtitle.getCurrentTextColor());
310:         McLyricEngine.render();
311:         return true;
312:     }
313:     @Override public void onViewAttachedToWindow(View v) { McLyricEngine.render(); }
```

## Overlay draw gates and paused frame

`target/java/com/hozonauto/netahome/dockcard/media/SmallLyricView.java`

```text
60:     void setFrame(LyricDocument doc,int row,long duration,long elapsed,
61:                   boolean active,long generation,boolean large,boolean resting,LyricFrame frame) {
62:         long now = SystemClock.uptimeMillis();
63:         String line=doc.lines().get(row);
64:         boolean same=identity==frame && document==doc && frame!=null && !frame.retired
65:                 && com.hozonauto.netahome.dockcard.media.sources.SelectionGuard.accepts(frame.selection);
66:         boolean layoutChanged=large!=big || geometryChanged;
67:         boolean changed=!statusText.isEmpty() || !same || generation!=epoch || row!=index
68:                 || resting!=rest || !line.equals(currentText);
69:         long effectiveElapsed = elapsedMs + (playing ? Math.max(0, now - anchorMs) : 0);
70:         boolean corrected = Math.abs(effectiveElapsed - elapsed) > 250;
71:         boolean animate=changed && same && active && playing && frame.continuous && doc.timed()
72:                 && !layoutChanged && generation==epoch && row==index+1 && doc.timeAt(row)>doc.timeAt(index);
73:         if(animate) {
74:             float fraction=transition?Math.min(1f,Math.max(0,now-transitionAt)/180f):1f;
75:             boolean carryNormal=transition && fraction<1f && normalTransition;
76:             for(int i=0;i<count;i++) {
77:                 int before=find(oldRows,oldCount,rows[i]);
78:                 float from=before>=0?oldPositions[before]:positions[i]+1;
79:                 mergedPositions[i]=transition?from+(positions[i]-from)*fraction:positions[i];
80:             }
81:             oldCount=count;
82:             System.arraycopy(rows,0,oldRows,0,count);System.arraycopy(mergedPositions,0,oldPositions,0,count);
83:             transition=true;transitionAt=now;normalTransition=carryNormal || rest || resting;
84:         } else if(changed || layoutChanged || !active || frame==null || !frame.continuous) cancelTransition();
85:         if(!active) removeCallbacks(this);
86:         boolean revision=changed || active!=playing || layoutChanged;
87:         if(revision) healthRevision=nextRevision();
88:         if (changed || corrected || active != playing) {
89:             elapsedMs = Math.max(0, elapsed); anchorMs = now;
90:         }
91:         boolean redraw = revision || corrected
92:                 || duration != durationMs;
93:         document=doc;identity=frame;diagnosticIdentity=frame;
94:         index=row;epoch=generation;big=large;rest=resting;geometryChanged=false;
95:         durationMs = Math.max(2500L, Math.min(30000L, duration)); playing = active;
96:         currentText = line; statusText = ""; statusPreview = "";statusIdentity=null;
97:         if(changed || layoutChanged || visibleHalf!=half()) buildWindow();
98:         if(revision && frame!=null) frame.event(LyricFrame.SUBMIT,LyricFrame.SUBMITTED,
99:                 rest?LyricFrame.REST:LyricFrame.LYRIC,healthRevision,index,transition);
100:         if (redraw) invalidate();
242:     // OverlayViewGroup has no normal parent chain, so isShown() is false here.
243:     // LyricHost checks the real host and its bounds before supplying a frame;
244:     // Android dispatches overlay drawing with that host. Keep local/window gates.
245:     private boolean drawableNow() {
246:         return isAttachedToWindow() && getVisibility() == VISIBLE
247:                 && getWindowVisibility() == VISIBLE;
248:     }
249: 
250:     // Use the same resolved theme/state colors as the visible OEM metadata.
251:     void setTextColors(int currentColor, int normalColor) {
252:         if (current.getColor() == currentColor && normal.getColor() == normalColor) return;
253:         current.setColor(currentColor);
254:         normal.setColor(normalColor);
255:         invalidate();
256:     }
257:     @Override protected void onAttachedToWindow() { super.onAttachedToWindow(); invalidate(); }
258:     @Override protected void onDetachedFromWindow() {
259:         clear(LyricFrame.DETACHED);super.onDetachedFromWindow();
260:     }
261:     @Override protected void onWindowVisibilityChanged(int visibility) {
262:         super.onWindowVisibilityChanged(visibility);
263:         try { LyricHost owner=healthOwner==null?null:healthOwner.get();
264:             if(owner!=null) owner.health.window(owner,visibility);
265:         } catch(Throwable ignored) { }
266:         if(visibility!=VISIBLE) clear(LyricFrame.WINDOW);else invalidate();
267:     }
268:     @Override protected void onSizeChanged(int w,int h,int oldw,int oldh) {
269:         super.onSizeChanged(w,h,oldw,oldh);
270:         if(w<=0 || h<=0) clear(LyricFrame.GEOMETRY);else { cancelMotion();buildWindow(); }
271:     }
272:     @Override public void run() { if(drawableNow()) invalidate();else clear(LyricFrame.HIDDEN); }
```

## Paired root layout

`target/decoded/res/layout/dock_card_item_media.xml`

```text
1: <?xml version="1.0" encoding="utf-8"?>
2: <com.hozonauto.commonbase.widget.HzConstraintLayout android:background="@drawable/neutral_color_background_system_secondary" android:paddingTop="@dimen/px_8" android:layout_width="fill_parent" android:layout_height="fill_parent" android:paddingHorizontal="@dimen/px_8"
3:   xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
4:     <include android:id="@id/dock_card_media_empty" android:visibility="gone" layout="@layout/dock_card_media_empty" />
5:     <include android:id="@id/dock_card_cl_type_expand" layout="@layout/dock_card_media_type_expand" />
6:     <com.hozonauto.commonbase.widget.HzButton android:id="@id/dock_card_btn_lyric" android:background="@drawable/dock_card_button_lyric_ep32" android:visibility="gone" android:layout_width="@dimen/px_14" android:layout_height="@dimen/px_14" android:layout_marginTop="@dimen/px_1" app:layout_constraintRight_toRightOf="parent" app:layout_constraintTop_toTopOf="parent" />
7:     <include android:id="@id/dock_card_media_cover" android:visibility="gone" android:layout_width="fill_parent" android:layout_height="@dimen/px_77" android:layout_marginBottom="@dimen/px_107" android:contentDescription="@string/ignore_change" app:layout_constraintBottom_toBottomOf="parent" layout="@layout/dock_card_media_cover_or_lyric" />
8:     <RelativeLayout android:id="@id/rl_small_content" android:visibility="gone" android:layout_width="0dp" android:layout_height="@dimen/px_16" android:layout_marginLeft="166px" app:layout_constraintLeft_toLeftOf="parent" app:layout_constraintRight_toRightOf="parent" app:layout_constraintTop_toTopOf="parent">
9:         <LinearLayout android:gravity="end|center_vertical" android:orientation="horizontal" android:layout_width="match_parent" android:layout_height="match_parent">
10:             <LinearLayout android:orientation="vertical" android:layout_width="0dp" android:layout_height="match_parent" android:layout_weight="1.0">
11:                 <com.hozonauto.commonbase.widget.HzTextView android:textSize="20px" android:textColor="@color/neutral_color_icon_primary" android:ellipsize="marquee" android:gravity="end|center_vertical" android:id="@id/tv_music_title" android:layout_width="match_parent" android:layout_height="@dimen/px_8" android:text="@string/text_unknown_song" android:singleLine="true" style="@style/HozonTheme.TextAppearance.Body.Large.Heavy">
12:                 </com.hozonauto.commonbase.widget.HzTextView>
13:                 <com.hozonauto.commonbase.widget.HzTextView android:textSize="16px" android:textColor="@color/neutral_color_text_secondary" android:ellipsize="end" android:gravity="end|center_vertical" android:id="@id/tv_music_subtitle" android:layout_width="match_parent" android:layout_height="@dimen/px_8" android:text="@string/text_unknown_singer" android:singleLine="true" style="@style/HozonTheme.TextAppearance.Body.Small.Regular">
14:                 </com.hozonauto.commonbase.widget.HzTextView>
15:             </LinearLayout>
16:             <com.hozonauto.commonbase.widget.HzCircleImageView android:id="@id/iv_small_cover" android:layout_width="@dimen/px_16" android:layout_height="@dimen/px_16" android:layout_marginStart="10px" app:corner_radius="@dimen/px_2">
17:             </com.hozonauto.commonbase.widget.HzCircleImageView>
18:         </LinearLayout>
19:     </RelativeLayout>
20:     <RelativeLayout android:id="@id/rl_music_progress" android:visibility="gone" android:layout_width="fill_parent" android:layout_height="@dimen/px_22" android:layout_marginBottom="@dimen/px_6" android:contentDescription="@string/ignore_change" app:layout_constraintBottom_toTopOf="@id/dock_card_cl_play_panel" app:layout_constraintLeft_toLeftOf="parent">
21:         <com.hozonauto.commonbase.widget.HzTextView android:textColor="@color/neutral_color_text_caption" android:gravity="center_vertical" android:id="@id/tv_progress" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_above="@id/seek_bar" android:contentDescription="@string/ignore_change" style="@style/HozonTheme.TextAppearance.Body.Small.Regular" />
22:         <com.hozonauto.commonbase.widget.HzTextView android:textColor="@color/neutral_color_text_caption" android:gravity="center_vertical" android:id="@id/tv_duration" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_above="@id/seek_bar" android:contentDescription="@string/ignore_change" android:layout_alignParentEnd="true" style="@style/HozonTheme.TextAppearance.Body.Small.Regular" />
23:         <com.hozonauto.commonbase.widget.HzSeekBar android:id="@id/seek_bar" android:background="@null" android:layout_width="fill_parent" android:layout_height="@dimen/px_9" android:max="100" android:progress="0" android:progressDrawable="@drawable/dock_card_media_progress_drawable_ep32" android:thumb="@null" android:thumbOffset="0.0dip" android:layout_alignParentBottom="true" android:contentDescription="@string/ignore_change" android:paddingStart="0.0dip" android:paddingEnd="0.0dip" android:splitTrack="false" android:paddingVertical="@dimen/px_4" />
24:     </RelativeLayout>
25:     <androidx.constraintlayout.widget.Guideline android:orientation="horizontal" android:id="@id/guide_line_small_content" android:layout_width="wrap_content" android:layout_height="wrap_content" app:layout_constraintGuide_end="@dimen/px_42" />
26:     <include android:id="@id/dock_card_cl_play_panel" android:visibility="gone" android:layout_width="fill_parent" android:layout_height="@dimen/px_20" android:layout_marginBottom="10px" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintLeft_toLeftOf="parent" layout="@layout/dock_card_media_play_panel" />
27: </com.hozonauto.commonbase.widget.HzConstraintLayout>
```

## Paired cover layout

`target/decoded/res/layout/dock_card_media_cover_or_lyric.xml`

```text
1: <?xml version="1.0" encoding="utf-8"?>
2: <androidx.constraintlayout.widget.ConstraintLayout android:id="@id/dock_card_media_cover" android:layout_width="@dimen/px_178" android:layout_height="@dimen/px_77" android:contentDescription="@string/ignore_change"
3:   xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
4:     <com.hozonauto.netahome.dockcard.view.MediaCoverView android:id="@id/media_cover_view" android:layout_width="@dimen/px_71" android:layout_height="@dimen/px_63" android:layout_marginTop="@dimen/px_8" android:contentDescription="@string/ignore_change" android:translationY="-20px" android:layout_marginStart="@dimen/px_49" app:layout_constraintLeft_toLeftOf="parent" app:layout_constraintTop_toTopOf="parent" />
5:     <com.hozonauto.commonbase.widget.HzProgressBar android:id="@id/lyric_progress_bar" android:visibility="gone" android:layout_width="@dimen/px_32" android:layout_height="@dimen/px_32" android:indeterminate="true" android:indeterminateDrawable="@drawable/ic_loading" android:indeterminateBehavior="repeat" app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintLeft_toLeftOf="parent" app:layout_constraintRight_toRightOf="parent" app:layout_constraintTop_toTopOf="parent" style="?android:progressBarStyleLarge" />
6:     <com.hozonauto.netahome.dockcard.view.LyricView android:id="@id/lyric_view" android:visibility="gone" android:layout_width="fill_parent" android:layout_height="fill_parent" android:layout_marginTop="@dimen/px_3" android:contentDescription="@string/ignore_change" />
7: </androidx.constraintlayout.widget.ConstraintLayout>
```
