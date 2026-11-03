# Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## init(Landroid/app/Activity;Landroid/view/View;)V

```text
0000: iput-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.mContext:Landroid/content/Context; // REF
0002: invoke-direct {v2}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.initHandler:()V // REF
0005: if-eqz v4, 00d2 // +00cd
0007: const v3, #float 1.82113e+38 // #7f090199
000a: invoke-virtual {v4, v3}, Landroid/view/View;.findViewById:(I)Landroid/view/View; // REF
000d: move-result-object v3
000e: check-cast v3, Landroidx/appcompat/widget/AppCompatImageView; // REF
0010: iput-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivCarLock:Landroidx/appcompat/widget/AppCompatImageView; // REF
0012: const v3, #float 1.82113e+38 // #7f0901b9
0015: invoke-virtual {v4, v3}, Landroid/view/View;.findViewById:(I)Landroid/view/View; // REF
0018: move-result-object v3
0019: check-cast v3, Landroidx/appcompat/widget/AppCompatImageView; // REF
001b: iput-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivSternDoor:Landroidx/appcompat/widget/AppCompatImageView; // REF
001d: const v3, #float 1.82113e+38 // #7f0901b1
0020: invoke-virtual {v4, v3}, Landroid/view/View;.findViewById:(I)Landroid/view/View; // REF
0023: move-result-object v3
0024: check-cast v3, Landroidx/appcompat/widget/AppCompatImageView; // REF
0026: iput-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivRearviewMirror:Landroidx/appcompat/widget/AppCompatImageView; // REF
0028: const v3, #float 1.82113e+38 // #7f09019f
002b: invoke-virtual {v4, v3}, Landroid/view/View;.findViewById:(I)Landroid/view/View; // REF
002e: move-result-object v3
002f: check-cast v3, Landroidx/appcompat/widget/AppCompatImageView; // REF
0031: iput-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView; // REF
0033: const v3, #float 1.82113e+38 // #7f0901b4
0036: invoke-virtual {v4, v3}, Landroid/view/View;.findViewById:(I)Landroid/view/View; // REF
0039: move-result-object v3
003a: check-cast v3, Landroidx/appcompat/widget/AppCompatImageView; // REF
003c: iput-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivSeat:Landroidx/appcompat/widget/AppCompatImageView; // REF
003e: const v3, #float 1.82113e+38 // #7f0901af
0041: invoke-virtual {v4, v3}, Landroid/view/View;.findViewById:(I)Landroid/view/View; // REF
0044: move-result-object v3
0045: check-cast v3, Landroidx/appcompat/widget/AppCompatImageView; // REF
0047: iput-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivPedestrianBeep:Landroidx/appcompat/widget/AppCompatImageView; // REF
0049: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.mContext:Landroid/content/Context; // REF
004b: invoke-static {v3}, Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;.isBatteryVehicle:(Landroid/content/Context;)Z // REF
004e: move-result v3
004f: new-instance v4, Ljava/lang/StringBuilder; // REF
0051: invoke-direct {v4}, Ljava/lang/StringBuilder;.<init>:()V // REF
0054: const-string v0, "-isBatteryVehicle-: " // REF
0056: invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0059: invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
005c: invoke-virtual {v4}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
005f: move-result-object v4
0060: const-string v0, "WidgetButtonManager" // REF
0062: invoke-static {v0, v4}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
0065: iget-object v4, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView; // REF
0067: const/16 v0, #int 8 // #8
0069: const/4 v1, #int 0 // #0
006a: if-eqz v4, 0074 // +000a
006c: if-eqz v3, 0070 // +0004
006e: move v3, v0
006f: goto 0071 // +0002
0070: move v3, v1
0071: invoke-virtual {v4, v3}, Landroid/widget/ImageView;.setVisibility:(I)V // REF
0074: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivSeat:Landroidx/appcompat/widget/AppCompatImageView; // REF
0076: if-eqz v3, 007c // +0006
0078: move v0, v1
0079: invoke-virtual {v3, v0}, Landroid/widget/ImageView;.setVisibility:(I)V // REF
007c: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivCarLock:Landroidx/appcompat/widget/AppCompatImageView; // REF
007e: if-eqz v3, 0083 // +0005
0080: invoke-virtual {v3, v1}, Landroid/widget/ImageView;.setVisibility:(I)V // REF
0083: invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;.getInstance:()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection; // REF
0086: move-result-object v3
0087: invoke-virtual {v3}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;.getCarAudioManager:()Landroid/car/hozon/HozonCarAudioManager; // REF
008a: move-result-object v3
008b: iput-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.carAudioManager:Landroid/car/hozon/HozonCarAudioManager; // REF
008d: invoke-direct {v2}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.getSwitchOn:()V // REF
0090: invoke-direct {v2}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.refreshStatus:()V // REF
0093: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivCarLock:Landroidx/appcompat/widget/AppCompatImageView; // REF
0095: if-eqz v3, 00ae // +0019
0097: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivSternDoor:Landroidx/appcompat/widget/AppCompatImageView; // REF
0099: if-eqz v3, 00ae // +0015
009b: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivRearviewMirror:Landroidx/appcompat/widget/AppCompatImageView; // REF
009d: if-eqz v3, 00ae // +0011
009f: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView; // REF
00a1: if-eqz v3, 00ae // +000d
00a3: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivSeat:Landroidx/appcompat/widget/AppCompatImageView; // REF
00a5: if-eqz v3, 00ae // +0009
00a7: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivPedestrianBeep:Landroidx/appcompat/widget/AppCompatImageView; // REF
00a9: if-eqz v3, 00ae // +0005
00ab: invoke-direct {v2}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.addListener:()V // REF
00ae: invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;.getInstance:()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection; // REF
00b1: move-result-object v3
00b2: iget-object v4, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener; // REF
00b4: invoke-virtual {v3, v4}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;.addListener:(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z // REF
00b7: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.mContentResolver:Landroid/content/ContentResolver; // REF
00b9: if-nez v3, 00c5 // +000c
00bb: invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;.getContext:()Landroid/app/Application; // REF
00be: move-result-object v3
00bf: invoke-virtual {v3}, Landroid/app/Application;.getContentResolver:()Landroid/content/ContentResolver; // REF
00c2: move-result-object v3
00c3: iput-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.mContentResolver:Landroid/content/ContentResolver; // REF
00c5: iget-object v3, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.mContentResolver:Landroid/content/ContentResolver; // REF
00c7: const-string v4, "android.car.HOZON_AVAS_MODE" // REF
00c9: invoke-static {v4}, Landroid/provider/Settings$Global;.getUriFor:(Ljava/lang/String;)Landroid/net/Uri; // REF
00cc: move-result-object v4
00cd: iget-object v0, v2, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.mContentObserver:Landroid/database/ContentObserver; // REF
00cf: invoke-virtual {v3, v4, v1, v0}, Landroid/content/ContentResolver;.registerContentObserver:(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V // REF
00d2: return-void
```

## lambda$addListener$4$WidgetButtonManager(Landroid/view/View;)V

```text
0000: const-string v4, "WidgetButtonManager" // REF
0002: const-string v0, "-ADAS icon toggle-" // REF
0004: invoke-static {v4, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
0007: sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0009: xor-int/lit8 v0, v0, #int 1 // #01
000b: sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
000d: iget-object v1, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.mContext:Landroid/content/Context; // REF
000f: invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssSaveState:(Landroid/content/Context;Z)V // REF
0012: invoke-direct {v3}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.refreshStatus:()V // REF
0015: invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssRefreshAdasIcons:()V // REF
0018: return-void
```

## refreshStatus()V

```text
0000: iget-object v0, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivCarLock:Landroidx/appcompat/widget/AppCompatImageView; // REF
0002: if-eqz v0, 0012 // +0010
0004: iget v1, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.centerLockOn:I // REF
0006: if-nez v1, 000c // +0006
0008: const v1, #float 1.79466e+38 // #7f0703d3
000b: goto 000f // +0004
000c: const v1, #float 1.79466e+38 // #7f0703d4
000f: invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;.setImageResource:(I)V // REF
0012: iget-object v0, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivSternDoor:Landroidx/appcompat/widget/AppCompatImageView; // REF
0014: const/4 v1, #int 1 // #1
0015: if-eqz v0, 0025 // +0010
0017: iget v2, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.rearDoorOn:I // REF
0019: if-ne v2, v1, 001f // +0006
001b: const v2, #float 1.79467e+38 // #7f07041d
001e: goto 0022 // +0004
001f: const v2, #float 1.79467e+38 // #7f07041c
0022: invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatImageView;.setImageResource:(I)V // REF
0025: iget-object v0, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView; // REF
0027: if-eqz v0, 0037 // +0010
0029: iget v2, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.oilCapLockOn:I // REF
002b: if-ne v2, v1, 0031 // +0006
002d: const v2, #float 1.79466e+38 // #7f0703da
0030: goto 0034 // +0004
0031: const v2, #float 1.79466e+38 // #7f0703d9
0034: invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatImageView;.setImageResource:(I)V // REF
0037: iget-object v0, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivPedestrianBeep:Landroidx/appcompat/widget/AppCompatImageView; // REF
0039: if-eqz v0, 0049 // +0010
003b: iget v2, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.avasMode:I // REF
003d: if-nez v2, 0043 // +0006
003f: const v2, #float 1.79466e+38 // #7f0703e3
0042: goto 0046 // +0004
0043: const v2, #float 1.79466e+38 // #7f0703e4
0046: invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatImageView;.setImageResource:(I)V // REF
0049: iget-object v0, v3, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;.ivSeat:Landroidx/appcompat/widget/AppCompatImageView; // REF
004b: if-eqz v0, 005b // +0010
004d: sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
004f: if-eqz v2, 0055 // +0006
0051: const v1, #float 1.79467e+38 // #7f07040e
0054: goto 0058 // +0004
0055: const v1, #float 1.79467e+38 // #7f07040f
0058: invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;.setImageResource:(I)V // REF
005b: return-void
```
