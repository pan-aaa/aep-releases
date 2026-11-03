# Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## <init>()V

```text
0000: invoke-direct {v0}, Landroid/content/BroadcastReceiver;.<init>:()V // REF
0003: return-void
```

## onReceive(Landroid/content/Context;Landroid/content/Intent;)V

```text
0000: const-string v0, "cmd" // REF
0002: invoke-virtual {v5, v0}, Landroid/content/Intent;.getStringExtra:(Ljava/lang/String;)Ljava/lang/String; // REF
0005: move-result-object v0
0006: if-eqz v0, 008c // +0086
0008: const-string v1, "RoadTest" // REF
000a: invoke-static {v1, v0}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
000d: const-string v1, "swap" // REF
000f: invoke-virtual {v0, v1}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0012: move-result v1
0013: if-eqz v1, 0019 // +0006
0015: invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssApplySwap:()V // REF
0018: goto 008c // +0074
0019: const-string v1, "adas_off" // REF
001b: invoke-virtual {v0, v1}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
001e: move-result v1
001f: if-eqz v1, 002b // +000c
0021: const/4 v2, #int 0 // #0
0022: sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0024: invoke-static {v4, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssSaveState:(Landroid/content/Context;Z)V // REF
0027: invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssRefreshAdasIcons:()V // REF
002a: goto 008c // +0062
002b: const-string v1, "adas_on" // REF
002d: invoke-virtual {v0, v1}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0030: move-result v1
0031: if-eqz v1, 003d // +000c
0033: const/4 v2, #int 1 // #1
0034: sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0036: invoke-static {v4, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssSaveState:(Landroid/content/Context;Z)V // REF
0039: invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssRefreshAdasIcons:()V // REF
003c: goto 008c // +0050
003d: const-string v1, "lcc_off" // REF
003f: invoke-virtual {v0, v1}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0042: move-result v1
0043: if-eqz v1, 004c // +0009
0045: const/4 v2, #int 0 // #0
0046: sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
0048: invoke-static {v4, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssSaveLccBand:(Landroid/content/Context;Z)V // REF
004b: goto 008c // +0041
004c: const-string v1, "lcc_on" // REF
004e: invoke-virtual {v0, v1}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0051: move-result v1
0052: if-eqz v1, 005b // +0009
0054: const/4 v2, #int 1 // #1
0055: sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
0057: invoke-static {v4, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssSaveLccBand:(Landroid/content/Context;Z)V // REF
005a: goto 008c // +0032
005b: const-string v1, "srlog_off" // REF
005d: invoke-virtual {v0, v1}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0060: move-result v1
0061: if-eqz v1, 006e // +000d
0063: const/4 v2, #int 0 // #0
0064: sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sSrFileLogOn:Z // REF
0066: const-string v1, "RoadTest" // REF
0068: const-string v2, "SR file log OFF" // REF
006a: invoke-static {v1, v2}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
006d: goto 008c // +001f
006e: const-string v1, "srlog_on" // REF
0070: invoke-virtual {v0, v1}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0073: move-result v1
0074: if-eqz v1, 0081 // +000d
0076: const/4 v2, #int 1 // #1
0077: sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sSrFileLogOn:Z // REF
0079: const-string v1, "RoadTest" // REF
007b: const-string v2, "SR file log ON" // REF
007d: invoke-static {v1, v2}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
0080: goto 008c // +000c
0081: const-string v1, "naming_next" // REF
0083: invoke-virtual {v0, v1}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0086: move-result v1
0087: if-eqz v1, 008c // +0005
0089: invoke-static {v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssNextNamingMode:(Landroid/content/Context;)V // REF
008c: return-void
```

## ssApplySwap()V

```text
0000: sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.mActivity:Landroid/app/Activity; // REF
0002: if-eqz v0, 0026 // +0024
0004: sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sSwapSide:Z // REF
0006: if-eqz v1, 000c // +0006
0008: const/4 v2, #int 0 // #0
0009: sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sSwapSide:Z // REF
000b: goto 000f // +0004
000c: const/4 v2, #int 1 // #1
000d: sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sSwapSide:Z // REF
000f: new-instance v1, Landroid/content/Intent; // REF
0011: const-string v3, "hozon.intent.action.setBounds" // REF
0013: invoke-direct {v1, v3}, Landroid/content/Intent;.<init>:(Ljava/lang/String;)V // REF
0016: const-string v3, "level" // REF
0018: const/4 v4, #int 3 // #3
0019: invoke-virtual {v1, v3, v4}, Landroid/content/Intent;.putExtra:(Ljava/lang/String;I)Landroid/content/Intent; // REF
001c: invoke-virtual {v0, v1}, Landroid/content/Context;.sendBroadcast:(Landroid/content/Intent;)V // REF
001f: const-string v3, "RoadTest" // REF
0021: const-string v4, "swap -> hozon.intent.action.setBounds level=3" // REF
0023: invoke-static {v3, v4}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
0026: return-void
```

## ssInit(Landroid/app/Activity;)V

```text
0000: sput-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.mActivity:Landroid/app/Activity; // REF
0002: const/4 v0, #int -1 // #ff
0003: sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpState:I // REF
0005: const-string v0, "roadtest_sp" // REF
0007: const/4 v1, #int 0 // #0
0008: invoke-virtual {v3, v0, v1}, Landroid/content/Context;.getSharedPreferences:(Ljava/lang/String;I)Landroid/content/SharedPreferences; // REF
000b: move-result-object v0
000c: const-string v1, "adas_always_on" // REF
000e: const/4 v2, #int 1 // #1
000f: invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;.getBoolean:(Ljava/lang/String;Z)Z // REF
0012: move-result v1
0013: sput-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0015: const-string v1, "naming_mode" // REF
0017: const/4 v2, #int 0 // #0
0018: invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;.getInt:(Ljava/lang/String;I)I // REF
001b: move-result v1
001c: sput v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
001e: const-string v1, "lcc_band" // REF
0020: const/4 v2, #int 0 // #0
0021: invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;.getBoolean:(Ljava/lang/String;Z)Z // REF
0024: move-result v1
0025: sput-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
0027: const-string v1, "nnp_icon_on" // REF
0029: const/4 v2, #int 0 // #0
002a: invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;.getBoolean:(Ljava/lang/String;Z)Z // REF
002d: move-result v1
002e: sput-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpIconOn:Z // REF
0030: new-instance v0, Ljava/lang/StringBuilder; // REF
0032: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0035: const-string v2, "RoadTestSw lcc_band=" // REF
0037: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
003a: sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
003c: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
003f: const-string v2, " nnp_icon=" // REF
0041: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0044: sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpIconOn:Z // REF
0046: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0049: const-string v2, " swapSide=" // REF
004b: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
004e: sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sSwapSide:Z // REF
0050: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0053: const-string v2, " nnpState=" // REF
0055: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0058: sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpState:I // REF
005a: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
005d: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0060: move-result-object v2
0061: const-string v1, "RoadTestSw" // REF
0063: invoke-static {v1, v2}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
0066: new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver; // REF
0068: invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.<init>:()V // REF
006b: new-instance v1, Landroid/content/IntentFilter; // REF
006d: invoke-direct {v1}, Landroid/content/IntentFilter;.<init>:()V // REF
0070: const-string v2, "com.hozonauto.multiwindow.ROADTEST" // REF
0072: invoke-virtual {v1, v2}, Landroid/content/IntentFilter;.addAction:(Ljava/lang/String;)V // REF
0075: invoke-virtual {v3, v0, v1}, Landroid/content/Context;.registerReceiver:(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent; // REF
0078: return-void
```

## ssModeCount()I

```text
0000: const/4 v0, #int 4 // #4
0001: return v0
```

## ssModeName(I)Ljava/lang/String;

```text
0000: const/4 v0, #int 4 // #4
0001: rem-int v0, v3, v0
0003: if-eqz v0, 0014 // +0011
0005: const/4 v1, #int 1 // #1
0006: if-ne v0, v1, 000b // +0005
0008: const-string v2, "NCA" // REF
000a: return-object v2
000b: const/4 v1, #int 2 // #2
000c: if-ne v0, v1, 0011 // +0005
000e: const-string v2, "NOA" // REF
0010: return-object v2
0011: const-string v2, "MMP" // REF
0013: return-object v2
0014: const-string v2, "NNP" // REF
0016: return-object v2
```

## ssNextNamingMode(Landroid/content/Context;)V

```text
0000: sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
0002: add-int/lit8 v0, v0, #int 1 // #01
0004: invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssModeCount:()I // REF
0007: move-result v1
0008: rem-int v0, v0, v1
000a: sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
000c: if-eqz v3, 0011 // +0005
000e: invoke-static {v3, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssSaveNamingMode:(Landroid/content/Context;I)V // REF
0011: invoke-static {}, Lcom/hozonauto/adas/view/AdasNnpView;.ssRefresh:()V // REF
0014: const-string v1, "RoadTest" // REF
0016: new-instance v2, Ljava/lang/StringBuilder; // REF
0018: invoke-direct {v2}, Ljava/lang/StringBuilder;.<init>:()V // REF
001b: const-string v0, "naming mode -> " // REF
001d: invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0020: sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
0022: invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0025: invoke-virtual {v2}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0028: move-result-object v0
0029: invoke-static {v1, v0}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
002c: return-void
```

## ssRefreshAdasIcons()V

```text
0000: sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0002: invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;.getInstance:()Lcom/hozonauto/adas/IntelligenceDrivingManager; // REF
0005: move-result-object v0
0006: invoke-virtual {v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;.mapFullScreenOperation:(Z)V // REF
0009: if-nez v1, 0036 // +002d
000b: invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.getInstance:()Lcom/hozonauto/systemuilib/manager/SystemUILibManager; // REF
000e: move-result-object v0
000f: const/4 v1, #int 0 // #0
0010: const-string v2, "type_acc" // REF
0012: invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setVisible:(Ljava/lang/String;Z)V // REF
0015: const-string v2, "type_accarrow" // REF
0017: invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setVisible:(Ljava/lang/String;Z)V // REF
001a: const-string v2, "type_speedlimit" // REF
001c: invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setVisible:(Ljava/lang/String;Z)V // REF
001f: const-string v2, "type_cc" // REF
0021: invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setVisible:(Ljava/lang/String;Z)V // REF
0024: const-string v2, "type_pilot" // REF
0026: invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setVisible:(Ljava/lang/String;Z)V // REF
0029: const-string v2, "type_nnp" // REF
002b: invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setVisible:(Ljava/lang/String;Z)V // REF
002e: const-string v2, "type_adas" // REF
0030: invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setVisible:(Ljava/lang/String;Z)V // REF
0033: invoke-virtual {v0, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setAdasContainerVisible:(Z)V // REF
0036: return-void
```

## ssSaveLccBand(Landroid/content/Context;Z)V

```text
0000: const-string v0, "roadtest_sp" // REF
0002: const/4 v1, #int 0 // #0
0003: invoke-virtual {v3, v0, v1}, Landroid/content/Context;.getSharedPreferences:(Ljava/lang/String;I)Landroid/content/SharedPreferences; // REF
0006: move-result-object v0
0007: invoke-interface {v0}, Landroid/content/SharedPreferences;.edit:()Landroid/content/SharedPreferences$Editor; // REF
000a: move-result-object v0
000b: const-string v1, "lcc_band" // REF
000d: invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;.putBoolean:(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor; // REF
0010: move-result-object v0
0011: invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;.apply:()V // REF
0014: return-void
```

## ssSaveNamingMode(Landroid/content/Context;I)V

```text
0000: const-string v0, "roadtest_sp" // REF
0002: const/4 v1, #int 0 // #0
0003: invoke-virtual {v3, v0, v1}, Landroid/content/Context;.getSharedPreferences:(Ljava/lang/String;I)Landroid/content/SharedPreferences; // REF
0006: move-result-object v0
0007: invoke-interface {v0}, Landroid/content/SharedPreferences;.edit:()Landroid/content/SharedPreferences$Editor; // REF
000a: move-result-object v0
000b: const-string v1, "naming_mode" // REF
000d: invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;.putInt:(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor; // REF
0010: move-result-object v0
0011: invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;.apply:()V // REF
0014: return-void
```

## ssSaveNnpIcon(Landroid/content/Context;Z)V

```text
0000: const-string v0, "roadtest_sp" // REF
0002: const/4 v1, #int 0 // #0
0003: invoke-virtual {v3, v0, v1}, Landroid/content/Context;.getSharedPreferences:(Ljava/lang/String;I)Landroid/content/SharedPreferences; // REF
0006: move-result-object v0
0007: invoke-interface {v0}, Landroid/content/SharedPreferences;.edit:()Landroid/content/SharedPreferences$Editor; // REF
000a: move-result-object v0
000b: const-string v1, "nnp_icon_on" // REF
000d: invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;.putBoolean:(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor; // REF
0010: move-result-object v0
0011: invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;.apply:()V // REF
0014: return-void
```

## ssSaveState(Landroid/content/Context;Z)V

```text
0000: const-string v0, "roadtest_sp" // REF
0002: const/4 v1, #int 0 // #0
0003: invoke-virtual {v3, v0, v1}, Landroid/content/Context;.getSharedPreferences:(Ljava/lang/String;I)Landroid/content/SharedPreferences; // REF
0006: move-result-object v0
0007: invoke-interface {v0}, Landroid/content/SharedPreferences;.edit:()Landroid/content/SharedPreferences$Editor; // REF
000a: move-result-object v0
000b: const-string v1, "adas_always_on" // REF
000d: invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;.putBoolean:(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor; // REF
0010: move-result-object v0
0011: invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;.apply:()V // REF
0014: return-void
```
