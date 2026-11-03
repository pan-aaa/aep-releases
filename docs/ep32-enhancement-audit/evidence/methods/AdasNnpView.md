# Lcom/hozonauto/adas/view/AdasNnpView;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## initView(Landroid/content/Context;)V

```text
0000: sput-object v1, Lcom/hozonauto/adas/view/AdasNnpView;.sInstance:Lcom/hozonauto/adas/view/AdasNnpView; // REF
0002: sget v0, Lcom/hozonauto/adas/R$layout;.nav_lane_nnp_view:I // REF
0004: invoke-static {v2, v0, v1}, Landroid/widget/LinearLayout;.inflate:(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View; // REF
0007: move-result-object v2
0008: invoke-static {v2}, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;.bind:(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding; // REF
000b: move-result-object v2
000c: iput-object v2, v1, Lcom/hozonauto/adas/view/AdasNnpView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding; // REF
000e: const/4 v2, #int 1 // #1
000f: invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;.setOrientation:(I)V // REF
0012: return-void
```

## nnpOnState()V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0005: const-string v1, "nnpOnState mCurPilotStatus = " // REF
0007: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000a: iget v1, v4, Lcom/hozonauto/adas/view/AdasNnpView;.mCurPilotStatus:I // REF
000c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
000f: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0012: move-result-object v0
0013: const-string v1, "Intelli_NnpView" // REF
0015: invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0018: iget v0, v4, Lcom/hozonauto/adas/view/AdasNnpView;.mCurPilotStatus:I // REF
001a: if-eqz v0, 0036 // +001c
001c: invoke-virtual {v4}, Landroid/widget/LinearLayout;.getResources:()Landroid/content/res/Resources; // REF
001f: move-result-object v0
0020: sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
0022: const/4 v2, #int 0 // #0
0023: invoke-static {v3, v2}, Lcom/hozonauto/adas/view/AdasNnpView;.ssModeIcon:(II)I // REF
0026: move-result v1
0027: invoke-virtual {v0, v1}, Landroid/content/res/Resources;.getDrawable:(I)Landroid/graphics/drawable/Drawable; // REF
002a: move-result-object v0
002b: invoke-direct {v4, v0}, Lcom/hozonauto/adas/view/AdasNnpView;.nnpIconSetImage:(Landroid/graphics/drawable/Drawable;)V // REF
002e: const-string v1, "type_nnp" // REF
0030: const-string v2, "nnp_on" // REF
0032: const/4 v3, #int 1 // #1
0033: invoke-static {v1, v2, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
0036: return-void
```

## nnpStandbyState()V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0005: const-string v1, "nnpStandbyState mCurPilotStatus = " // REF
0007: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000a: iget v1, v5, Lcom/hozonauto/adas/view/AdasNnpView;.mCurPilotStatus:I // REF
000c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
000f: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0012: move-result-object v0
0013: const-string v1, "Intelli_NnpView" // REF
0015: invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0018: iget v0, v5, Lcom/hozonauto/adas/view/AdasNnpView;.mCurPilotStatus:I // REF
001a: const-string v1, "type_pilot" // REF
001c: const/4 v2, #int 1 // #1
001d: const/4 v3, #int 2 // #2
001e: if-ne v0, v3, 0033 // +0015
0020: invoke-virtual {v5}, Landroid/widget/LinearLayout;.getResources:()Landroid/content/res/Resources; // REF
0023: move-result-object v0
0024: sget v3, Lcom/hozonauto/adas/R$drawable;.adas_icon_pilot_active:I // REF
0026: invoke-virtual {v0, v3}, Landroid/content/res/Resources;.getDrawable:(I)Landroid/graphics/drawable/Drawable; // REF
0029: move-result-object v0
002a: invoke-direct {v5, v0}, Lcom/hozonauto/adas/view/AdasNnpView;.nnpIconSetImage:(Landroid/graphics/drawable/Drawable;)V // REF
002d: const-string v0, "pilot_on" // REF
002f: invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
0032: goto 0062 // +0030
0033: const/4 v3, #int 3 // #3
0034: if-ne v0, v3, 0049 // +0015
0036: invoke-virtual {v5}, Landroid/widget/LinearLayout;.getResources:()Landroid/content/res/Resources; // REF
0039: move-result-object v0
003a: sget v3, Lcom/hozonauto/adas/R$drawable;.adas_icon_pilot_suspend:I // REF
003c: invoke-virtual {v0, v3}, Landroid/content/res/Resources;.getDrawable:(I)Landroid/graphics/drawable/Drawable; // REF
003f: move-result-object v0
0040: invoke-direct {v5, v0}, Lcom/hozonauto/adas/view/AdasNnpView;.nnpIconSetImage:(Landroid/graphics/drawable/Drawable;)V // REF
0043: const-string v0, "pilot_stop" // REF
0045: invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
0048: goto 0062 // +001a
0049: invoke-virtual {v5}, Landroid/widget/LinearLayout;.getResources:()Landroid/content/res/Resources; // REF
004c: move-result-object v0
004d: sget v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
004f: const/4 v3, #int 1 // #1
0050: invoke-static {v4, v3}, Lcom/hozonauto/adas/view/AdasNnpView;.ssModeIcon:(II)I // REF
0053: move-result v1
0054: invoke-virtual {v0, v1}, Landroid/content/res/Resources;.getDrawable:(I)Landroid/graphics/drawable/Drawable; // REF
0057: move-result-object v0
0058: invoke-direct {v5, v0}, Lcom/hozonauto/adas/view/AdasNnpView;.nnpIconSetImage:(Landroid/graphics/drawable/Drawable;)V // REF
005b: const-string v0, "type_nnp" // REF
005d: const-string v1, "nnp_off" // REF
005f: invoke-static {v0, v1, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
0062: return-void
```

## nnpSuspendState()V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0005: const-string v1, "nnpSuspendState mCurPilotStatus = " // REF
0007: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000a: iget v1, v4, Lcom/hozonauto/adas/view/AdasNnpView;.mCurPilotStatus:I // REF
000c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
000f: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0012: move-result-object v0
0013: const-string v1, "Intelli_NnpView" // REF
0015: invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0018: iget v0, v4, Lcom/hozonauto/adas/view/AdasNnpView;.mCurPilotStatus:I // REF
001a: if-eqz v0, 0036 // +001c
001c: sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
001e: const/4 v2, #int 2 // #2
001f: invoke-static {v1, v2}, Lcom/hozonauto/adas/view/AdasNnpView;.ssModeIcon:(II)I // REF
0022: move-result v1
0023: invoke-virtual {v4}, Landroid/widget/LinearLayout;.getResources:()Landroid/content/res/Resources; // REF
0026: move-result-object v0
0027: invoke-virtual {v0, v1}, Landroid/content/res/Resources;.getDrawable:(I)Landroid/graphics/drawable/Drawable; // REF
002a: move-result-object v0
002b: invoke-direct {v4, v0}, Lcom/hozonauto/adas/view/AdasNnpView;.nnpIconSetImage:(Landroid/graphics/drawable/Drawable;)V // REF
002e: const/4 v0, #int 1 // #1
002f: const-string v1, "type_nnp" // REF
0031: const-string v2, "nnp_stop" // REF
0033: invoke-static {v1, v2, v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
0036: return-void
```

## setCurrentStatus(II)V

```text
0000: const/16 v0, #int 2000 // #7d0
0002: if-ne v2, v0, 0007 // +0005
0004: iput v3, v1, Lcom/hozonauto/adas/view/AdasNnpView;.mCurPilotStatus:I // REF
0006: goto 000f // +0009
0007: const/16 v0, #int 3000 // #bb8
0009: if-ne v2, v0, 000f // +0006
000b: iput v3, v1, Lcom/hozonauto/adas/view/AdasNnpView;.mCurNnpStatus:I // REF
000d: sput v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpState:I // REF
000f: return-void
```

## ssModeIcon(II)I

```text
0000: const/4 v0, #int 4 // #4
0001: rem-int v0, v2, v0
0003: if-eqz v3, 0038 // +0035
0005: const/4 v1, #int 1 // #1
0006: if-eq v3, v1, 0020 // +001a
0008: if-eqz v0, 001c // +0014
000a: const/4 v1, #int 1 // #1
000b: if-eq v0, v1, 0018 // +000d
000d: const/4 v1, #int 2 // #2
000e: if-eq v0, v1, 0014 // +0006
0010: const v0, #float 1.79474e+38 // #7f070570
0013: return v0
0014: const v0, #float 1.79474e+38 // #7f07056b
0017: return v0
0018: const v0, #float 1.79474e+38 // #7f070568
001b: return v0
001c: const v0, #float 1.7945e+38 // #7f0700bd
001f: return v0
0020: if-eqz v0, 0034 // +0014
0022: const/4 v1, #int 1 // #1
0023: if-eq v0, v1, 0030 // +000d
0025: const/4 v1, #int 2 // #2
0026: if-eq v0, v1, 002c // +0006
0028: const v0, #float 1.79474e+38 // #7f07056f
002b: return v0
002c: const v0, #float 1.79474e+38 // #7f07056a
002f: return v0
0030: const v0, #float 1.79474e+38 // #7f070567
0033: return v0
0034: const v0, #float 1.7945e+38 // #7f0700bc
0037: return v0
0038: if-eqz v0, 004c // +0014
003a: const/4 v1, #int 1 // #1
003b: if-eq v0, v1, 0048 // +000d
003d: const/4 v1, #int 2 // #2
003e: if-eq v0, v1, 0044 // +0006
0040: const v0, #float 1.79474e+38 // #7f07056e
0043: return v0
0044: const v0, #float 1.79474e+38 // #7f070569
0047: return v0
0048: const v0, #float 1.79474e+38 // #7f070566
004b: return v0
004c: const v0, #float 1.7945e+38 // #7f0700b9
004f: return v0
```

## ssRefresh()V

```text
0000: sget-object v0, Lcom/hozonauto/adas/view/AdasNnpView;.sInstance:Lcom/hozonauto/adas/view/AdasNnpView; // REF
0002: if-eqz v0, 0007 // +0005
0004: invoke-direct {v0}, Lcom/hozonauto/adas/view/AdasNnpView;.updateStateShow:()V // REF
0007: return-void
```
