# Lcom/hozonauto/multiwindow/MainActivity;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## initRightFaultView()V

```text
0000: const v0, #float 1.82111e+38 // #7f090138
0003: invoke-virtual {v4, v0}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0006: move-result-object v0
0007: check-cast v0, Landroid/widget/FrameLayout; // REF
0009: iput-object v0, v4, Lcom/hozonauto/multiwindow/MainActivity;.fault_root_layout:Landroid/widget/FrameLayout; // REF
000b: new-instance v0, Landroid/widget/ImageView; // REF
000d: invoke-virtual {v4}, Landroid/app/Activity;.getApplicationContext:()Landroid/content/Context; // REF
0010: move-result-object v1
0011: invoke-direct {v0, v1}, Landroid/widget/ImageView;.<init>:(Landroid/content/Context;)V // REF
0014: new-instance v1, Landroid/widget/FrameLayout$LayoutParams; // REF
0016: const/16 v2, #int 50 // #32
0018: invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;.<init>:(II)V // REF
001b: const/16 v2, #int 90 // #5a
001d: iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;.leftMargin:I // REF
001f: const/16 v2, #int 560 // #230
0021: iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;.topMargin:I // REF
0023: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setLayoutParams:(Landroid/view/ViewGroup$LayoutParams;)V // REF
0026: const v1, #float 1.79474e+38 // #7f070564
0029: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setImageResource:(I)V // REF
002c: new-instance v1, Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener; // REF
002e: invoke-direct {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;.<init>:(Landroid/widget/ImageView;)V // REF
0031: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setOnClickListener:(Landroid/view/View$OnClickListener;)V // REF
0034: iget-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.fault_root_layout:Landroid/widget/FrameLayout; // REF
0036: invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;.addView:(Landroid/view/View;)V // REF
0039: new-instance v0, Landroid/widget/ImageView; // REF
003b: invoke-virtual {v4}, Landroid/app/Activity;.getApplicationContext:()Landroid/content/Context; // REF
003e: move-result-object v1
003f: invoke-direct {v0, v1}, Landroid/widget/ImageView;.<init>:(Landroid/content/Context;)V // REF
0042: new-instance v1, Landroid/widget/FrameLayout$LayoutParams; // REF
0044: const/16 v2, #int 50 // #32
0046: invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;.<init>:(II)V // REF
0049: const/16 v2, #int 210 // #d2
004b: iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;.leftMargin:I // REF
004d: const/16 v2, #int 560 // #230
004f: iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;.topMargin:I // REF
0051: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setLayoutParams:(Landroid/view/ViewGroup$LayoutParams;)V // REF
0054: sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpIconOn:Z // REF
0056: invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;.iconOf:(Z)I // REF
0059: move-result v1
005a: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setImageResource:(I)V // REF
005d: new-instance v1, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener; // REF
005f: invoke-direct {v1}, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;.<init>:()V // REF
0062: invoke-virtual {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;.attachBtn:(Landroid/widget/ImageView;)V // REF
0065: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setOnClickListener:(Landroid/view/View$OnClickListener;)V // REF
0068: iget-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.fault_root_layout:Landroid/widget/FrameLayout; // REF
006a: invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;.addView:(Landroid/view/View;)V // REF
006d: new-instance v0, Landroid/widget/ImageView; // REF
006f: invoke-virtual {v4}, Landroid/app/Activity;.getApplicationContext:()Landroid/content/Context; // REF
0072: move-result-object v1
0073: invoke-direct {v0, v1}, Landroid/widget/ImageView;.<init>:(Landroid/content/Context;)V // REF
0076: new-instance v1, Landroid/widget/FrameLayout$LayoutParams; // REF
0078: const/16 v2, #int 50 // #32
007a: invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;.<init>:(II)V // REF
007d: const/16 v2, #int 330 // #14a
007f: iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;.leftMargin:I // REF
0081: const/16 v2, #int 560 // #230
0083: iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;.topMargin:I // REF
0085: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setLayoutParams:(Landroid/view/ViewGroup$LayoutParams;)V // REF
0088: sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
008a: invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;.iconOfMode:(I)I // REF
008d: move-result v1
008e: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setImageResource:(I)V // REF
0091: new-instance v1, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener; // REF
0093: invoke-direct {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;.<init>:(Landroid/widget/ImageView;)V // REF
0096: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setOnClickListener:(Landroid/view/View$OnClickListener;)V // REF
0099: iget-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.fault_root_layout:Landroid/widget/FrameLayout; // REF
009b: invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;.addView:(Landroid/view/View;)V // REF
009e: new-instance v0, Landroid/widget/ImageView; // REF
00a0: invoke-virtual {v4}, Landroid/app/Activity;.getApplicationContext:()Landroid/content/Context; // REF
00a3: move-result-object v1
00a4: invoke-direct {v0, v1}, Landroid/widget/ImageView;.<init>:(Landroid/content/Context;)V // REF
00a7: new-instance v1, Landroid/widget/FrameLayout$LayoutParams; // REF
00a9: const/16 v2, #int 50 // #32
00ab: invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;.<init>:(II)V // REF
00ae: const/16 v2, #int 450 // #1c2
00b0: iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;.leftMargin:I // REF
00b2: const/16 v2, #int 560 // #230
00b4: iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;.topMargin:I // REF
00b6: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setLayoutParams:(Landroid/view/ViewGroup$LayoutParams;)V // REF
00b9: sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
00bb: invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;.iconOf:(Z)I // REF
00be: move-result v1
00bf: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setImageResource:(I)V // REF
00c2: new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener; // REF
00c4: invoke-direct {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;.<init>:(Landroid/widget/ImageView;)V // REF
00c7: invoke-virtual {v0, v1}, Landroid/widget/ImageView;.setOnClickListener:(Landroid/view/View$OnClickListener;)V // REF
00ca: iget-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.fault_root_layout:Landroid/widget/FrameLayout; // REF
00cc: invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;.addView:(Landroid/view/View;)V // REF
00cf: const v0, #float 1.82111e+38 // #7f090137
00d2: invoke-virtual {v4, v0}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
00d5: move-result-object v0
00d6: check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView; // REF
00d8: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isFaultEnable:()Z // REF
00db: move-result v1
00dc: const/4 v2, #int 0 // #0
00dd: if-eqz v1, 014a // +006d
00df: new-instance v1, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView; // REF
00e1: invoke-direct {v1, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;.<init>:(Landroid/content/Context;)V // REF
00e4: iput-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.smallFaultCardView:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView; // REF
00e6: iget-object v3, v4, Lcom/hozonauto/multiwindow/MainActivity;.faultBigCardLayout:Landroid/widget/FrameLayout; // REF
00e8: invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;.addView:(Landroid/view/View;)V // REF
00eb: iget-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.fault_root_layout:Landroid/widget/FrameLayout; // REF
00ed: invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;.setVisibility:(I)V // REF
00f0: const v1, #float 1.82112e+38 // #7f090184
00f3: invoke-virtual {v4, v1}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
00f6: move-result-object v1
00f7: check-cast v1, Lcom/hozonauto/widget/btn/ContainerButton; // REF
00f9: iput-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton; // REF
00fb: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isParallelOutlet:()Z // REF
00fe: move-result v1
00ff: if-eqz v1, 010e // +000f
0101: iget-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton; // REF
0103: invoke-virtual {v1}, Landroid/widget/LinearLayout;.getLayoutParams:()Landroid/view/ViewGroup$LayoutParams; // REF
0106: move-result-object v1
0107: check-cast v1, Landroid/widget/FrameLayout$LayoutParams; // REF
0109: const/4 v3, #int -2 // #fe
010a: iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;.width:I // REF
010c: iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;.height:I // REF
010e: iget-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton; // REF
0110: new-instance v3, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$-tOCegkRiqA7tCvoGRRv27Uvi_g; // REF
0112: invoke-direct {v3, v4}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$-tOCegkRiqA7tCvoGRRv27Uvi_g;.<init>:(Lcom/hozonauto/multiwindow/MainActivity;)V // REF
0115: invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;.setOnClickListener:(Landroid/view/View$OnClickListener;)V // REF
0118: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isEp40OrEp41:()Z // REF
011b: move-result v1
011c: if-eqz v1, 0123 // +0007
011e: iget-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout; // REF
0120: invoke-virtual {v1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;.faultViewHide:(Z)V // REF
0123: new-instance v1, Lcom/hozonauto/multiwindow/MainActivity$11; // REF
0125: invoke-direct {v1, v4}, Lcom/hozonauto/multiwindow/MainActivity$11;.<init>:(Lcom/hozonauto/multiwindow/MainActivity;)V // REF
0128: invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;.setListener:(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;)V // REF
012b: invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;.getInstance:()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager; // REF
012e: move-result-object v1
012f: new-instance v2, Lcom/hozonauto/multiwindow/MainActivity$12; // REF
0131: invoke-direct {v2, v4}, Lcom/hozonauto/multiwindow/MainActivity$12;.<init>:(Lcom/hozonauto/multiwindow/MainActivity;)V // REF
0134: invoke-virtual {v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;.setFaultStateCallBack:(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;)V // REF
0137: iget-object v1, v4, Lcom/hozonauto/multiwindow/MainActivity;.splitFloatView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView; // REF
0139: new-instance v2, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$5B28btp0Mgxyu6v5hcCEeXFDda4; // REF
013b: invoke-direct {v2, v4, v0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$5B28btp0Mgxyu6v5hcCEeXFDda4;.<init>:(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)V // REF
013e: invoke-virtual {v1, v2}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;.addChangeListener:(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;)V // REF
0141: invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;.getInstance:()Lcom/hozonauto/maplibs/navi/manager/CardShowManager; // REF
0144: move-result-object v0
0145: const/4 v1, #int 1 // #1
0146: invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;.updateFaultCardShow:(Z)V // REF
0149: goto 0158 // +000f
014a: iget-object v0, v4, Lcom/hozonauto/multiwindow/MainActivity;.fault_root_layout:Landroid/widget/FrameLayout; // REF
014c: const/16 v1, #int 8 // #8
014e: invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;.setVisibility:(I)V // REF
0151: invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;.getInstance:()Lcom/hozonauto/maplibs/navi/manager/CardShowManager; // REF
0154: move-result-object v0
0155: invoke-virtual {v0, v2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;.updateFaultCardShow:(Z)V // REF
0158: return-void
```

## onCreate(Landroid/os/Bundle;)V

```text
0000: invoke-super {v6, v7}, Landroidx/fragment/app/FragmentActivity;.onCreate:(Landroid/os/Bundle;)V // REF
0003: invoke-static {v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssInit:(Landroid/app/Activity;)V // REF
0006: const v7, #float 1.86093e+38 // #7f0c001e
0009: invoke-virtual {v6, v7}, Landroid/app/Activity;.setContentView:(I)V // REF
000c: new-instance v7, Lcom/hozonauto/widget/utils/ConfigChangedUtils; // REF
000e: invoke-virtual {v6}, Landroid/app/Activity;.getResources:()Landroid/content/res/Resources; // REF
0011: move-result-object v0
0012: invoke-virtual {v0}, Landroid/content/res/Resources;.getConfiguration:()Landroid/content/res/Configuration; // REF
0015: move-result-object v0
0016: invoke-direct {v7, v0}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;.<init>:(Landroid/content/res/Configuration;)V // REF
0019: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils; // REF
001b: invoke-static {}, Lorg/greenrobot/eventbus/EventBus;.getDefault:()Lorg/greenrobot/eventbus/EventBus; // REF
001e: move-result-object v7
001f: invoke-virtual {v7, v6}, Lorg/greenrobot/eventbus/EventBus;.register:(Ljava/lang/Object;)V // REF
0022: invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager;.getInstance:()Lcom/hozonauto/commonbase/utils/FontScaleManager; // REF
0025: move-result-object v7
0026: invoke-virtual {v7}, Lcom/hozonauto/commonbase/utils/FontScaleManager;.init:()V // REF
0029: invoke-direct {v6}, Lcom/hozonauto/multiwindow/MainActivity;.registerPrimaryShowingReceiver:()V // REF
002c: invoke-virtual {v6}, Landroid/app/Activity;.getContentResolver:()Landroid/content/ContentResolver; // REF
002f: move-result-object v7
0030: const-string v0, "sizeSizeBig" // REF
0032: sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;.isSmallCard:I // REF
0034: invoke-static {v7, v0, v1}, Landroid/provider/Settings$Global;.putInt:(Landroid/content/ContentResolver;Ljava/lang/String;I)Z // REF
0037: goto 003c // +0005
0038: move-exception v7
0039: invoke-virtual {v7}, Ljava/lang/Exception;.printStackTrace:()V // REF
003c: new-instance v7, Ljava/lang/StringBuilder; // REF
003e: invoke-direct {v7}, Ljava/lang/StringBuilder;.<init>:()V // REF
0041: const-string v0, "onCreate:act:" // REF
0043: invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0046: invoke-virtual {v6}, Ljava/lang/Object;.hashCode:()I // REF
0049: move-result v0
004a: invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
004d: const-string v0, " DockCardHelper:" // REF
004f: invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0052: invoke-static {}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;.getInstance:()Lcom/hozonauto/netahome/dockcard/DockCardHelper; // REF
0055: move-result-object v0
0056: invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/Object;)Ljava/lang/StringBuilder; // REF
0059: invoke-virtual {v7}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
005c: move-result-object v7
005d: const-string v0, "MultiMainActivity" // REF
005f: invoke-static {v0, v7}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
0062: const v7, #float 1.82111e+38 // #7f09014a
0065: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0068: move-result-object v7
0069: check-cast v7, Landroid/widget/FrameLayout; // REF
006b: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mUnityContainer:Landroid/widget/FrameLayout; // REF
006d: const v7, #float 1.82112e+38 // #7f090174
0070: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0073: move-result-object v7
0074: check-cast v7, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView; // REF
0076: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.handlerCenterView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView; // REF
0078: const v7, #float 1.82109e+38 // #7f0900f3
007b: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
007e: move-result-object v7
007f: check-cast v7, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout; // REF
0081: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout; // REF
0083: const v7, #float 1.82113e+38 // #7f09019d
0086: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0089: move-result-object v7
008a: check-cast v7, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView; // REF
008c: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mIvDriveMode:Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView; // REF
008e: invoke-virtual {v6}, Landroidx/activity/ComponentActivity;.getLifecycle:()Landroidx/lifecycle/Lifecycle; // REF
0091: move-result-object v7
0092: iget-object v1, v6, Lcom/hozonauto/multiwindow/MainActivity;.mIvDriveMode:Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView; // REF
0094: invoke-virtual {v7, v1}, Landroidx/lifecycle/Lifecycle;.addObserver:(Landroidx/lifecycle/LifecycleObserver;)V // REF
0097: const v7, #float 1.82111e+38 // #7f090140
009a: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
009d: move-result-object v7
009e: check-cast v7, Landroid/widget/FrameLayout; // REF
00a0: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mAdasView:Landroid/widget/FrameLayout; // REF
00a2: const v7, #float 1.82119e+38 // #7f0902d6
00a5: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
00a8: move-result-object v7
00a9: check-cast v7, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView; // REF
00ab: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.splitFloatView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView; // REF
00ad: const v7, #float 1.8211e+38 // #7f090110
00b0: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
00b3: move-result-object v7
00b4: check-cast v7, Landroidx/viewpager2/widget/ViewPager2; // REF
00b6: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mDockCardViewpager:Landroidx/viewpager2/widget/ViewPager2; // REF
00b8: const v7, #float 1.82111e+38 // #7f09014b
00bb: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
00be: move-result-object v7
00bf: check-cast v7, Landroid/widget/FrameLayout; // REF
00c1: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mUnityFrameBg:Landroid/widget/FrameLayout; // REF
00c3: const v7, #float 1.8212e+38 // #7f090308
00c6: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
00c9: move-result-object v7
00ca: check-cast v7, Landroid/widget/FrameLayout; // REF
00cc: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mTbtSmallCardLayout:Landroid/widget/FrameLayout; // REF
00ce: const v7, #float 1.82121e+38 // #7f090335
00d1: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
00d4: move-result-object v7
00d5: check-cast v7, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout; // REF
00d7: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.themeConstraintLayout:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout; // REF
00d9: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isEp40OrEp36:()Z // REF
00dc: move-result v7
00dd: if-eqz v7, 00f4 // +0017
00df: const v7, #float 1.82112e+38 // #7f090188
00e2: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
00e5: move-result-object v7
00e6: check-cast v7, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView; // REF
00e8: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mIndicatorView:Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView; // REF
00ea: iget-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout; // REF
00ec: new-instance v1, Lcom/hozonauto/multiwindow/MainActivity$1; // REF
00ee: invoke-direct {v1, v6}, Lcom/hozonauto/multiwindow/MainActivity$1;.<init>:(Lcom/hozonauto/multiwindow/MainActivity;)V // REF
00f1: invoke-virtual {v7, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;.setCardScrollChangeListener:(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;)V // REF
00f4: iget-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.splitFloatView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView; // REF
00f6: invoke-virtual {v7, v6}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;.init:(Landroid/content/Context;)V // REF
00f9: iget-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.splitFloatView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView; // REF
00fb: const/4 v1, #int 1 // #1
00fc: invoke-virtual {v7, v1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;.setOnShowBigCard:(Z)V // REF
00ff: invoke-direct {v6}, Lcom/hozonauto/multiwindow/MainActivity;.checkAndRequestPermission:()V // REF
0102: invoke-direct {v6}, Lcom/hozonauto/multiwindow/MainActivity;.initUnity:()V // REF
0105: invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;.getInstance:()Lcom/hozonauto/adas/IntelligenceDrivingManager; // REF
0108: move-result-object v7
0109: invoke-virtual {v7}, Lcom/hozonauto/adas/IntelligenceDrivingManager;.init:()V // REF
010c: invoke-static {}, Lcom/hozonauto/adas/AdasViewManager;.getInstance:()Lcom/hozonauto/adas/AdasViewManager; // REF
010f: move-result-object v7
0110: iget-object v2, v6, Lcom/hozonauto/multiwindow/MainActivity;.mAdasView:Landroid/widget/FrameLayout; // REF
0112: invoke-virtual {v7, v2}, Lcom/hozonauto/adas/AdasViewManager;.setAdasViewRoot:(Landroid/view/ViewGroup;)V // REF
0115: const v7, #float 1.82108e+38 // #7f0900c0
0118: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
011b: move-result-object v7
011c: check-cast v7, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout; // REF
011e: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout; // REF
0120: const v7, #float 1.82108e+38 // #7f0900be
0123: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0126: move-result-object v7
0127: check-cast v7, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout; // REF
0129: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout; // REF
012b: const v7, #float 1.82115e+38 // #7f090205
012e: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0131: move-result-object v7
0132: check-cast v7, Landroid/widget/LinearLayout; // REF
0134: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mediaContainerLayout:Landroid/widget/LinearLayout; // REF
0136: const v7, #float 1.82116e+38 // #7f090244
0139: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
013c: move-result-object v7
013d: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.smallCardInActiveView:Landroid/view/View; // REF
013f: const v7, #float 1.82115e+38 // #7f090206
0142: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0145: move-result-object v7
0146: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.bigCardInActiveView:Landroid/view/View; // REF
0148: const v7, #float 1.82123e+38 // #7f0903b2
014b: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
014e: move-result-object v7
014f: check-cast v7, Landroid/widget/LinearLayout; // REF
0151: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.widgetContainerLayout:Landroid/widget/LinearLayout; // REF
0153: const v7, #float 1.82104e+38 // #7f090007
0156: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0159: move-result-object v7
015a: check-cast v7, Landroid/widget/FrameLayout; // REF
015c: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.CompasswidgetContainerLayout:Landroid/widget/FrameLayout; // REF
015e: const v7, #float 1.82104e+38 // #7f09000d
0161: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0164: move-result-object v7
0165: check-cast v7, Landroid/widget/FrameLayout; // REF
0167: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.RacewidgetContainerLayout:Landroid/widget/FrameLayout; // REF
0169: const v7, #float 1.82123e+38 // #7f0903a3
016c: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
016f: move-result-object v7
0170: check-cast v7, Landroid/widget/FrameLayout; // REF
0172: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.vcWidgetButtonLayout:Landroid/widget/FrameLayout; // REF
0174: const v7, #float 1.82112e+38 // #7f090186
0177: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
017a: move-result-object v7
017b: check-cast v7, Landroidx/constraintlayout/widget/ConstraintLayout; // REF
017d: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.clWidgetButtonLayout:Landroidx/constraintlayout/widget/ConstraintLayout; // REF
017f: const v7, #float 1.8212e+38 // #7f090307
0182: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0185: move-result-object v7
0186: check-cast v7, Landroid/widget/FrameLayout; // REF
0188: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.tbtBigCardLayout:Landroid/widget/FrameLayout; // REF
018a: const v7, #float 1.82111e+38 // #7f090136
018d: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0190: move-result-object v7
0191: check-cast v7, Landroid/widget/FrameLayout; // REF
0193: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.faultBigCardLayout:Landroid/widget/FrameLayout; // REF
0195: const v7, #float 1.82115e+38 // #7f090204
0198: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
019b: move-result-object v7
019c: check-cast v7, Landroid/widget/FrameLayout; // REF
019e: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mediaCardSrollLayout:Landroid/widget/FrameLayout; // REF
01a0: const v7, #float 1.82117e+38 // #7f090270
01a3: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
01a6: move-result-object v7
01a7: check-cast v7, Landroid/widget/FrameLayout; // REF
01a9: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.raceCardSrollLayout:Landroid/widget/FrameLayout; // REF
01ab: const v7, #float 1.82108e+38 // #7f0900c8
01ae: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
01b1: move-result-object v7
01b2: check-cast v7, Landroid/widget/FrameLayout; // REF
01b4: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.compassCardSrollLayout:Landroid/widget/FrameLayout; // REF
01b6: invoke-direct {v6}, Lcom/hozonauto/multiwindow/MainActivity;.initRightFaultView:()V // REF
01b9: invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;.getInstance:()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager; // REF
01bc: move-result-object v7
01bd: invoke-virtual {v7}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;.addListener:()V // REF
01c0: new-instance v7, Landroid/content/IntentFilter; // REF
01c2: invoke-direct {v7}, Landroid/content/IntentFilter;.<init>:()V // REF
01c5: iget-object v2, v6, Lcom/hozonauto/multiwindow/MainActivity;.splitAction:Ljava/lang/String; // REF
01c7: invoke-virtual {v7, v2}, Landroid/content/IntentFilter;.addAction:(Ljava/lang/String;)V // REF
01ca: const-string v2, "com.hozon.tboxservice.ACTION_NOTIFY_ACTIVE_STATUS_CHANGED" // REF
01cc: invoke-virtual {v7, v2}, Landroid/content/IntentFilter;.addAction:(Ljava/lang/String;)V // REF
01cf: const-string v2, "com.hozonauto.account.tbox_active_flag_changed" // REF
01d1: invoke-virtual {v7, v2}, Landroid/content/IntentFilter;.addAction:(Ljava/lang/String;)V // REF
01d4: iget-object v3, v6, Lcom/hozonauto/multiwindow/MainActivity;.splitReceiver:Landroid/content/BroadcastReceiver; // REF
01d6: invoke-virtual {v6, v3, v7}, Landroid/app/Activity;.registerReceiver:(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent; // REF
01d9: new-instance v7, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager; // REF
01db: invoke-direct {v7}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.<init>:()V // REF
01de: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mWidgetButtonManager:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager; // REF
01e0: iget-object v3, v6, Lcom/hozonauto/multiwindow/MainActivity;.clWidgetButtonLayout:Landroidx/constraintlayout/widget/ConstraintLayout; // REF
01e2: invoke-virtual {v3}, Landroid/view/ViewGroup;.getRootView:()Landroid/view/View; // REF
01e5: move-result-object v3
01e6: invoke-virtual {v7, v6, v3}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.init:(Landroid/app/Activity;Landroid/view/View;)V // REF
01e9: const-string v7, "user" // REF
01eb: invoke-virtual {v6, v7}, Landroid/app/Activity;.getSystemService:(Ljava/lang/String;)Ljava/lang/Object; // REF
01ee: move-result-object v7
01ef: check-cast v7, Landroid/os/UserManager; // REF
01f1: const/4 v3, #int 0 // #0
01f2: if-eqz v7, 01fe // +000c
01f4: invoke-virtual {v7}, Landroid/os/UserManager;.isUserUnlocked:()Z // REF
01f7: move-result v7
01f8: if-eqz v7, 01fe // +0006
01fa: invoke-direct {v6}, Lcom/hozonauto/multiwindow/MainActivity;.addWidget:()V // REF
01fd: goto 0216 // +0019
01fe: iput-boolean v1, v6, Lcom/hozonauto/multiwindow/MainActivity;.mRegisterReceiver:Z // REF
0200: new-instance v7, Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver; // REF
0202: invoke-direct {v7, v6, v3}, Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;.<init>:(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/multiwindow/MainActivity$1;)V // REF
0205: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.addWidgetReceiver:Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver; // REF
0207: new-instance v7, Landroid/content/IntentFilter; // REF
0209: invoke-direct {v7}, Landroid/content/IntentFilter;.<init>:()V // REF
020c: const-string v4, "android.intent.action.USER_UNLOCKED" // REF
020e: invoke-virtual {v7, v4}, Landroid/content/IntentFilter;.addAction:(Ljava/lang/String;)V // REF
0211: iget-object v4, v6, Lcom/hozonauto/multiwindow/MainActivity;.addWidgetReceiver:Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver; // REF
0213: invoke-virtual {v6, v4, v7}, Landroid/app/Activity;.registerReceiver:(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent; // REF
0216: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isEp40OrEp36:()Z // REF
0219: move-result v7
021a: if-eqz v7, 0239 // +001f
021c: invoke-static {v6}, Landroid/view/LayoutInflater;.from:(Landroid/content/Context;)Landroid/view/LayoutInflater; // REF
021f: move-result-object v7
0220: const v4, #float 1.86093e+38 // #7f0c0039
0223: invoke-virtual {v7, v4, v3}, Landroid/view/LayoutInflater;.inflate:(ILandroid/view/ViewGroup;)Landroid/view/View; // REF
0226: move-result-object v7
0227: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mediaView:Landroid/view/View; // REF
0229: new-instance v7, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder; // REF
022b: iget-object v3, v6, Lcom/hozonauto/multiwindow/MainActivity;.mediaView:Landroid/view/View; // REF
022d: invoke-direct {v7, v3}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;.<init>:(Landroid/view/View;)V // REF
0230: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder; // REF
0232: iget-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.mediaCardSrollLayout:Landroid/widget/FrameLayout; // REF
0234: iget-object v3, v6, Lcom/hozonauto/multiwindow/MainActivity;.mediaView:Landroid/view/View; // REF
0236: invoke-virtual {v7, v3}, Landroid/widget/FrameLayout;.addView:(Landroid/view/View;)V // REF
0239: const-string v7, "onCreate" // REF
023b: invoke-direct {v6, v7}, Lcom/hozonauto/multiwindow/MainActivity;.checkActive:(Ljava/lang/String;)V // REF
023e: invoke-direct {v6}, Lcom/hozonauto/multiwindow/MainActivity;.bindSplitService:()V // REF
0241: invoke-direct {v6}, Lcom/hozonauto/multiwindow/MainActivity;.registerSplitStateReceiver:()V // REF
0244: invoke-direct {v6}, Lcom/hozonauto/multiwindow/MainActivity;.initSrEnvDebugUtil:()V // REF
0247: new-instance v7, Landroid/content/IntentFilter; // REF
0249: invoke-direct {v7}, Landroid/content/IntentFilter;.<init>:()V // REF
024c: const-string v3, "com.hozonauto.hideMUltiwindow" // REF
024e: invoke-virtual {v7, v3}, Landroid/content/IntentFilter;.addAction:(Ljava/lang/String;)V // REF
0251: iget-object v3, v6, Lcom/hozonauto/multiwindow/MainActivity;.hideMultiWindowReceiver:Landroid/content/BroadcastReceiver; // REF
0253: invoke-virtual {v6, v3, v7}, Landroid/app/Activity;.registerReceiver:(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent; // REF
0256: const-string v7, "zzy" // REF
0258: const-string v3, "register hideMultiWindowReceiver" // REF
025a: invoke-static {v7, v3}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
025d: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isEp40OrEp36:()Z // REF
0260: move-result v7
0261: if-eqz v7, 028c // +002b
0263: invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;.getInstance:()Lcom/hozonauto/maplibs/navi/manager/CardShowManager; // REF
0266: move-result-object v7
0267: sget v3, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;.isSmallCard:I // REF
0269: sget v4, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;.SMALL_CARD:I // REF
026b: const/4 v5, #int 0 // #0
026c: if-eq v3, v4, 0270 // +0004
026e: move v3, v1
026f: goto 0271 // +0002
0270: move v3, v5
0271: iget-object v4, v6, Lcom/hozonauto/multiwindow/MainActivity;.srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout; // REF
0273: check-cast v4, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout; // REF
0275: invoke-virtual {v4}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;.getCurrentVisualPage:()I // REF
0278: move-result v4
0279: if-nez v4, 027c // +0003
027b: goto 027d // +0002
027c: move v1, v5
027d: invoke-virtual {v7, v3, v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;.updateSRCardExpandStatus:(ZZ)V // REF
0280: iget-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout; // REF
0282: check-cast v7, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout; // REF
0284: new-instance v1, Lcom/hozonauto/multiwindow/MainActivity$2; // REF
0286: invoke-direct {v1, v6}, Lcom/hozonauto/multiwindow/MainActivity$2;.<init>:(Lcom/hozonauto/multiwindow/MainActivity;)V // REF
0289: invoke-virtual {v7, v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;.setCardScrollChangeListener:(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;)V // REF
028c: const v7, #float 1.82107e+38 // #7f090079
028f: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
0292: move-result-object v7
0293: check-cast v7, Landroid/widget/RelativeLayout; // REF
0295: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.apa_entry_root_layout:Landroid/widget/RelativeLayout; // REF
0297: const v7, #float 1.82123e+38 // #7f0903a2
029a: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
029d: move-result-object v7
029e: check-cast v7, Landroid/widget/TextView; // REF
02a0: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.valet_park_text:Landroid/widget/TextView; // REF
02a2: const v7, #float 1.82107e+38 // #7f090078
02a5: invoke-virtual {v6, v7}, Landroid/app/Activity;.findViewById:(I)Landroid/view/View; // REF
02a8: move-result-object v7
02a9: check-cast v7, Landroid/widget/ImageView; // REF
02ab: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.apa_entry_image:Landroid/widget/ImageView; // REF
02ad: invoke-direct {v6}, Lcom/hozonauto/multiwindow/MainActivity;.addApaEntryClickAction:()V // REF
02b0: invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;.isOrin:()Z // REF
02b3: move-result v7
02b4: if-nez v7, 02c3 // +000f
02b6: const-string v7, "SystemPropertyUtils.isOrin() is false, hide apa entry！！！" // REF
02b8: invoke-static {v0, v7}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
02bb: iget-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.apa_entry_root_layout:Landroid/widget/RelativeLayout; // REF
02bd: if-eqz v7, 02c3 // +0006
02bf: const/4 v0, #int 4 // #4
02c0: invoke-virtual {v7, v0}, Landroid/widget/RelativeLayout;.setVisibility:(I)V // REF
02c3: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isEp40OrEp36:()Z // REF
02c6: move-result v7
02c7: if-eqz v7, 02e7 // +0020
02c9: new-instance v7, Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver; // REF
02cb: new-instance v0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$orzhHrUvQ0_Hvx0Vn6jJ8rg2LDM; // REF
02cd: invoke-direct {v0, v6}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$orzhHrUvQ0_Hvx0Vn6jJ8rg2LDM;.<init>:(Lcom/hozonauto/multiwindow/MainActivity;)V // REF
02d0: invoke-direct {v7, v0}, Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;.<init>:(Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver$ActiveStateListener;)V // REF
02d3: iput-object v7, v6, Lcom/hozonauto/multiwindow/MainActivity;.activeStateChangedReceiver:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver; // REF
02d5: new-instance v7, Landroid/content/IntentFilter; // REF
02d7: invoke-direct {v7}, Landroid/content/IntentFilter;.<init>:()V // REF
02da: iget-object v0, v6, Lcom/hozonauto/multiwindow/MainActivity;.activeStateChangedReceiver:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver; // REF
02dc: invoke-virtual {v0}, Ljava/lang/Object;.getClass:()Ljava/lang/Class; // REF
02df: invoke-virtual {v7, v2}, Landroid/content/IntentFilter;.addAction:(Ljava/lang/String;)V // REF
02e2: iget-object v0, v6, Lcom/hozonauto/multiwindow/MainActivity;.activeStateChangedReceiver:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver; // REF
02e4: invoke-virtual {v6, v0, v7}, Landroid/app/Activity;.registerReceiver:(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent; // REF
02e7: return-void
```
