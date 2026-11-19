# Fixed source excerpts

File numbers below are physical file lines, not smali .line debug numbers. SHA256 pins are in INPUTS.json.

## Original manager restore

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/MediaManager.smali`

```text
42: .method private constructor <init>()V
43:     .registers 2
44: 
45:     .line 44
46:     invoke-direct {p0}, Ljava/lang/Object;-><init>()V
47: 
48:     const/4 v0, 0x5
49: 
50:     .line 28
51:     invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
52: 
53:     move-result-object v0
54: 
55:     iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
56: 
57:     .line 33
58:     new-instance v0, Ljava/util/ArrayList;
59: 
60:     invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
61: 
62:     iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCardList:Ljava/util/ArrayList;
63: 
64:     .line 38
65:     new-instance v0, Ljava/util/HashMap;
66: 
67:     invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
68: 
69:     iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;
70: 
71:     .line 45
72:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->initCardList()V
73: 
74:     .line 46
75:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->loadLastMode()V
76: 
77:     return-void
78: .end method
```

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/MediaManager.smali`

```text
150: .method private loadLastMode()V
151:     .registers 4
152: 
153:     const-string v0, "media_sp"
154: 
155:     .line 54
156:     invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;
157: 
158:     move-result-object v0
159: 
160:     iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
161: 
162:     invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I
163: 
164:     move-result v1
165: 
166:     const-string v2, "last_media_mode"
167: 
168:     invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInt(Ljava/lang/String;I)I
169: 
170:     move-result v0
171: 
172:     invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
173: 
174:     move-result-object v0
175: 
176:     iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
177: 
178:     .line 55
179:     new-instance v0, Ljava/lang/StringBuilder;
180: 
```

## Original manager commit and same-source pause/play

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/MediaManager.smali`

```text
585: .method public pauseAndPlaySource(II)V
586:     .registers 4
587: 
588:     if-ne p1, p2, :cond_3
589: 
590:     return-void
591: 
592:     .line 190
```

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/MediaManager.smali`

```text
669: .method public setCurrentMode(I)V
670:     .registers 6
671: 
672:     .line 161
673:     iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
674: 
675:     monitor-enter v0
676: 
677:     :try_start_3
678:     const-string v1, "MediaManager"
679: 
680:     .line 162
681:     new-instance v2, Ljava/lang/StringBuilder;
682: 
683:     invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
684: 
685:     const-string v3, "setCurrentMode mCurrentMode="
686: 
687:     invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
688: 
689:     iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
690: 
691:     invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
692: 
693:     const-string v3, ", currentMode="
694: 
695:     invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
696: 
697:     invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
698: 
699:     invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
700: 
701:     move-result-object v2
702: 
703:     invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
704: 
705:     .line 163
706:     iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
707: 
708:     invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I
709: 
710:     move-result v1
711: 
712:     if-ne v1, p1, :cond_2d
713: 
714:     .line 164
715:     monitor-exit v0
716: 
717:     return-void
718: 
719:     .line 166
720:     :cond_2d
721:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
722: 
723:     move-result-object v1
724: 
725:     invoke-virtual {v1, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->updateCurCard(I)V
726: 
727:     .line 167
728:     invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
729: 
730:     move-result-object v1
731: 
732:     iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
733: 
734:     const/4 v1, 0x4
735: 
736:     if-eq p1, v1, :cond_68
737: 
738:     const/4 v1, 0x7
739: 
740:     if-eq p1, v1, :cond_68
741: 
742:     const/16 v1, 0x9
743: 
744:     if-ne p1, v1, :cond_45
745: 
746:     goto :goto_68
747: 
748:     :cond_45
749:     const-string v1, "MediaManager"
750: 
751:     .line 171
752:     new-instance v2, Ljava/lang/StringBuilder;
753: 
754:     invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
755: 
756:     const-string v3, "saveCurrentMode mCurrentMode="
757: 
758:     invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
759: 
760:     invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
761: 
762:     invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
763: 
764:     move-result-object v2
765: 
766:     invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
767: 
768:     const-string v1, "media_sp"
769: 
770:     .line 172
771:     invoke-static {v1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;
772: 
773:     move-result-object v1
774: 
775:     const-string v2, "last_media_mode"
776: 
777:     invoke-virtual {v1, v2, p1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->putInt(Ljava/lang/String;I)V
778: 
779:     .line 173
780:     monitor-exit v0
```

## Original holder construction

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original-extra/classes3.dex/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali`

```text
120:     move-result-object p1
121: 
122:     iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
123: 
124:     .line 91
125:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initMusicCardSize()V
126: 
127:     .line 92
128:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initNetEaseSource()V
129: 
130:     .line 95
131:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
132: 
133:     move-result-object p1
134: 
135:     invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;
136: 
137:     move-result-object v0
138: 
139:     invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->bindAndRegister(Landroid/content/Context;)V
140: 
141:     .line 97
142:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
143: 
144:     move-result-object p1
145: 
146:     sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;
147: 
148:     iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
149: 
150:     invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->init(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;)V
151: 
152:     .line 99
153:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
154: 
155:     move-result-object p1
156: 
157:     new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$xrqjMjY3aiYuAedhv-f8MD_qyuA;
158: 
159:     invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$xrqjMjY3aiYuAedhv-f8MD_qyuA;-><init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V
160: 
161:     invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->setOnAudioSourceSelect(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
162: 
163:     .line 117
164:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
165: 
166:     move-result-object p1
167: 
168:     invoke-virtual {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setMediaHolder(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V
169: 
170:     .line 119
171:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initListener()V
172: 
173:     .line 121
```

## Original helper initial selection

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali`

```text
1042:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconPics()V
1043: 
1044:     .line 172
1045:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconRecyclerView()V
1046: 
1047:     .line 173
1048:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
1049: 
1050:     move-result-object v0
1051: 
1052:     invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getCurrentMode()I
1053: 
1054:     move-result v0
1055: 
1056:     invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showCurIcon(I)V
1057: 
1058:     return-void
1059: .end method
1060: 
1061: .method public synthetic lambda$setOnAudioSourceSelect$0$SoundIconViewHelper(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
1062:     .registers 4
1063: 
1064:     .line 139
1065:     invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I
1066: 
1067:     move-result v0
1068: 
1069:     invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I
1070: 
1071:     move-result v1
1072: 
1073:     invoke-interface {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;->onPageSelect(II)V
1074: 
1075:     return-void
1076: .end method
1077: 
1078: .method public onDestroy()V
1079:     .registers 1
1080: 
1081:     return-void
1082: .end method
```

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali`

```text
1324: .method public setOnAudioSourceSelect(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
1325:     .registers 3
1326: 
1327:     .line 136
1328:     iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mOnAudioSourceSelect:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;
1329: 
1330:     .line 138
1331:     new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewHelper$-PxrjilJysBbj5RnjTN8l_X0Cmw;
1332: 
1333:     invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewHelper$-PxrjilJysBbj5RnjTN8l_X0Cmw;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
1334: 
1335:     invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V
1336: 
1337:     return-void
1338: .end method
```

## Original initial holder callback

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original-extra/classes3.dex/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali`

```text
2358: 
2359:     invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V
2360: 
2361:     .line 102
2362:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
2363: 
2364:     move-result-object v0
2365: 
2366:     invoke-virtual {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setCurrentMode(I)V
2367: 
2368:     .line 105
2369:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
2370: 
2371:     move-result-object v0
2372: 
2373:     invoke-virtual {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->pauseAndPlaySource(II)V
2374: 
2375:     .line 108
2376:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
2377: 
2378:     move-result-object p1
2379: 
2380:     invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
2381: 
2382:     move-result-object p1
2383: 
2384:     if-nez p1, :cond_42
2385: 
2386:     .line 110
2387:     new-instance p1, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
2388: 
2389:     invoke-direct {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;-><init>(I)V
2390: 
2391:     .line 111
2392:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
2393: 
2394:     move-result-object v0
2395: 
2396:     invoke-virtual {v0, p2, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->addMediaInfo(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
2397: 
2398:     .line 113
2399:     :cond_42
2400:     iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
2401: 
2402:     iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;
2403: 
2404:     invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->resetCoverAnim()V
2405: 
2406:     .line 114
2407:     invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
2408: 
2409:     return-void
2410: .end method
```

## Original audio registration

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/MediaStatusManager$2.smali`

```text
38: .method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
39:     .registers 4
40: 
41:     .line 330
42:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
43: 
44:     const/4 v0, 0x1
45: 
46:     invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$502(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z
47: 
48:     const-string p1, "MediaStatusManager"
49: 
50:     const-string v0, "mAudioServiceConnection onServiceConnected"
51: 
52:     .line 331
53:     invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
54: 
55:     .line 333
56:     :try_start_d
57:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
58: 
59:     invoke-static {p2}, Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/IAudioSourceInfoInterface;
60: 
61:     move-result-object v0
62: 
63:     invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1402(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/IAudioSourceInfoInterface;)Lof/mediaserver/hz/IAudioSourceInfoInterface;
64: 
65:     .line 334
66:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
67: 
68:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/IAudioSourceInfoInterface;
69: 
70:     move-result-object p1
71: 
72:     iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
73: 
74:     invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1500(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;
75: 
76:     move-result-object v0
77: 
78:     invoke-interface {p1, v0}, Lof/mediaserver/hz/IAudioSourceInfoInterface;->of_registerAudioSourceCCIIListener(Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;)V
79: 
80:     .line 335
81:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
82: 
83:     invoke-static {p2}, Lof/mediaserver/hz/MediaServicelInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/MediaServicelInterface;
84: 
85:     move-result-object p2
86: 
87:     invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1602(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/MediaServicelInterface;)Lof/mediaserver/hz/MediaServicelInterface;
88:     :try_end_2e
89:     .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_2e} :catch_2f
90: 
91:     goto :goto_33
92: 
93:     :catch_2f
94:     move-exception p1
95: 
96:     .line 337
97:     invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V
98: 
99:     :goto_33
100:     return-void
```

## Original commonControl registration and snapshot trigger

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/MediaStatusManager$3.smali`

```text
38: .method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
39:     .registers 4
40: 
41:     .line 353
42:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
43: 
44:     const/4 v0, 0x1
45: 
46:     invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$902(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z
47: 
48:     const-string p1, "MediaStatusManager"
49: 
50:     const-string v0, "mMediaServerConnection onServiceConnected"
51: 
52:     .line 354
53:     invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V
54: 
55:     .line 356
56:     :try_start_d
57:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
58: 
59:     invoke-static {p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
60: 
61:     move-result-object p2
62: 
63:     invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1702(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
64: 
65:     .line 357
66:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
67: 
68:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1700(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
69: 
70:     move-result-object p1
71: 
72:     iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
73: 
74:     invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1800(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;
75: 
76:     move-result-object p2
77: 
78:     invoke-interface {p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->registerMediaSourceCommonCMDListener(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;)V
79: 
80:     .line 358
81:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
82: 
83:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1700(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
84: 
85:     move-result-object p1
86: 
87:     invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;
88: 
89:     move-result-object p1
90: 
91:     iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
92: 
93:     invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1900(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Landroid/os/IBinder$DeathRecipient;
94: 
95:     move-result-object p2
96: 
97:     const/4 v0, 0x0
98: 
99:     invoke-interface {p1, p2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
100: 
101:     .line 360
102:     iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
103: 
104:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2000(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
105:     :try_end_3e
106:     .catch Ljava/lang/Exception; {:try_start_d .. :try_end_3e} :catch_3f
107: 
108:     goto :goto_43
109: 
110:     :catch_3f
111:     move-exception p1
112: 
113:     .line 362
114:     invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
115: 
116:     :goto_43
117:     return-void
118: .end method
```

## Original reconnect select

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali`

```text
2022: .method public synthetic lambda$onMediaServiceConnected$2$MediaStatusManager()V
2023:     .registers 7
2024: 
2025:     const-string v0, "MediaStatusManager"
2026: 
2027:     .line 394
2028:     :try_start_2
2029:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
2030: 
2031:     move-result-object v1
2032: 
2033:     invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getCurrentMode()I
2034: 
2035:     move-result v1
2036: 
2037:     iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
2038: 
2039:     .line 395
2040:     new-instance v1, Ljava/lang/StringBuilder;
2041: 
2042:     invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
2043: 
2044:     const-string v2, "onMediaServiceConnected mCurrentPlaySource="
2045: 
2046:     invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
2047: 
2048:     iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
2049: 
2050:     invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
2051: 
2052:     invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
2053: 
2054:     move-result-object v1
2055: 
2056:     invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
2057: 
2058:     .line 396
2059:     iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
2060: 
2061:     iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
2062: 
2063:     invoke-interface {v1, v2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V
2064: 
2065:     const/4 v1, 0x0
2066: 
2067:     .line 398
2068:     iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I
2069: 
2070:     .line 399
```

## Original reconnect snapshot

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali`

```text
2142:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncUsbRepeatMode()V
2143: 
2144:     .line 416
2145:     :cond_72
2146:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncQQRepeatMode()V
2147: 
2148:     .line 417
2149:     invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncNetEaseRepeatMode()V
2150: 
2151:     .line 419
2152:     iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
2153: 
2154:     iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
2155: 
2156:     invoke-interface {v2, v1, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;
2157: 
2158:     move-result-object v1
2159: 
2160:     .line 420
2161:     iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;
2162: 
2163:     invoke-interface {v2, v1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V
2164:     :try_end_85
2165:     .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_85} :catch_86
2166: 
2167:     goto :goto_9b
```

## Original empty state callback

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original/classes3.dex/com/hozonauto/netahome/dockcard/media/MediaStatusManager$5.smali`

```text
747: .method public onMediaSourceChanged(I)V
748:     .registers 3
749:     .annotation system Ldalvik/annotation/Throws;
750:         value = {
751:             Landroid/os/RemoteException;
752:         }
753:     .end annotation
754: 
755:     .line 665
756:     new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;
757: 
758:     invoke-direct {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;-><init>(I)V
759: 
760:     invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V
761: 
762:     return-void
763: .end method
764: 
765: .method public onPlayStateChanged(IZ)V
766:     .registers 3
767:     .annotation system Ldalvik/annotation/Throws;
768:         value = {
769:             Landroid/os/RemoteException;
770:         }
771:     .end annotation
772: 
773:     return-void
774: .end method
```

## Original metadata display follow

`E:/muwindown/HozonMultiWindow-app-enhance/patches/car1-neta-update-coldstart-followup-20261112/bytecode/original-extra/classes3.dex/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali`

```text
2792: .method public updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
2793:     .registers 12
2794:     .param p1    # Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
2795:         .annotation build Landroidx/annotation/NonNull;
2796:         .end annotation
2797:     .end param
2798: 
2799:     .line 407
2800:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
2801: 
2802:     move-result-object v0
2803: 
2804:     invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I
2805: 
2806:     move-result v0
2807: 
2808:     .line 408
2809:     new-instance v1, Ljava/lang/StringBuilder;
2810: 
2811:     invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
2812: 
2813:     const-string v2, "updateMediaView currentAudioSource="
2814: 
2815:     invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
2816: 
2817:     invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
2818: 
2819:     const-string v2, ", "
2820: 
2821:     invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
2822: 
2823:     invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
2824: 
2825:     invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
2826: 
2827:     move-result-object v1
2828: 
2829:     const-string v2, "DockCardMediaHolder"
2830: 
2831:     invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
2832: 
2833:     .line 409
2834:     invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I
2835: 
2836:     move-result v1
2837: 
2838:     if-eq v0, v1, :cond_45
2839: 
2840:     .line 410
2841:     invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z
2842: 
2843:     move-result v0
2844: 
2845:     if-nez v0, :cond_33
2846: 
2847:     return-void
2848: 
2849:     .line 415
2850:     :cond_33
2851:     invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I
2852: 
2853:     move-result v0
2854: 
2855:     .line 416
2856:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
2857: 
2858:     move-result-object v1
2859: 
2860:     invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showCurIcon(I)V
2861: 
2862:     .line 418
2863:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
2864: 
2865:     move-result-object v1
2866: 
2867:     invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setCurrentMode(I)V
2868: 
2869:     .line 421
2870:     :cond_45
2871:     invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;
2872: 
2873:     move-result-object v1
2874: 
2875:     invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
2876: 
2877:     move-result v1
2878: 
2879:     if-eqz v1, :cond_53
2880: 
2881:     .line 422
2882:     invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateEmptyView(I)V
2883: 
2884:     return-void
2885: 
2886:     :cond_53
```

## Original resume

`E:/muwindown/HozonMultiWindow-app-enhance/patches/oem-coldstart-audit-20261119/bytecode/original-activity/classes2.dex/com/hozonauto/multiwindow/MainActivity.smali`

```text
3734: .method protected onResume()V
3735:     .registers 3
3736: 
3737:     .line 1137
3738:     invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V
3739: 
3740:     .line 1138
3741:     new-instance v0, Ljava/lang/StringBuilder;
3742: 
3743:     invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
3744: 
3745:     const-string v1, "onResume:act:"
3746: 
3747:     invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
3748: 
3749:     invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I
3750: 
3751:     move-result v1
3752: 
3753:     invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
3754: 
3755:     invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
3756: 
3757:     move-result-object v0
3758: 
3759:     const-string v1, "MultiMainActivity"
3760: 
3761:     invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V
3762: 
3763:     .line 1139
3764:     invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;
3765: 
3766:     move-result-object v0
3767: 
3768:     const/4 v1, 0x0
3769: 
3770:     invoke-virtual {v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setUnityPaused(Z)V
3771: 
3772:     .line 1140
3773:     invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;
3774: 
3775:     move-result-object v0
3776: 
3777:     invoke-virtual {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->onResume()V
3778: 
3779:     return-void
3780: .end method
```

## Original destroy media helper

`E:/muwindown/HozonMultiWindow-app-enhance/patches/oem-coldstart-audit-20261119/bytecode/original-activity/classes2.dex/com/hozonauto/multiwindow/MainActivity.smali`

```text
3511: 
3512:     .line 1245
3513:     invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;
3514: 
3515:     move-result-object v1
3516: 
3517:     invoke-virtual {v1}, Lcom/hozonauto/sr/view/UnityViewHelper;->onDestroy()V
3518: 
3519:     .line 1246
3520:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
3521: 
3522:     move-result-object v1
3523: 
3524:     invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->onDestroy()V
3525: 
3526:     .line 1247
3527:     invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;
3528: 
3529:     move-result-object v1
3530: 
3531:     invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->onDestroy()V
3532: 
```

## Current helper restoredId and passive initial callback

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali`

```text
847:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
848: 
849:     move-result-object v0
850: 
851:     invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getCurrentMode()I
852: 
853:     move-result v0
854: 
855:     invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->restoredId(Ljava/lang/Object;I)I
856:     move-result v0
857:     invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreSelection(I)V
858:     invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showCurIcon(I)V
859: 
860:     return-void
861: .end method
862: 
863: .method public synthetic lambda$setOnAudioSourceSelect$0$SoundIconViewHelper(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
864:     .locals 1
865:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->listenerCurrent(Ljava/lang/Object;)Z
866:     move-result v0
867:     if-nez v0, :selected_initial_listener_current
868:     return-void
869:     :selected_initial_listener_current
870:     invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;
871:     move-result-object v0
872:     invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreCardSelection(Ljava/lang/Object;Ljava/lang/Object;)V
873:     return-void
874: .end method
875: 
876: .method public onDestroy()V
877:     .locals 0
878: 
879:     return-void
```

## Current manager mode getter

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaManager.smali`

```text
221: .method public getCurrentMode()I
222:     .locals 2
223: 
224:     .line 155
225:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedExternalId()I
226:     move-result v0
227:     if-eqz v0, :sources_oem_mode
228:     return v0
229:     :sources_oem_mode
230:     iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
231: 
232:     monitor-enter v0
233: 
234:     .line 156
235:     :try_start_0
236:     iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
237: 
238:     invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I
239: 
240:     move-result v1
241: 
242:     monitor-exit v0
243: 
244:     return v1
245: 
246:     :catchall_0
247:     move-exception v1
248: 
249:     .line 157
250:     monitor-exit v0
251:     :try_end_0
252:     .catchall {:try_start_0 .. :try_end_0} :catchall_0
253: 
254:     throw v1
255: .end method
```

## Current manager setter side effect

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaManager.smali`

```text
733:     .line 163
734:     iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
735: 
736:     invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I
737: 
738:     move-result v1
739: 
740:     if-ne v1, p1, :cond_0
741: 
742:     .line 164
743:     monitor-exit v0
744: 
745:     return-void
746: 
747:     .line 166
748:     :cond_0
749:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
750: 
751:     move-result-object v1
752: 
753:     invoke-virtual {v1, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->updateCurCard(I)V
754: 
755:     .line 167
756:     invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
757: 
758:     move-result-object v1
759: 
760:     iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;
```

## Current old preference write

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaManager.smali`

```text
796:     const-string v1, "media_sp"
797: 
798:     .line 172
799:     invoke-static {v1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;
800: 
801:     move-result-object v1
802: 
803:     const-string v2, "last_media_mode"
804: 
805:     invoke-virtual {v1, v2, p1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->putInt(Ljava/lang/String;I)V
```

## Current connection reselect

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali`

```text
2123: .method public synthetic lambda$onMediaServiceConnected$2$MediaStatusManager()V
2124:     .locals 6
2125: 
2126:     const-string v0, "MediaStatusManager"
2127: 
2128:     .line 394
2129:     :try_start_0
2130:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;
2131: 
2132:     move-result-object v1
2133: 
2134:     invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getCurrentMode()I
2135: 
2136:     move-result v1
2137: 
2138:     iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
2139: 
2140:     .line 395
2141:     new-instance v1, Ljava/lang/StringBuilder;
2142: 
2143:     invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
2144: 
2145:     const-string v2, "onMediaServiceConnected mCurrentPlaySource="
2146: 
2147:     invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
2148: 
2149:     iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
2150: 
2151:     invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
2152: 
2153:     invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
2154: 
2155:     move-result-object v1
2156: 
2157:     invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
2158: 
2159:     .line 396
2160:     iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
2161: 
2162:     iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
2163: 
2164:     invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
2165:     move-result v4
2166:     if-eqz v4, :sources_skip_reconnect_select
2167:     invoke-interface {v1, v2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V
2168:     :sources_skip_reconnect_select
```

## Current connection snapshot

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali`

```text
2256:     .line 419
2257:     iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
2258: 
2259:     iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I
2260: 
2261:     invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
2262:     move-result v4
2263:     if-eqz v4, :sources_skip_reconnect_info
2264:     invoke-interface {v2, v1, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;
2265: 
2266:     move-result-object v1
2267: 
2268:     .line 420
2269:     iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;
2270: 
2271:     invoke-interface {v2, v1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V
2272:     :sources_skip_reconnect_info
2273:     :try_end_0
2274:     .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
```

## Current updateCurCard setter

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali`

```text
2338: .method public synthetic lambda$updateCurCard$8$MediaStatusManager(I)V
2339:     .locals 1
2340: 
2341:     .line 718
2342:     invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
2343:     move-result v0
2344:     if-nez v0, :sources_oem_only
2345:     return-void
2346:     :sources_oem_only
2347:     :try_start_0
2348:     iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaConnected:Z
2349: 
2350:     if-eqz v0, :cond_0
2351: 
2352:     .line 719
2353:     iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
2354: 
2355:     invoke-interface {v0, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V
2356:     :try_end_0
2357:     .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
2358: 
2359:     goto :goto_0
2360: 
2361:     :catch_0
2362:     move-exception p1
2363: 
2364:     .line 722
2365:     invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V
2366: 
```

## Current OEM ingress gate

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager$5.smali`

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
```

## Current new preference commit and restore

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java`

```text
198:     /** Only an actual explicit selection or an already qualified automatic follow may replace saved intent. */
199:     static void persist(Object helper,int selectedId,int origin) {
200:         SelectionGuard.main();
201:         if(origin!=SelectedObservationOwner.EXPLICIT && origin!=SelectedObservationOwner.AUTOMATIC)
202:             throw new IllegalArgumentException("Selection persistence requires a committed origin");
203:         try {
204:             Context c=(Context)field(helper,"mContext");LinkedHashSet<String> intent=orderedIntent(c), visible=actual(helper);
205:             SourceCatalog.Entry selected=SourceCatalog.byUi(selectedId);
206:             if(selectedId!=0 && (selected==null || !visible.contains(selected.key) || !intent.contains(selected.key))
207:                     || selectedId==0 && origin!=SelectedObservationOwner.EXPLICIT) {
208:                 FollowDiagnostics.intent(3,9,selectedId,selectedId,intent.size(),visible.size(),suspended(intent,visible));return;
209:             }
210:             LinkedHashSet<String> ordered=new LinkedHashSet<String>();
211:             if(selected!=null)ordered.add(selected.key);ordered.addAll(intent);
212:             JSONArray rows=new JSONArray();for(String key:ordered)rows.put(key);
213:             JSONArray identity=new JSONArray();if(selected!=null && selected.external())identity.put(selected.key).put(selected.signerSha256);
214:             preferences(c).edit().putString(ORDER,rows.toString()).putString(SELECTED,selected==null?"":selected.key)
215:                     .putString(SELECTED_IDENTITY,identity.toString()).apply();
216:             FollowDiagnostics.intent(3,origin==SelectedObservationOwner.EXPLICIT?7:8,selectedId,selectedId,
217:                     ordered.size(),visible.size(),suspended(ordered,visible));
218:         }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
```

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java`

```text
235:     public static int restoredId(Object helper,int fallback) {
236:         try{
237:             Context c=(Context)field(helper,"mContext");SharedPreferences p=preferences(c);pinSelectionIdentity(c);
238:             String key=p.getString(SELECTED,"");
239:             if(p.contains(SELECTED)) {
240:                 if(key.isEmpty())return resolved(helper,c,key,2,0);
241:                 if(!declared(c).contains(key)) {
242:                     p.edit().putString(SELECTED,"").putString(SELECTED_IDENTITY,"[]").apply();
243:                     return resolved(helper,c,key,6,0);
244:                 }
245:                 SourceCatalog.Entry saved=SourceCatalog.byKey(key);
246:                 if(saved==null)return resolved(helper,c,key,4,0);
247:                 if(!selectionIdentity(c,saved))return resolved(helper,c,key,5,0);
248:                 if(joined(helper,saved)&&available(c,saved,netease(helper)))return resolved(helper,c,key,3,saved.uiId);
249:                 return resolved(helper,c,key,4,0);
250:             }
251:             SourceCatalog.Entry e=SourceCatalog.byUi(fallback);
252:             if(e!=null&&joined(helper,e)&&available(c,e,netease(helper)))return resolved(helper,c,"",1,fallback);
253:             List<?> beans=(List<?>)field(helper,"iconList");
254:             return resolved(helper,c,"",1,beans.isEmpty()?0:(Integer)invoke(beans.get(0),"getMediaSource",new Class<?>[0]));
255:         }catch(ReflectiveOperationException error){throw new IllegalStateException(error);}
```

## Current real automatic commit

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java`

```text
549:     private static void followSelection(SourceCatalog.Entry entry) throws ReflectiveOperationException {
550:         StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
551:         Object h = helper.get();
552:         java.util.List<Object> rows = (java.util.List<Object>) SourceDirectory.field(h, "iconList");
553:         if (rows.size() > 128) throw new IllegalStateException("Source list bound");
554:         Object selectedBean = null;
555:         for (Object bean : rows) if (bean != null && ((Integer) SourceDirectory.invoke(bean, "getMediaSource", new Class<?>[0])).intValue() == entry.uiId) { selectedBean = bean; break; }
556:         if (selectedBean == null) throw new IllegalStateException("Source no longer joined");
557:         SourceCatalog.Entry previous = SourceCatalog.byUi(SelectionGuard.current().uiId);
558:         com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
559:         closeBrowser(); cancelSeek(); followedToken = null; oemAwaitingInfo = null; OemMetadataSnapshot.cancel();
560:         explicitRecoverySelection = -1L;
561:         explicitRecoveryUid = -1; explicitRecoveryUpdated = -1L;
562:         SelectionGuard.select(entry); followedBinding = true;
563:         if(observation!=null) observation.selected(entry,SelectedObservationOwner.AUTOMATIC);
564:         com.hozonauto.netahome.dockcard.media.McLyricEngine.onNativeIngress();
565:         invalidateLyrics(previous, entry);
566:         clear("等待新音源的实际媒体信息");
567:         // Reorder only the existing bean before saving. This also works before the adapter is ready.
568:         rows.remove(selectedBean); rows.add(0, selectedBean);
569:         SourceDirectory.persist(h, entry.uiId, SelectedObservationOwner.AUTOMATIC); SourceDirectory.refreshView(h);
570:         if (!entry.external()) {
571:             Object manager = manager();
572:             SourceDirectory.set(manager, "mCurrentMode", Integer.valueOf(entry.uiId));
573:             SourceDirectory.invoke(manager, "removeMediaInfo", new Class<?>[]{int.class}, entry.uiId);
574:             card.prepareOem();
575:             // Real host empty UI is a display fallback, not a synthetic media snapshot or playback request.
576:             Object owner = holder.get();
577:             Method empty = owner.getClass().getDeclaredMethod("updateEmptyView", int.class);
578:             empty.setAccessible(true); empty.invoke(owner, entry.uiId);
579:             oemWaitAt = android.os.SystemClock.elapsedRealtime(); oemAwaitingInfo = SelectionGuard.current();
580:             FollowDiagnostics.record(FollowDiagnostics.OEM_INFO_WAIT, entry.uiId, 0, 0, 0);
```

## Current passive restore

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java`

```text
629:     /** Passive selection commit. Rebinding the same key keeps origin and immutable identity anchors. */
630:     public static void restoreSelection(int nextId) {
631:         SelectionGuard.main(); if(!helperLeaseCurrent(cardLease)) {FollowDiagnostics.intent(4,12,nextId,nextId,0,0,0);return;}
632:         SourceCatalog.Entry entry=SourceCatalog.byUi(nextId);
633:         if(entry==null && nextId!=0) return;
634:         SourceCatalog.Entry previous=SourceCatalog.byUi(SelectionGuard.current().uiId);
635:         if(SelectionGuard.current().uiId==nextId) {
636:             if(observation!=null) observation.selected(entry,SelectedObservationOwner.RESTORED);
637:             FollowDiagnostics.intent(4,10,nextId,nextId,0,0,0);return;
638:         }
639:         closeBrowser(); cancelSeek(); followedBinding=false; followedToken=null;
640:         explicitRecoverySelection=-1; explicitRecoveryUid=-1; explicitRecoveryUpdated=-1;
641:         SelectionGuard.select(entry);
642:         if(observation!=null) observation.selected(entry,SelectedObservationOwner.RESTORED);
643:         invalidateLyrics(previous,entry); clear(entry==null?"请选择音源":"等待选中应用的媒体会话");
644:         // A passive bind changes only the live projection; durable intent belongs to real selection commits.
645:         FollowDiagnostics.intent(4,11,nextId,nextId,0,0,0);
646:         if(entry!=null && !entry.external() && card!=null) card.prepareOem();
647:     }
```

## Current initial card restore

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java`

```text
356:     static void directoryChanged(Object directory,Object captured,SourceCatalog.Entry fallback,Set<String> keys) {
357:         SelectionGuard.main();
358:         if(!directoryCurrent(directory,captured)) return;
359:         if(observation!=null) observation.membership(keys);
360:         SourceCatalog.Entry current=SourceCatalog.byUi(SelectionGuard.current().uiId);
361:         int fallbackId=current!=null && keys.contains(current.key)?current.uiId:fallback==null?0:fallback.uiId;
362:         int nextId=SourceDirectory.restoredId(directory,fallbackId);
363:         restoreSelection(nextId);
364:     }
365:     /** Exact initialization callback seam, captured before any queued runnable. Never invokes user selection. */
366:     public static void restoreCardSelection(Object directory,Object captured) {
367:         SelectionGuard.main();
368:         if(!directoryCurrent(directory,captured)) return;
369:         if(card==null || cardLease.constructing || !cardLease.root.get().isAttachedToWindow()) {
370:             pendingInitialization=new WeakReference<Object>(captured); return;
371:         }
372:         if(observation!=null) observation.cardWaiting(); render();
373:     }
```

## Current render

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java`

```text
848:     private static void render() {
849:         SourceCatalog.Entry entry = SourceCatalog.byUi(SelectionGuard.current().uiId);
850:         if (card != null && SelectionGuard.emptySelected()) {
851:             com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
852:             card.clear();
853:         }
854:         if (card != null && entry != null && entry.external()) {
855:             com.hozonauto.netahome.dockcard.media.McLyricEngine.beforeHostUpdate(holder.get());
856:             card.external(entry, metadata, state, status);
857:             card.netaControls(entry, browser == null ? NetaControlState.UNKNOWN : browser.netaState());
858:             com.hozonauto.netahome.dockcard.media.McLyricEngine.refreshExternal();
859:         }
860:         SourcePicker.refreshStatus();
861:     }
```

## Current OEM metadata gate

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java`

```text
952:     /** Prevent malformed handles reaching an OEM AIDL, including stale saved third-party integers. */
953:     public static boolean oem(int id) { return SourceCatalog.isOem(id); }
954:     public static boolean allowOemMetadata(int id) {
955:         return SelectionGuard.permitsAnonymousOem() && SourceCatalog.isOem(id)
956:                 && (SelectionGuard.current().uiId == 0 || SelectionGuard.current().uiId == id);
957:     }
958:     public static boolean allowOemSource(int id) {
959:         SourceCatalog.Entry entry=SourceCatalog.byUi(id);Object live=helper.get();
960:         return SourceCatalog.isOem(id) && SelectionGuard.permitsAnonymousOem()
961:                 && (live==null || SourceDirectory.joined(live,entry));
962:     }
963:     public static boolean allowOemInfo(Object info) {
964:         if (info == null) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,1,0,-1); com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(25,11,com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.current()); return false; }
965:         if (SelectionGuard.externalSelected()) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,2,0,-1); return false; }
966:         try {
967:             int id=((Integer) SourceDirectory.invoke(info, "getSourceType", new Class<?>[0])).intValue();
968:             boolean allowed=allowOemMetadata(id);
969:             OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,allowed?0:3,id,-1);
970:             SelectionGuard.Stamp waiting = oemAwaitingInfo;
971:             if (allowed && waiting != null && waiting.uiId == id && SelectionGuard.accepts(waiting)) {
972:                 // Ingress receipt only: the original host still owns cache population and UI delivery.
973:                 oemAwaitingInfo = null;
974:                 FollowDiagnostics.record(FollowDiagnostics.OEM_INFO_ACCEPTED, id, 0, 0, 0);
975:             }
976:             com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.record(25,allowed?1:10,com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics.source(id));
977:             return allowed;
978:         }
979:         catch (ReflectiveOperationException error) { OemMetadataSnapshot.traceGate(FollowDiagnostics.ROUTE_INFO_GATE,4,0,-1); return false; }
```

## Current OEM-only UI preparation

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCard.java`

```text
51:     /** Restore neutral defaults; the following OEM render applies its source-specific policy. */
52:     void prepareOem() {
53:         enabled("dock_card_btn_play_pause", true); enabled("dock_card_btn_previous", true); enabled("dock_card_btn_next", true);
54:         for (String id : new String[]{"dock_card_btn_loop", "dock_card_btn_list"}) {
55:             View button = required(id); button.setEnabled(true); button.setAlpha(1f);
56:             button.setContentDescription(null); button.setTooltipText(null);
57:         }
58:         enabled("seek_bar", true);
59:     }
```

## Current card lifecycle

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java`

```text
320:     public static void bind(Object owner) {
321:         SelectionGuard.main();
322:         if(!holderLeaseCurrent(owner)) { continuity(45,10); return; }
323:         final CardLease lease=cardLease;
324:         if(holder.get()==owner && boundRoot.get()==lease.root.get()) { startFollower(); return; }
325:         final View root=lease.root.get();
326:         StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
327:         holder=new WeakReference<Object>(owner); boundRoot=new WeakReference<View>(root);
328:         attachListener=new View.OnAttachStateChangeListener() {
329:             @Override public void onViewAttachedToWindow(View view) {
330:                 if(!cardLeaseCurrent(lease,true) || lease.root.get()!=view) return;
331:                 attachCard(lease);
332:             }
333:             @Override public void onViewDetachedFromWindow(View view) {
334:                 if(!cardLeaseCurrent(lease,false) || lease.root.get()!=view) return;
335:                 StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
336:                 SelectedObservationOwner.Seed seed=browser==null?null:browser.continuationSeed();
337:                 if(observation!=null) observation.detached(seed);
338:                 stopFollower(); closeBrowser(); SelectionGuard.reconnect(); cancelSeek();
339:                 SourcePicker.dismissFor(view); releaseObservers(lease);
340:                 if(card!=null) card.clear(); card=null; holder.clear(); metadata=null; state=null;
341:             }
342:         };
343:         root.addOnAttachStateChangeListener(attachListener); lease.constructing=false;
344:         if(root.isAttachedToWindow()) attachCard(lease);
345:     }
346:     private static void attachCard(CardLease lease) {
347:         if(!cardLeaseCurrent(lease,true)) return;
348:         try {
349:             StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RUNTIME_LIFECYCLE);
350:             Object owner=lease.holder.get(); holder=new WeakReference<Object>(owner); card=new SourceCard(owner);
351:             restoreObservers(lease); refreshDirectory(); startFollower();
352:             if(pendingInitialization.get()==lease) { pendingInitialization.clear(); restoreCardSelection(helper.get(),lease); }
353:             if(observation!=null) observation.cardWaiting(); render();
```

## Current desktop lifecycle

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java`

```text
58:     public static void desktopCreated(Activity activity) {
59:         try {
60:             SelectionGuard.main();
61:             if (activity==null || observation!=null && observation.belongs(activity)) return;
62:             releaseCard(false); if (observation!=null) observation.close(); unregisterPackages();
63:             helper.clear(); directoryRoot.clear(); pendingInitialization.clear(); SOURCE_VIEWS.clear();
64:             cardLease=null; explicitRecoverySelection=-1; explicitRecoveryUid=-1; explicitRecoveryUpdated=-1;
65:             routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,11); pendingOem=null; latestOem=null; MAIN.removeCallbacks(OEM_DELIVERY);
66:             SelectionGuard.select(null);
67:             context=activity.getApplicationContext(); observation=new SelectedObservationOwner(activity,++nextDesktopEpoch);
68:             try { OemPackageDiagnostics.warm(context); } catch(Throwable ignored) { }
69:             registerPackages();
70:         } catch(RuntimeException ignored) { /* A hook must never abort the host lifecycle. */ }
71:     }
72:     public static void desktopDestroyed(Activity activity) {
73:         try {
74:             SelectionGuard.main();
75:             if (observation==null) return;
76:             if (!observation.belongs(activity)) { observation.rejectedDestroy(); return; }
77:             releaseCard(false); observation.close(); observation=null; unregisterPackages();
78:             helper.clear(); directoryRoot.clear(); pendingInitialization.clear(); SOURCE_VIEWS.clear(); cardLease=null;
79:             MAIN.removeCallbacks(OEM_DELIVERY); routeNotice(pendingOem,FollowDiagnostics.ROUTE_DELIVERY,11); pendingOem=null; latestOem=null;
80:             explicitRecoverySelection=-1; explicitRecoveryUid=-1; explicitRecoveryUpdated=-1;
81:         } catch(RuntimeException ignored) { }
```

## Current Activity lifecycle

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali`

```text
3687: .method protected onDestroy()V
3688:     .locals 3
3689: 
3690:     invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->desktopDestroyed(Landroid/app/Activity;)V
3691:     invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssRelease(Landroid/app/Activity;)V
3692: 
3693:     .line 1236
3694:     invoke-static {p0}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->release(Landroid/app/Activity;)V
3695: 
3696:     invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->detach(Landroid/app/Activity;)V
3697: 
3698:     invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V
```

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali`

```text
3759:     .line 1246
3760:     invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
3761: 
3762:     move-result-object v1
3763: 
3764:     invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->onDestroy()V
```

`E:/muwindown/HozonMultiWindow-app-enhance/target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali`

```text
3974: .method protected onResume()V
3975:     .locals 2
3976: 
3977:     .line 1137
3978:     invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V
3979: 
3980:     .line 1138
3981:     new-instance v0, Ljava/lang/StringBuilder;
3982: 
3983:     invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
3984: 
3985:     const-string v1, "onResume:act:"
3986: 
3987:     invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
3988: 
3989:     invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I
3990: 
3991:     move-result v1
3992: 
3993:     invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
3994: 
3995:     invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
3996: 
3997:     move-result-object v0
3998: 
3999:     const-string v1, "MultiMainActivity"
4000: 
4001:     invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V
4002: 
4003:     .line 1139
4004:     invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;
4005: 
4006:     move-result-object v0
4007: 
4008:     const/4 v1, 0x0
4009: 
4010:     invoke-virtual {v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setUnityPaused(Z)V
4011: 
4012:     .line 1140
4013:     invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;
4014: 
4015:     move-result-object v0
4016: 
4017:     invoke-virtual {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->onResume()V
4018: 
4019:     return-void
4020: .end method
```

## Current Owner restoration origin

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner.java`

```text
97:     void selected(SourceCatalog.Entry next, int nextOrigin) {
98:         SelectionGuard.main();
99:         if (!alive()) return;
100:         SelectionGuard.Stamp stamp=SelectionGuard.current();
101:         if (next!=null && entry!=null && next.key.equals(entry.key) && selection==stamp.selectionEpoch) {
102:             if (nextOrigin==EXPLICIT && origin!=EXPLICIT) {
103:                 StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.OBSERVATION_LIFECYCLE);
104:                 releaseSubscriptions(); delegated=false; origin=EXPLICIT; explicitPublic=false; observationEpoch++; pendingToken=null;
105:                 // An actual user action may establish fresh package anchors; a rebind may not.
106:                 anchor(next);
107:                 try { SourceRuntime.explicitObservationUpgraded(this); }
108:                 finally { log(43,0); request(0L); }
109:             }
110:             if (!delegated) request(0L);
111:             return;
112:         }
113:         invalidate(10, true);
114:         if (next==null || !next.external()) return;
115:         entry=next; intentStamp=stamp; selection=stamp.selectionEpoch; origin=nextOrigin;
116:         explicitPublic=false; delegated=false; observationEpoch++;
117:         anchor(next); log(43, 0); request(0L);
118:     }
```

## Current Owner polling

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner.java`

```text
289:     @Override public void run() {
290:         scheduledAt=0;
291:         if (!alive()) { SourceRuntime.desktopLost(this); close(); return; }
292:         if (delegated) {
293:             SourceRuntime.reconcileDelegated(this);
294:             // A successful return already queued immediate observation; never replace it with this timer.
295:             if (delegated) watchDesktop();
296:             return;
297:         }
298:         if (!current()) return;
299:         if (running) { request(150L); return; }
300:         running=true;
301:         try {
302:             if (!permission()) { invalidate(3,false); log(43,3); return; }
303:             if (!completeInitialAnchor()) return;
304:             if (!recheckPackage()) return;
305:             if (sessions==null) sessions=(MediaSessionManager)context.getSystemService(Context.MEDIA_SESSION_SERVICE);
306:             if (sessions==null) { log(43,15); return; }
307:             if (!listening) { sessions.addOnActiveSessionsChangedListener(changed,null,main); listening=true; }
308:             Scan selected=read(false,verifiedToken);
309:             if (selected.reason!=1 || selected.controller==null) {
310:                 pendingToken=null;
311:                 if (subscription!=null || verifiedToken!=null) {
312:                     log(44,selected.reason==25?9:selected.reason); releaseTarget(); verifiedToken=null; descriptor=null; observationEpoch++;
313:                 }
314:                 log(43,selected.reason); return;
315:             }
316:             MediaController actual=selected.controller;
317:             if (verifiedToken!=null && verifiedToken.equals(actual.getSessionToken())) {
318:                 if (subscription==null) subscribe(actual);
319:                 observe(actual); offer(actual); return;
320:             }
321:             if (verifiedToken!=null) {
322:                 log(44,9); releaseTarget(); verifiedToken=null; descriptor=null; observationEpoch++; trackEpoch++;
323:             }
324:             Scan next=read(!explicitPublic,null);
325:             if (next.reason!=1 || next.controller==null) { pendingToken=null; log(43,next.reason); return; }
326:             PlaybackState state=next.controller.getPlaybackState();
327:             if (state==null || state.getState()!=PlaybackState.STATE_PLAYING) { pendingToken=null; log(43,state==null?19:25); return; }
328:             long now=SystemClock.elapsedRealtime();
329:             MediaSession.Token token=next.controller.getSessionToken();
330:             if (pendingToken==null || !pendingToken.equals(token)) {
331:                 pendingToken=token; pendingAt=now; log(43,0); request(150L); return;
332:             }
333:             if (now-pendingAt<150L) { request(150L); return; }
334:             Scan finalRead=read(!explicitPublic,null);
335:             PlaybackState finalState=finalRead.controller==null?null:finalRead.controller.getPlaybackState();
336:             if (finalRead.reason!=1 || finalRead.controller==null || !token.equals(finalRead.controller.getSessionToken())
337:                     || finalState==null || finalState.getState()!=PlaybackState.STATE_PLAYING || !current()) {
338:                 pendingToken=null; log(43,finalRead.reason==1?10:finalRead.reason); return;
339:             }
340:             subscribe(finalRead.controller); pendingToken=null; observe(finalRead.controller); offer(finalRead.controller);
341:         } catch (SecurityException denied) { invalidate(3,false); log(43,3); }
342:         catch (RuntimeException unavailable) { pendingToken=null; releaseTarget(); log(43,15); }
343:         finally { running=false; request(2000L); }
```

## Current browser attach

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java`

```text
302:     private void attach(MediaController next) {
303:         strictAttempt=SourceRuntime.beginStrictAppRoute(this);
304:         if (netaControls != null) { netaControls.close(); netaControls = null; }
305:         if (controller != null) controller.unregisterCallback(callback);
306:         controller = next; controller.registerCallback(callback, main);
307:         metadata = controller.getMetadata(); state = controller.getPlaybackState();
308:         if (publicRoute && !uniqueToken(controller.getSessionToken())) { fail("该应用存在多个或变化中的系统会话"); return; }
309:         main.removeCallbacks(timeout); log(publicRoute ? 28 : 20, 1); log(25, metadata == null ? 11 : 1); log(26, state == null ? 11 : 1);
310:         if (NetaControls.PACKAGE.equals(entry.packageName)) {
311:             netaControls = new NetaControls(context, entry, stamp, controller, expectedUid, expectedUpdated);
312:             netaControls.start();
313:         }
314:         publish();
315:         if(continuation==null) {
316:             publishStrictOwner();
317:             SourceRuntime.browserRouteAttached(this,stamp);
318:         }
```

## Current browser publication and close

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java`

```text
397:     private void publish() { publish(true); }
398:     private void publish(boolean search) {
399:         if (!valid() || controller == null) return;
400:         if (search) ExternalLyrics.observe(context, stamp, controller);
401:         else ExternalLyrics.extrasChanged(context, stamp, controller);
402:         MediaMetadata output = ExternalLyrics.metadata(stamp, controller, metadata);
403:         SourceCapabilities.connected(stamp, route(), output, state);
404:         sink.changed(stamp, output, state, route());
405:     }
406:     private void fail(String reason) {
407:         if (closed) { log(22, 10); return; }
408:         log(20, diagnosticReason(reason)); close();
409:         SourceRuntime.browserRouteFailed(this,continuation,stamp,destroyedToken);
410:         if (SelectionGuard.accepts(stamp)) {
411:             SourceCapabilities.failed(stamp, reason); sink.changed(stamp, null, null, reason);
412:         }
```

`E:/muwindown/HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java`

```text
443:     void close() {
444:         SelectionGuard.main(); if (!closed) log(21, 0); closed = true; StrictAppSelectionOwner.revokeRoute(this); main.removeCallbacks(timeout);
445:         if (netaControls != null) { netaControls.close(); netaControls = null; }
446:         ExternalLyrics.close(stamp); SourceCapabilities.failed(stamp, "连接已关闭");
447:         if (controller != null) { try { controller.unregisterCallback(callback); } catch (RuntimeException ignored) { } controller = null; }
448:         if (listening && sessions != null) { try { sessions.removeOnActiveSessionsChangedListener(sessionListener); } catch (RuntimeException ignored) { } }
449:         listening = false; sessions = null;
450:         if (browser != null) { MediaBrowser old = browser; browser = null; try { old.disconnect(); } catch (RuntimeException ignored) { } }
451:         metadata = null; state = null;
452:     }
```

