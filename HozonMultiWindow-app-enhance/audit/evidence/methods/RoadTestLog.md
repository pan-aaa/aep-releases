# Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## <clinit>()V

```text
0000: return-void
```

## <init>()V

```text
0000: invoke-direct {v0}, Ljava/lang/Object;.<init>:()V // REF
0003: return-void
```

## ssLog(Ljava/lang/String;Ljava/lang/String;)V

```text
0000: const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog; // REF
0002: monitor-enter v0
0003: new-instance v1, Ljava/io/File; // REF
0005: const-string v2, "/sdcard/Download/Mutwindown" // REF
0007: invoke-direct {v1, v2}, Ljava/io/File;.<init>:(Ljava/lang/String;)V // REF
000a: invoke-virtual {v1}, Ljava/io/File;.isDirectory:()Z // REF
000d: move-result v2
000e: if-nez v2, 0018 // +000a
0010: invoke-virtual {v1}, Ljava/io/File;.mkdirs:()Z // REF
0013: move-result v2
0014: if-nez v2, 0018 // +0004
0016: monitor-exit v0
0017: return-void
0018: invoke-virtual {v1}, Ljava/io/File;.listFiles:()[Ljava/io/File; // REF
001b: move-result-object v2
001c: const/4 v3, #int 0 // #0
001d: if-eqz v2, 0041 // +0024
001f: const/4 v4, #int 0 // #0
0020: array-length v5, v2
0021: if-ge v4, v5, 0041 // +0020
0023: aget-object v5, v2, v4
0025: invoke-virtual {v5}, Ljava/io/File;.getName:()Ljava/lang/String; // REF
0028: move-result-object v5
0029: const-string v6, "mutwindown_1.log" // REF
002b: invoke-virtual {v6, v5}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
002e: move-result v6
002f: if-nez v6, 003e // +000f
0031: const-string v6, "mutwindown_2.log" // REF
0033: invoke-virtual {v6, v5}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0036: move-result v5
0037: if-nez v5, 003e // +0007
0039: aget-object v5, v2, v4
003b: invoke-virtual {v5}, Ljava/io/File;.delete:()Z // REF
003e: add-int/lit8 v4, v4, #int 1 // #01
0040: goto 0020 // -0020
0041: new-instance v2, Ljava/io/File; // REF
0043: const-string v4, "mutwindown_1.log" // REF
0045: invoke-direct {v2, v1, v4}, Ljava/io/File;.<init>:(Ljava/io/File;Ljava/lang/String;)V // REF
0048: new-instance v4, Ljava/io/File; // REF
004a: const-string v5, "mutwindown_2.log" // REF
004c: invoke-direct {v4, v1, v5}, Ljava/io/File;.<init>:(Ljava/io/File;Ljava/lang/String;)V // REF
004f: invoke-virtual {v2}, Ljava/io/File;.length:()J // REF
0052: move-result-wide v5
0053: const-wide/32 v7, #float 1.4013e-38 // #00989680
0056: cmp-long v1, v5, v7
0058: if-gez v1, 005b // +0003
005a: goto 0072 // +0018
005b: invoke-virtual {v4}, Ljava/io/File;.length:()J // REF
005e: move-result-wide v5
005f: cmp-long v1, v5, v7
0061: if-gez v1, 0064 // +0003
0063: goto 0071 // +000e
0064: invoke-virtual {v2}, Ljava/io/File;.lastModified:()J // REF
0067: move-result-wide v5
0068: invoke-virtual {v4}, Ljava/io/File;.lastModified:()J // REF
006b: move-result-wide v7
006c: cmp-long v1, v5, v7
006e: if-gtz v1, 0071 // +0003
0070: goto 0072 // +0002
0071: move-object v2, v4
0072: invoke-virtual {v2}, Ljava/io/File;.length:()J // REF
0075: move-result-wide v4
0076: const-wide/16 v6, #int 0 // #0
0078: const/4 v1, #int 1 // #1
0079: cmp-long v8, v4, v6
007b: if-nez v8, 007e // +0003
007d: const/4 v3, #int 1 // #1
007e: new-instance v4, Ljava/io/FileWriter; // REF
0080: invoke-direct {v4, v2, v1}, Ljava/io/FileWriter;.<init>:(Ljava/io/File;Z)V // REF
0083: if-eqz v3, 008a // +0007
0085: const-string v1, "# Mutwindown rolling log v1 | rotation=2 files | max_bytes=10000000 | line=timestamp | tag | params | output\n" // REF
0087: invoke-virtual {v4, v1}, Ljava/io/FileWriter;.write:(Ljava/lang/String;)V // REF
008a: new-instance v1, Ljava/text/SimpleDateFormat; // REF
008c: const-string v2, "yyyy-MM-dd HH:mm:ss.SSS" // REF
008e: sget-object v3, Ljava/util/Locale;.US:Ljava/util/Locale; // REF
0090: invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;.<init>:(Ljava/lang/String;Ljava/util/Locale;)V // REF
0093: new-instance v2, Ljava/util/Date; // REF
0095: invoke-direct {v2}, Ljava/util/Date;.<init>:()V // REF
0098: invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;.format:(Ljava/util/Date;)Ljava/lang/String; // REF
009b: move-result-object v1
009c: new-instance v2, Ljava/lang/StringBuilder; // REF
009e: invoke-direct {v2}, Ljava/lang/StringBuilder;.<init>:()V // REF
00a1: invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00a4: const-string v1, " | " // REF
00a6: invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00a9: invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00ac: const-string v9, " | " // REF
00ae: invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00b1: invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00b4: const-string v9, "\n" // REF
00b6: invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00b9: invoke-virtual {v2}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
00bc: move-result-object v9
00bd: invoke-virtual {v4, v9}, Ljava/io/FileWriter;.write:(Ljava/lang/String;)V // REF
00c0: invoke-virtual {v4}, Ljava/io/FileWriter;.close:()V // REF
00c3: monitor-exit v0
00c4: return-void
```

## ssLogBroadcast(Ljava/lang/String;)V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: const-string v1, "cmd=" // REF
0004: invoke-direct {v0, v1}, Ljava/lang/StringBuilder;.<init>:(Ljava/lang/String;)V // REF
0007: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000a: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
000d: move-result-object v2
000e: const-string v0, "bc" // REF
0010: invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
0013: return-void
```

## ssLogGate(Ljava/lang/String;)V

```text
0000: const-string v0, "pilot=" // REF
0002: if-nez v8, 0006 // +0004
0004: goto/16 0090 // +008c
0006: sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sGateCnt:I // REF
0008: const/4 v2, #int 1 // #1
0009: add-int/2addr v1, v2
000a: sput v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sGateCnt:I // REF
000c: invoke-virtual {v8}, Ljava/lang/String;.hashCode:()I // REF
000f: move-result v1
0010: sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sGateLastVal:I // REF
0012: const/4 v4, #int 0 // #0
0013: if-ne v1, v3, 001c // +0009
0015: sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sGateFirst:Z // REF
0017: if-eqz v3, 001a // +0003
0019: goto 001c // +0003
001a: const/4 v3, #int 0 // #0
001b: goto 001d // +0002
001c: const/4 v3, #int 1 // #1
001d: sget v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sGateCnt:I // REF
001f: rem-int/lit8 v5, v5, #int 20 // #14
0021: if-ne v5, v2, 0024 // +0003
0023: goto 0025 // +0002
0024: const/4 v2, #int 0 // #0
0025: if-nez v3, 002a // +0005
0027: if-nez v2, 002a // +0003
0029: goto 0090 // +0067
002a: sput-boolean v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sGateFirst:Z // REF
002c: sput v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sGateLastVal:I // REF
002e: sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpState:I // REF
0030: sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sPilotState:I // REF
0032: sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
0034: sget-boolean v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpIconOn:Z // REF
0036: const/4 v5, #int 2 // #2
0037: if-ne v1, v5, 003c // +0005
0039: const-string v5, "r1" // REF
003b: goto 0057 // +001c
003c: if-ne v2, v5, 0043 // +0007
003e: if-eqz v3, 0043 // +0005
0040: const-string v5, "r2" // REF
0042: goto 0057 // +0015
0043: const/4 v5, #int 4 // #4
0044: if-ne v1, v5, 004b // +0007
0046: if-eqz v4, 004b // +0005
0048: const-string v5, "r3" // REF
004a: goto 0057 // +000d
004b: const/4 v5, #int 3 // #3
004c: if-ne v2, v5, 0055 // +0009
004e: if-eqz v3, 0055 // +0007
0050: if-eqz v4, 0055 // +0005
0052: const-string v5, "r4" // REF
0054: goto 0057 // +0003
0055: const-string v5, "none" // REF
0057: const-string v6, "gate" // REF
0059: new-instance v7, Ljava/lang/StringBuilder; // REF
005b: invoke-direct {v7, v0}, Ljava/lang/StringBuilder;.<init>:(Ljava/lang/String;)V // REF
005e: invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0061: const-string v0, " lcc=" // REF
0063: invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0066: invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0069: const-string v0, " nnp=" // REF
006b: invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
006e: invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0071: const-string v0, " nnpIcon=" // REF
0073: invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0076: invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0079: const-string v0, " -> " // REF
007b: invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
007e: invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0081: const-string v0, " override=" // REF
0083: invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0086: invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0089: invoke-virtual {v7}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
008c: move-result-object v8
008d: invoke-static {v6, v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
0090: return-void
```

## ssLogIcons(Z)V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: const-string v1, "adasAlwaysOn=" // REF
0004: invoke-direct {v0, v1}, Ljava/lang/StringBuilder;.<init>:(Ljava/lang/String;)V // REF
0007: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
000a: const-string v1, " hide7types=" // REF
000c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000f: xor-int/lit8 v1, v2, #int 1 // #01
0011: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0014: const-string v1, " container=" // REF
0016: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0019: xor-int/lit8 v2, v2, #int 1 // #01
001b: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
001e: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0021: move-result-object v2
0022: const-string v0, "icons" // REF
0024: invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
0027: return-void
```

## ssLogNaming(I)V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: const-string v1, "mode=" // REF
0004: invoke-direct {v0, v1}, Ljava/lang/StringBuilder;.<init>:(Ljava/lang/String;)V // REF
0007: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
000a: const-string v1, " name=" // REF
000c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000f: invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssModeName:(I)Ljava/lang/String; // REF
0012: move-result-object v2
0013: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0016: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0019: move-result-object v2
001a: const-string v0, "naming" // REF
001c: invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
001f: return-void
```

## ssLogSR(Ljava/lang/String;J)V

```text
0000: const-string v0, "path=" // REF
0002: const-string v1, "volume path=" // REF
0004: if-nez v6, 0007 // +0003
0006: goto 0056 // +0050
0007: sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sSrCnt:I // REF
0009: const/4 v3, #int 1 // #1
000a: add-int/2addr v2, v3
000b: sput v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sSrCnt:I // REF
000d: sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sSrLastPath:Ljava/lang/String; // REF
000f: invoke-virtual {v6, v2}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0012: move-result v2
0013: const-string v4, " bytes=" // REF
0015: const-string v5, "srfile" // REF
0017: if-nez v2, 0031 // +001a
0019: sput-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sSrLastPath:Ljava/lang/String; // REF
001b: new-instance v0, Ljava/lang/StringBuilder; // REF
001d: invoke-direct {v0, v1}, Ljava/lang/StringBuilder;.<init>:(Ljava/lang/String;)V // REF
0020: invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0023: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0026: invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;.append:(J)Ljava/lang/StringBuilder; // REF
0029: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
002c: move-result-object v6
002d: invoke-static {v5, v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
0030: return-void
0031: sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.sSrCnt:I // REF
0033: rem-int/lit8 v1, v1, #int 20 // #14
0035: if-ne v1, v3, 0056 // +0021
0037: new-instance v1, Ljava/lang/StringBuilder; // REF
0039: invoke-direct {v1, v0}, Ljava/lang/StringBuilder;.<init>:(Ljava/lang/String;)V // REF
003c: invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
003f: invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0042: invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;.append:(J)Ljava/lang/StringBuilder; // REF
0045: const-string v6, " gate=" // REF
0047: invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
004a: sget-boolean v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sSrFileLogOn:Z // REF
004c: invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
004f: invoke-virtual {v1}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0052: move-result-object v6
0053: invoke-static {v5, v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
0056: return-void
```

## ssLogSwap(Z)V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: const-string v1, "side=" // REF
0004: invoke-direct {v0, v1}, Ljava/lang/StringBuilder;.<init>:(Ljava/lang/String;)V // REF
0007: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
000a: const-string v2, " action=hozon.intent.action.setBounds level=3" // REF
000c: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000f: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0012: move-result-object v2
0013: const-string v0, "swap" // REF
0015: invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
0018: return-void
```

## ssLogSwitch(Ljava/lang/String;Z)V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0005: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0008: const-string v1, "=" // REF
000a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000d: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0010: const-string v1, " sp=applied" // REF
0012: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0015: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0018: move-result-object v1
0019: const-string v2, "switch" // REF
001b: invoke-static {v2, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
001e: return-void
```

## ssLogSwitchInt(Ljava/lang/String;I)V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0005: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0008: const-string v1, "=" // REF
000a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000d: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0010: const-string v1, " sp=applied" // REF
0012: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0015: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0018: move-result-object v1
0019: const-string v2, "switch" // REF
001b: invoke-static {v2, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
001e: return-void
```
