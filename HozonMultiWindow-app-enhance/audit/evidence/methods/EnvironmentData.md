# Lcom/hozonauto/sr/unity/data/EnvironmentData;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## computeBandC0AndStore()V

```text
0000: const/4 v5, #int -1 // #ff
0001: const/4 v7, #int -1 // #ff
0002: const/4 v4, #int 0 // #0
0003: const/4 v6, #int 0 // #0
0004: const v13, #float 4 // #40800000
0007: iget-object v0, v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC0:[F // REF
0009: iget-object v1, v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneState:[B // REF
000b: if-eqz v0, 0051 // +0046
000d: if-eqz v1, 0051 // +0044
000f: array-length v2, v0
0010: if-lez v2, 0051 // +0041
0012: const/4 v3, #int 0 // #0
0013: if-ge v3, v2, 0040 // +002d
0015: aget-byte v9, v1, v3
0017: const/4 v12, #int 1 // #1
0018: if-ne v9, v12, 003d // +0025
001a: aget v8, v0, v3
001c: cmpl-float v12, v8, v13
001e: if-lez v12, 0021 // +0003
0020: goto 003d // +001d
0021: neg-float v11, v13
0022: cmpl-float v12, v8, v11
0024: if-gez v12, 0027 // +0003
0026: goto 003d // +0017
0027: const/4 v10, #int 0 // #0
0028: cmpl-float v12, v8, v10
002a: if-lez v12, 0035 // +000b
002c: if-ltz v7, 0032 // +0006
002e: cmpl-float v12, v8, v6
0030: if-gez v12, 003d // +000d
0032: move v6, v8
0033: move v7, v3
0034: goto 003d // +0009
0035: if-ltz v5, 003b // +0006
0037: cmpl-float v12, v8, v4
0039: if-lez v12, 003d // +0004
003b: move v4, v8
003c: move v5, v3
003d: add-int/lit8 v3, v3, #int 1 // #01
003f: goto 0013 // -002c
0040: if-ltz v5, 0045 // +0005
0042: if-ltz v7, 0049 // +0007
0044: goto 004a // +0006
0045: if-ltz v7, 0051 // +000c
0047: move v4, v6
0048: goto 0051 // +0009
0049: goto 0051 // +0008
004a: add-float v4, v4, v6
004c: const v11, #float 0.5 // #3f000000
004f: mul-float v4, v4, v11
0051: sput v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC0:F // REF
0053: invoke-direct {v14, v5, v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.computeBandC123AndStore:(II)V // REF
0056: return-void
```

## computeBandC123AndStore(II)V

```text
0000: const/4 v0, #int 0 // #0
0001: int-to-float v0, v0
0002: const/4 v1, #int 0 // #0
0003: int-to-float v1, v1
0004: const/4 v2, #int 0 // #0
0005: int-to-float v2, v2
0006: iget-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC1:[F // REF
0008: iget-object v4, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC2:[F // REF
000a: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC3:[F // REF
000c: if-eqz v3, 003a // +002e
000e: if-eqz v4, 003a // +002c
0010: if-eqz v5, 003a // +002a
0012: if-ltz v9, 001a // +0008
0014: aget v0, v3, v9
0016: aget v1, v4, v9
0018: aget v2, v5, v9
001a: if-ltz v10, 003a // +0020
001c: if-ltz v9, 0034 // +0018
001e: aget v6, v3, v10
0020: add-float v0, v0, v6
0022: const v7, #float 0.5 // #3f000000
0025: mul-float v0, v0, v7
0027: aget v6, v4, v10
0029: add-float v1, v1, v6
002b: mul-float v1, v1, v7
002d: aget v6, v5, v10
002f: add-float v2, v2, v6
0031: mul-float v2, v2, v7
0033: goto 003a // +0007
0034: aget v0, v3, v10
0036: aget v1, v4, v10
0038: aget v2, v5, v10
003a: sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC1:F // REF
003c: sput v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC2:F // REF
003e: sput v2, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC3:F // REF
0040: return-void
```

## debugSRD()V

```text
0000: sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDbgCnt:I // REF
0002: add-int/lit8 v0, v0, #int 1 // #01
0004: sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDbgCnt:I // REF
0006: rem-int/lit8 v0, v0, #int 20 // #14
0008: if-nez v0, 00a4 // +009c
000a: sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiN:I // REF
000c: if-lez v0, 00a4 // +0098
000e: add-int/lit8 v1, v0, #int -1 // #ff
0010: new-instance v2, Ljava/lang/StringBuilder; // REF
0012: invoke-direct {v2}, Ljava/lang/StringBuilder;.<init>:()V // REF
0015: const-string v5, "SRD DiN=" // REF
0017: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
001a: invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
001d: sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiX:[F // REF
001f: const/4 v6, #int 0 // #0
0020: aget v4, v3, v6
0022: const-string v5, " DiX0=" // REF
0024: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0027: invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
002a: aget v4, v3, v1
002c: const-string v5, " DiXe=" // REF
002e: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0031: invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0034: sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiY:[F // REF
0036: const/4 v6, #int 0 // #0
0037: aget v4, v3, v6
0039: const-string v5, " DiY0=" // REF
003b: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
003e: invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0041: aget v4, v3, v1
0043: const-string v5, " DiYe=" // REF
0045: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0048: invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
004b: sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sLaneC0:F // REF
004d: const-string v5, " C0=" // REF
004f: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0052: invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0055: iget-object v3, v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
0057: array-length v0, v3
0058: add-int/lit8 v0, v0, #int -1 // #ff
005a: aget v4, v3, v0
005c: const-string v5, " BnXe=" // REF
005e: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0061: invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0064: iget-object v3, v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_y:[F // REF
0066: array-length v0, v3
0067: add-int/lit8 v0, v0, #int -1 // #ff
0069: aget v4, v3, v0
006b: const-string v5, " BnYe=" // REF
006d: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0070: invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0073: sget v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sPilotState:I // REF
0075: const-string v5, " P=" // REF
0077: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
007a: invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
007d: sget v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpState:I // REF
007f: const-string v5, " N=" // REF
0081: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0084: invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0087: sget-boolean v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
0089: const-string v5, " L4=" // REF
008b: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
008e: invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0091: sget-boolean v10, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpIconOn:Z // REF
0093: const-string v5, " N2=" // REF
0095: invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0098: invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
009b: invoke-virtual {v2}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
009e: move-result-object v2
009f: const-string v5, "SRD" // REF
00a1: invoke-static {v5, v2}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
00a4: return-void
```

## interpDiY(F)F

```text
0000: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiN:I // REF
0002: const/4 v2, #int 2 // #2
0003: if-lt v1, v2, 003a // +0037
0005: sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiX:[F // REF
0007: sget-object v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiY:[F // REF
0009: const/4 v2, #int 0 // #0
000a: aget v6, v3, v2
000c: cmpl-float v7, v9, v6
000e: if-ltz v7, 0032 // +0024
0010: add-int/lit8 v5, v2, #int 1 // #01
0012: if-ge v5, v1, 0035 // +0023
0014: aget v6, v3, v5
0016: cmpl-float v7, v9, v6
0018: if-gtz v7, 002f // +0017
001a: aget v6, v3, v2
001c: aget v7, v3, v5
001e: aget v8, v4, v2
0020: aget v0, v4, v5
0022: sub-float v7, v7, v6
0024: sub-float v6, v9, v6
0026: div-float v6, v6, v7
0028: sub-float v0, v0, v8
002a: mul-float v6, v6, v0
002c: add-float v0, v6, v8
002e: return v0
002f: add-int/lit8 v2, v2, #int 1 // #01
0031: goto 0010 // -0021
0032: aget v0, v4, v2
0034: return v0
0035: add-int/lit8 v1, v1, #int -1 // #ff
0037: aget v0, v4, v1
0039: return v0
003a: const/high16 v0, #int 0 // #0
003c: return v0
```

## logSRFull()V

```text
0000: invoke-static {}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sResolveLogPath:()Ljava/lang/String; // REF
0003: move-result-object v0
0004: new-instance v1, Ljava/io/File; // REF
0006: invoke-direct {v1, v0}, Ljava/io/File;.<init>:(Ljava/lang/String;)V // REF
0009: new-instance v7, Ljava/io/FileOutputStream; // REF
000b: const/4 v8, #int 1 // #1
000c: invoke-direct {v7, v1, v8}, Ljava/io/FileOutputStream;.<init>:(Ljava/io/File;Z)V // REF
000f: new-instance v9, Ljava/io/PrintWriter; // REF
0011: invoke-direct {v9, v7}, Ljava/io/PrintWriter;.<init>:(Ljava/io/OutputStream;)V // REF
0014: new-instance v0, Ljava/lang/StringBuilder; // REF
0016: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0019: const-string v1, "SRFULL ts=" // REF
001b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
001e: invoke-static {}, Ljava/lang/System;.currentTimeMillis:()J // REF
0021: move-result-wide v13
0022: invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;.append:(J)Ljava/lang/StringBuilder; // REF
0025: const-string v1, " sob=" // REF
0027: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
002a: sget-boolean v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobHit:Z // REF
002c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
002f: const-string v1, " bC0=" // REF
0031: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0034: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC0:F // REF
0036: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0039: const-string v1, " bC1=" // REF
003b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
003e: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC1:F // REF
0040: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0043: const-string v1, " bC2=" // REF
0045: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0048: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC2:F // REF
004a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
004d: const-string v1, " bC3=" // REF
004f: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0052: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC3:F // REF
0054: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0057: const-string v1, " laneC0=" // REF
0059: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
005c: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sLaneC0:F // REF
005e: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0061: const-string v1, " diN=" // REF
0063: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0066: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiN:I // REF
0068: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
006b: const-string v1, " gLo=" // REF
006d: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0070: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridLo:I // REF
0072: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0075: const-string v1, " gHi=" // REF
0077: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
007a: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridHi:I // REF
007c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
007f: const-string v1, " sobXE=" // REF
0081: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0084: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobXE:F // REF
0086: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0089: const-string v1, " sobZE=" // REF
008b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
008e: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobZE:F // REF
0090: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0093: const-string v1, " avoidZE=" // REF
0095: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0098: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAvoidZE:F // REF
009a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
009d: const-string v1, "\n" // REF
009f: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00a2: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
00a5: move-result-object v12
00a6: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
00a9: const-string v1, "LANE " // REF
00ab: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00ae: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneState:[B // REF
00b0: array-length v3, v2
00b1: const/4 v5, #int 0 // #0
00b2: if-ge v5, v3, 00c1 // +000f
00b4: aget-byte v4, v2, v5
00b6: const-string v1, "," // REF
00b8: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00bb: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
00be: add-int/lit8 v5, v5, #int 1 // #01
00c0: goto 00b2 // -000e
00c1: const-string v1, ";" // REF
00c3: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00c6: const-string v1, "\n" // REF
00c8: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00cb: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
00ce: move-result-object v12
00cf: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
00d2: const-string v1, "LANE " // REF
00d4: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00d7: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneColor:[B // REF
00d9: array-length v3, v2
00da: const/4 v5, #int 0 // #0
00db: if-ge v5, v3, 00ea // +000f
00dd: aget-byte v4, v2, v5
00df: const-string v1, "," // REF
00e1: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00e4: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
00e7: add-int/lit8 v5, v5, #int 1 // #01
00e9: goto 00db // -000e
00ea: const-string v1, ";" // REF
00ec: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00ef: const-string v1, "\n" // REF
00f1: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00f4: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
00f7: move-result-object v12
00f8: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
00fb: const-string v1, "LANE " // REF
00fd: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0100: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneType:[B // REF
0102: array-length v3, v2
0103: const/4 v5, #int 0 // #0
0104: if-ge v5, v3, 0113 // +000f
0106: aget-byte v4, v2, v5
0108: const-string v1, "," // REF
010a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
010d: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0110: add-int/lit8 v5, v5, #int 1 // #01
0112: goto 0104 // -000e
0113: const-string v1, ";" // REF
0115: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0118: const-string v1, "\n" // REF
011a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
011d: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0120: move-result-object v12
0121: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0124: const-string v1, "LANE " // REF
0126: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0129: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneID:[B // REF
012b: array-length v3, v2
012c: const/4 v5, #int 0 // #0
012d: if-ge v5, v3, 013c // +000f
012f: aget-byte v4, v2, v5
0131: const-string v1, "," // REF
0133: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0136: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0139: add-int/lit8 v5, v5, #int 1 // #01
013b: goto 012d // -000e
013c: const-string v1, ";" // REF
013e: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0141: const-string v1, "\n" // REF
0143: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0146: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0149: move-result-object v12
014a: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
014d: const-string v1, "LANE " // REF
014f: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0152: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC0:[F // REF
0154: array-length v3, v2
0155: const/4 v5, #int 0 // #0
0156: if-ge v5, v3, 0165 // +000f
0158: aget v4, v2, v5
015a: const-string v1, "," // REF
015c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
015f: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0162: add-int/lit8 v5, v5, #int 1 // #01
0164: goto 0156 // -000e
0165: const-string v1, ";" // REF
0167: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
016a: const-string v1, "\n" // REF
016c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
016f: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0172: move-result-object v12
0173: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0176: const-string v1, "LANE " // REF
0178: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
017b: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC1:[F // REF
017d: array-length v3, v2
017e: const/4 v5, #int 0 // #0
017f: if-ge v5, v3, 018e // +000f
0181: aget v4, v2, v5
0183: const-string v1, "," // REF
0185: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0188: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
018b: add-int/lit8 v5, v5, #int 1 // #01
018d: goto 017f // -000e
018e: const-string v1, ";" // REF
0190: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0193: const-string v1, "\n" // REF
0195: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0198: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
019b: move-result-object v12
019c: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
019f: const-string v1, "LANE " // REF
01a1: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01a4: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC2:[F // REF
01a6: array-length v3, v2
01a7: const/4 v5, #int 0 // #0
01a8: if-ge v5, v3, 01b7 // +000f
01aa: aget v4, v2, v5
01ac: const-string v1, "," // REF
01ae: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01b1: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
01b4: add-int/lit8 v5, v5, #int 1 // #01
01b6: goto 01a8 // -000e
01b7: const-string v1, ";" // REF
01b9: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01bc: const-string v1, "\n" // REF
01be: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01c1: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
01c4: move-result-object v12
01c5: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
01c8: const-string v1, "LANE " // REF
01ca: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01cd: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC3:[F // REF
01cf: array-length v3, v2
01d0: const/4 v5, #int 0 // #0
01d1: if-ge v5, v3, 01e0 // +000f
01d3: aget v4, v2, v5
01d5: const-string v1, "," // REF
01d7: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01da: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
01dd: add-int/lit8 v5, v5, #int 1 // #01
01df: goto 01d1 // -000e
01e0: const-string v1, ";" // REF
01e2: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01e5: const-string v1, "\n" // REF
01e7: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01ea: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
01ed: move-result-object v12
01ee: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
01f1: const-string v1, "LANE2 " // REF
01f3: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01f6: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneWidth:[F // REF
01f8: array-length v3, v2
01f9: const/4 v5, #int 0 // #0
01fa: if-ge v5, v3, 0209 // +000f
01fc: aget v4, v2, v5
01fe: const-string v1, "," // REF
0200: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0203: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0206: add-int/lit8 v5, v5, #int 1 // #01
0208: goto 01fa // -000e
0209: const-string v1, ";" // REF
020b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
020e: const-string v1, "\n" // REF
0210: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0213: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0216: move-result-object v12
0217: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
021a: const-string v1, "LANE2 " // REF
021c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
021f: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneStartX:[F // REF
0221: array-length v3, v2
0222: const/4 v5, #int 0 // #0
0223: if-ge v5, v3, 0232 // +000f
0225: aget v4, v2, v5
0227: const-string v1, "," // REF
0229: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
022c: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
022f: add-int/lit8 v5, v5, #int 1 // #01
0231: goto 0223 // -000e
0232: const-string v1, ";" // REF
0234: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0237: const-string v1, "\n" // REF
0239: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
023c: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
023f: move-result-object v12
0240: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0243: const-string v1, "LANE2 " // REF
0245: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0248: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneStartY:[F // REF
024a: array-length v3, v2
024b: const/4 v5, #int 0 // #0
024c: if-ge v5, v3, 025b // +000f
024e: aget v4, v2, v5
0250: const-string v1, "," // REF
0252: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0255: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0258: add-int/lit8 v5, v5, #int 1 // #01
025a: goto 024c // -000e
025b: const-string v1, ";" // REF
025d: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0260: const-string v1, "\n" // REF
0262: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0265: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0268: move-result-object v12
0269: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
026c: const-string v1, "LANE2 " // REF
026e: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0271: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndX:[F // REF
0273: array-length v3, v2
0274: const/4 v5, #int 0 // #0
0275: if-ge v5, v3, 0284 // +000f
0277: aget v4, v2, v5
0279: const-string v1, "," // REF
027b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
027e: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0281: add-int/lit8 v5, v5, #int 1 // #01
0283: goto 0275 // -000e
0284: const-string v1, ";" // REF
0286: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0289: const-string v1, "\n" // REF
028b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
028e: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0291: move-result-object v12
0292: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0295: const-string v1, "LANE2 " // REF
0297: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
029a: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndY:[F // REF
029c: array-length v3, v2
029d: const/4 v5, #int 0 // #0
029e: if-ge v5, v3, 02ad // +000f
02a0: aget v4, v2, v5
02a2: const-string v1, "," // REF
02a4: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
02a7: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
02aa: add-int/lit8 v5, v5, #int 1 // #01
02ac: goto 029e // -000e
02ad: const-string v1, ";" // REF
02af: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
02b2: const-string v1, "\n" // REF
02b4: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
02b7: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
02ba: move-result-object v12
02bb: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
02be: const-string v1, "NX " // REF
02c0: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
02c3: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
02c5: array-length v3, v2
02c6: const/4 v5, #int 0 // #0
02c7: if-ge v5, v3, 02d6 // +000f
02c9: aget v4, v2, v5
02cb: const-string v1, "," // REF
02cd: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
02d0: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
02d3: add-int/lit8 v5, v5, #int 1 // #01
02d5: goto 02c7 // -000e
02d6: const-string v1, "" // REF
02d8: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
02db: const-string v1, "\n" // REF
02dd: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
02e0: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
02e3: move-result-object v12
02e4: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
02e7: const-string v1, "NY " // REF
02e9: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
02ec: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_y:[F // REF
02ee: array-length v3, v2
02ef: const/4 v5, #int 0 // #0
02f0: if-ge v5, v3, 02ff // +000f
02f2: aget v4, v2, v5
02f4: const-string v1, "," // REF
02f6: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
02f9: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
02fc: add-int/lit8 v5, v5, #int 1 // #01
02fe: goto 02f0 // -000e
02ff: const-string v1, "" // REF
0301: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0304: const-string v1, "\n" // REF
0306: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0309: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
030c: move-result-object v12
030d: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0310: const-string v1, "NZ " // REF
0312: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0315: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_z:[F // REF
0317: array-length v3, v2
0318: const/4 v5, #int 0 // #0
0319: if-ge v5, v3, 0328 // +000f
031b: aget v4, v2, v5
031d: const-string v1, "," // REF
031f: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0322: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0325: add-int/lit8 v5, v5, #int 1 // #01
0327: goto 0319 // -000e
0328: const-string v1, "" // REF
032a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
032d: const-string v1, "\n" // REF
032f: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0332: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0335: move-result-object v12
0336: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0339: const-string v1, "SOBJ " // REF
033b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
033e: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_x:[F // REF
0340: array-length v3, v2
0341: const/4 v5, #int 0 // #0
0342: if-ge v5, v3, 0351 // +000f
0344: aget v4, v2, v5
0346: const-string v1, "," // REF
0348: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
034b: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
034e: add-int/lit8 v5, v5, #int 1 // #01
0350: goto 0342 // -000e
0351: const-string v1, "," // REF
0353: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0356: const-string v1, "\n" // REF
0358: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
035b: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
035e: move-result-object v12
035f: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0362: const-string v1, "SOBJ " // REF
0364: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0367: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_y:[F // REF
0369: array-length v3, v2
036a: const/4 v5, #int 0 // #0
036b: if-ge v5, v3, 037a // +000f
036d: aget v4, v2, v5
036f: const-string v1, "," // REF
0371: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0374: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0377: add-int/lit8 v5, v5, #int 1 // #01
0379: goto 036b // -000e
037a: const-string v1, "," // REF
037c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
037f: const-string v1, "\n" // REF
0381: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0384: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0387: move-result-object v12
0388: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
038b: const-string v1, "SOBJ " // REF
038d: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0390: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_z:[F // REF
0392: array-length v3, v2
0393: const/4 v5, #int 0 // #0
0394: if-ge v5, v3, 03a3 // +000f
0396: aget v4, v2, v5
0398: const-string v1, "," // REF
039a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
039d: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
03a0: add-int/lit8 v5, v5, #int 1 // #01
03a2: goto 0394 // -000e
03a3: const-string v1, "," // REF
03a5: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03a8: const-string v1, "\n" // REF
03aa: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03ad: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
03b0: move-result-object v12
03b1: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
03b4: const-string v1, "SOBJ " // REF
03b6: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03b9: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_type:[B // REF
03bb: array-length v3, v2
03bc: const/4 v5, #int 0 // #0
03bd: if-ge v5, v3, 03cc // +000f
03bf: aget-byte v4, v2, v5
03c1: const-string v1, "," // REF
03c3: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03c6: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
03c9: add-int/lit8 v5, v5, #int 1 // #01
03cb: goto 03bd // -000e
03cc: const-string v1, "," // REF
03ce: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03d1: const-string v1, "\n" // REF
03d3: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03d6: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
03d9: move-result-object v12
03da: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
03dd: const-string v1, "SOBJ " // REF
03df: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03e2: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_id:[I // REF
03e4: array-length v3, v2
03e5: const/4 v5, #int 0 // #0
03e6: if-ge v5, v3, 03f5 // +000f
03e8: aget v4, v2, v5
03ea: const-string v1, "," // REF
03ec: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03ef: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
03f2: add-int/lit8 v5, v5, #int 1 // #01
03f4: goto 03e6 // -000e
03f5: const-string v1, ";" // REF
03f7: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03fa: const-string v1, "\n" // REF
03fc: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
03ff: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0402: move-result-object v12
0403: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0406: const-string v1, "DOBJ " // REF
0408: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
040b: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.x:[F // REF
040d: array-length v3, v2
040e: const/4 v5, #int 0 // #0
040f: if-ge v5, v3, 041e // +000f
0411: aget v4, v2, v5
0413: const-string v1, "," // REF
0415: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0418: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
041b: add-int/lit8 v5, v5, #int 1 // #01
041d: goto 040f // -000e
041e: const-string v1, "," // REF
0420: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0423: const-string v1, "\n" // REF
0425: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0428: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
042b: move-result-object v12
042c: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
042f: const-string v1, "DOBJ " // REF
0431: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0434: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.y:[F // REF
0436: array-length v3, v2
0437: const/4 v5, #int 0 // #0
0438: if-ge v5, v3, 0447 // +000f
043a: aget v4, v2, v5
043c: const-string v1, "," // REF
043e: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0441: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0444: add-int/lit8 v5, v5, #int 1 // #01
0446: goto 0438 // -000e
0447: const-string v1, "," // REF
0449: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
044c: const-string v1, "\n" // REF
044e: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0451: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0454: move-result-object v12
0455: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0458: const-string v1, "DOBJ " // REF
045a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
045d: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.z:[F // REF
045f: array-length v3, v2
0460: const/4 v5, #int 0 // #0
0461: if-ge v5, v3, 0470 // +000f
0463: aget v4, v2, v5
0465: const-string v1, "," // REF
0467: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
046a: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
046d: add-int/lit8 v5, v5, #int 1 // #01
046f: goto 0461 // -000e
0470: const-string v1, "," // REF
0472: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0475: const-string v1, "\n" // REF
0477: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
047a: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
047d: move-result-object v12
047e: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0481: const-string v1, "DOBJ " // REF
0483: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0486: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.length:[F // REF
0488: array-length v3, v2
0489: const/4 v5, #int 0 // #0
048a: if-ge v5, v3, 0499 // +000f
048c: aget v4, v2, v5
048e: const-string v1, "," // REF
0490: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0493: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0496: add-int/lit8 v5, v5, #int 1 // #01
0498: goto 048a // -000e
0499: const-string v1, "," // REF
049b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
049e: const-string v1, "\n" // REF
04a0: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
04a3: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
04a6: move-result-object v12
04a7: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
04aa: const-string v1, "DOBJ " // REF
04ac: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
04af: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.width:[F // REF
04b1: array-length v3, v2
04b2: const/4 v5, #int 0 // #0
04b3: if-ge v5, v3, 04c2 // +000f
04b5: aget v4, v2, v5
04b7: const-string v1, "," // REF
04b9: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
04bc: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
04bf: add-int/lit8 v5, v5, #int 1 // #01
04c1: goto 04b3 // -000e
04c2: const-string v1, "," // REF
04c4: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
04c7: const-string v1, "\n" // REF
04c9: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
04cc: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
04cf: move-result-object v12
04d0: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
04d3: const-string v1, "DOBJ " // REF
04d5: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
04d8: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.height:[F // REF
04da: array-length v3, v2
04db: const/4 v5, #int 0 // #0
04dc: if-ge v5, v3, 04eb // +000f
04de: aget v4, v2, v5
04e0: const-string v1, "," // REF
04e2: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
04e5: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
04e8: add-int/lit8 v5, v5, #int 1 // #01
04ea: goto 04dc // -000e
04eb: const-string v1, "," // REF
04ed: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
04f0: const-string v1, "\n" // REF
04f2: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
04f5: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
04f8: move-result-object v12
04f9: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
04fc: const-string v1, "DOBJ " // REF
04fe: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0501: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.id:[I // REF
0503: array-length v3, v2
0504: const/4 v5, #int 0 // #0
0505: if-ge v5, v3, 0514 // +000f
0507: aget v4, v2, v5
0509: const-string v1, "," // REF
050b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
050e: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0511: add-int/lit8 v5, v5, #int 1 // #01
0513: goto 0505 // -000e
0514: const-string v1, "," // REF
0516: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0519: const-string v1, "\n" // REF
051b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
051e: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0521: move-result-object v12
0522: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0525: const-string v1, "DOBJ " // REF
0527: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
052a: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.type:[B // REF
052c: array-length v3, v2
052d: const/4 v5, #int 0 // #0
052e: if-ge v5, v3, 053d // +000f
0530: aget-byte v4, v2, v5
0532: const-string v1, "," // REF
0534: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0537: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
053a: add-int/lit8 v5, v5, #int 1 // #01
053c: goto 052e // -000e
053d: const-string v1, ";" // REF
053f: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0542: const-string v1, "\n" // REF
0544: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0547: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
054a: move-result-object v12
054b: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
054e: const-string v1, "HEAD " // REF
0550: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0553: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.heading:[F // REF
0555: array-length v3, v2
0556: const/4 v5, #int 0 // #0
0557: if-ge v5, v3, 0566 // +000f
0559: aget v4, v2, v5
055b: const-string v1, "," // REF
055d: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0560: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0563: add-int/lit8 v5, v5, #int 1 // #01
0565: goto 0557 // -000e
0566: const-string v1, "" // REF
0568: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
056b: const-string v1, "\n" // REF
056d: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0570: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0573: move-result-object v12
0574: invoke-virtual {v9, v12}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
0577: invoke-virtual {v9}, Ljava/io/PrintWriter;.flush:()V // REF
057a: invoke-virtual {v9}, Ljava/io/PrintWriter;.close:()V // REF
057d: return-void
```

## makeDecisionPts()V

```text
0000: sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sPilotState:I // REF
0002: sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
0004: sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpState:I // REF
0006: sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpIconOn:Z // REF
0008: const/4 v4, #int 2 // #2
0009: if-ne v2, v4, 000c // +0003
000b: goto 0035 // +002a
000c: if-ne v0, v4, 0011 // +0005
000e: if-eqz v1, 0011 // +0003
0010: goto 0035 // +0025
0011: const/4 v4, #int 4 // #4
0012: if-ne v2, v4, 0017 // +0005
0014: if-eqz v3, 0017 // +0003
0016: goto 0035 // +001f
0017: const/4 v4, #int 3 // #3
0018: if-ne v0, v4, 001f // +0007
001a: if-eqz v1, 001f // +0005
001c: if-eqz v3, 001f // +0003
001e: goto 0035 // +0017
001f: const/16 v0, #int 64 // #40
0021: new-array v0, v0, [F // REF
0023: iput-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
0025: const/16 v0, #int 64 // #40
0027: new-array v0, v0, [F // REF
0029: iput-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_y:[F // REF
002b: const/16 v0, #int 64 // #40
002d: new-array v0, v0, [F // REF
002f: iput-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_z:[F // REF
0031: invoke-direct {v15}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.debugSRD:()V // REF
0034: return-void
0035: const/16 v0, #int 64 // #40
0037: new-array v0, v0, [F // REF
0039: iput-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
003b: const/16 v0, #int 64 // #40
003d: new-array v0, v0, [F // REF
003f: iput-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_y:[F // REF
0041: const/16 v0, #int 64 // #40
0043: new-array v0, v0, [F // REF
0045: iput-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_z:[F // REF
0047: const/4 v0, #int 0 // #0
0048: sput-boolean v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobHit:Z // REF
004a: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC0:[F // REF
004c: if-eqz v0, 02b6 // +026a
004e: iget-object v1, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneState:[B // REF
0050: if-eqz v1, 02b6 // +0266
0052: array-length v2, v0
0053: if-lez v2, 02b6 // +0263
0055: const/4 v3, #int 0 // #0
0056: const v4, #float 3.40282e+38 // #7f7fffff
0059: const/4 v5, #int -1 // #ff
005a: if-ge v3, v2, 006c // +0012
005c: aget-byte v6, v1, v3
005e: const/4 v7, #int 1 // #1
005f: if-ne v6, v7, 0069 // +000a
0061: aget v6, v0, v3
0063: cmpg-float v7, v6, v4
0065: if-gez v7, 0069 // +0004
0067: move v4, v6
0068: move v5, v3
0069: add-int/lit8 v3, v3, #int 1 // #01
006b: goto 005a // -0011
006c: if-ltz v5, 0084 // +0018
006e: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC1:[F // REF
0070: if-eqz v0, 0084 // +0014
0072: aget v1, v0, v5
0074: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC2:[F // REF
0076: if-eqz v0, 0084 // +000e
0078: aget v2, v0, v5
007a: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC3:[F // REF
007c: if-eqz v0, 0084 // +0008
007e: aget v3, v0, v5
0080: invoke-direct {v15}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.computeBandC0AndStore:()V // REF
0083: goto 008d // +000a
0084: const/4 v1, #int 0 // #0
0085: int-to-float v1, v1
0086: const/4 v2, #int 0 // #0
0087: int-to-float v2, v2
0088: const/4 v3, #int 0 // #0
0089: int-to-float v3, v3
008a: invoke-direct {v15}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.computeBandC0AndStore:()V // REF
008d: const v11, #float 3.40282e+38 // #7f7fffff
0090: const/4 v12, #int 0 // #0
0091: const/4 v13, #int 0 // #0
0092: iget-object v6, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.x:[F // REF
0094: if-eqz v6, 00f7 // +0063
0096: iget-object v7, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.y:[F // REF
0098: if-eqz v7, 00f7 // +005f
009a: array-length v9, v6
009b: array-length v0, v7
009c: if-ne v9, v0, 00f7 // +005b
009e: iget-object v8, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.length:[F // REF
00a0: const/4 v10, #int 0 // #0
00a1: if-ge v10, v9, 00f7 // +0056
00a3: aget v4, v6, v10
00a5: const v0, #float 2 // #40000000
00a8: cmpl-float v0, v4, v0
00aa: if-lez v0, 00f4 // +004a
00ac: const v0, #float 150 // #43160000
00af: cmpg-float v0, v4, v0
00b1: if-gez v0, 00f4 // +0043
00b3: mul-float v5, v4, v3
00b5: add-float/2addr v5, v2
00b6: mul-float/2addr v5, v4
00b7: add-float/2addr v5, v1
00b8: mul-float/2addr v5, v4
00b9: aget v14, v7, v10
00bb: sub-float/2addr v14, v5
00bc: mul-float/2addr v14, v14
00bd: const v0, #float 4 // #40800000
00c0: cmpg-float v0, v14, v0
00c2: if-gez v0, 00f4 // +0032
00c4: cmpg-float v0, v4, v11
00c6: if-gez v0, 00f4 // +002e
00c8: if-eqz v8, 00dd // +0015
00ca: array-length v0, v8
00cb: if-ge v10, v0, 00dd // +0012
00cd: aget v14, v8, v10
00cf: const/4 v0, #int 0 // #0
00d0: int-to-float v0, v0
00d1: cmpl-float v0, v14, v0
00d3: if-lez v0, 00dd // +000a
00d5: const v0, #float 0.5 // #3f000000
00d8: mul-float v14, v14, v0
00da: sub-float v14, v4, v14
00dc: goto 00de // +0002
00dd: move v14, v4
00de: const v0, #float 130 // #43020000
00e1: cmpg-float v0, v0, v14
00e3: if-gtz v0, 00e8 // +0005
00e5: const v14, #float 130 // #43020000
00e8: move v11, v14
00e9: mul-float v12, v11, v3
00eb: add-float/2addr v12, v2
00ec: mul-float/2addr v12, v11
00ed: add-float/2addr v12, v1
00ee: mul-float/2addr v12, v11
00ef: const/4 v13, #int 1 // #1
00f0: sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sLastZE:F // REF
00f2: sput v12, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sLastXE:F // REF
00f4: add-int/lit8 v10, v10, #int 1 // #01
00f6: goto 00a1 // -0055
00f7: iget-object v6, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_x:[F // REF
00f9: if-eqz v6, 01ca // +00d1
00fb: iget-object v7, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_y:[F // REF
00fd: if-eqz v7, 01ca // +00cd
00ff: array-length v9, v6
0100: array-length v0, v7
0101: if-ne v9, v0, 01ca // +00c9
0103: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_type:[B // REF
0105: if-eqz v0, 01ca // +00c5
0107: array-length v14, v0
0108: array-length v10, v6
0109: if-le v10, v14, 01c6 // +00bd
010b: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_z:[F // REF
010d: if-eqz v0, 01ca // +00bd
010f: array-length v14, v0
0110: if-le v10, v14, 01c6 // +00b6
0112: const/4 v10, #int 0 // #0
0113: if-ge v10, v9, 01ca // +00b7
0115: aget v4, v6, v10
0117: const v0, #float 2 // #40000000
011a: cmpl-float v0, v4, v0
011c: if-lez v0, 01c6 // +00aa
011e: const v0, #float 150 // #43160000
0121: cmpg-float v0, v4, v0
0123: if-gez v0, 01c6 // +00a3
0125: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_type:[B // REF
0127: aget-byte v14, v0, v10
0129: const/16 v0, #int 15 // #f
012b: if-ne v14, v0, 012e // +0003
012d: goto 014e // +0021
012e: if-nez v14, 01c6 // +0098
0130: aget v0, v7, v10
0132: const v5, #float 2.25 // #40100000
0135: cmpl-float v14, v0, v5
0137: if-lez v14, 013e // +0007
0139: cmpg-float v14, v0, v5
013b: if-gez v14, 01c6 // +008b
013d: goto 0143 // +0006
013e: neg-float v0, v0
013f: cmpl-float v14, v0, v5
0141: if-lez v14, 01c6 // +0085
0143: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_z:[F // REF
0145: aget v0, v0, v10
0147: const v5, #float 0.5 // #3f000000
014a: cmpl-float v14, v0, v5
014c: if-lez v14, 01c6 // +007a
014e: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_type:[B // REF
0150: aget-byte v14, v0, v10
0152: const/16 v0, #int 15 // #f
0154: if-ne v14, v0, 015a // +0006
0156: const v14, #float 8 // #41000000
0159: goto 015d // +0004
015a: const v14, #float 2 // #40000000
015d: const v5, #float 25 // #41c80000
0160: cmpl-float v0, v14, v5
0162: if-lez v0, 0165 // +0003
0164: move v14, v5
0165: mul-float v5, v4, v3
0167: add-float/2addr v5, v2
0168: mul-float/2addr v5, v4
0169: add-float/2addr v5, v1
016a: mul-float/2addr v5, v4
016b: const v0, #float 5 // #40a00000
016e: cmpl-float v14, v5, v0
0170: if-lez v14, 0177 // +0007
0172: neg-float v14, v5
0173: cmpl-float v14, v14, v0
0175: if-lez v14, 017b // +0006
0177: const v5, #float 5 // #40a00000
017a: goto 017e // +0004
017b: const v5, #float -5 // #c0a00000
017e: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_y:[F // REF
0180: aget v14, v0, v10
0182: sub-float/2addr v14, v5
0183: mul-float/2addr v14, v14
0184: const v0, #float 4 // #40800000
0187: cmpg-float v0, v14, v0
0189: if-gez v0, 01c6 // +003d
018b: cmpg-float v0, v4, v11
018d: if-gez v0, 01c6 // +0039
018f: const v0, #float 0.5 // #3f000000
0192: mul-float/2addr v14, v0
0193: sub-float v14, v4, v14
0195: const v0, #float 0.3 // #3e99999a
0198: sub-float v14, v14, v0
019a: const v5, #float 130 // #43020000
019d: cmpl-float v0, v5, v14
019f: if-gtz v0, 01a2 // +0003
01a1: move v14, v5
01a2: move v11, v14
01a3: mul-float v12, v11, v3
01a5: add-float/2addr v12, v2
01a6: mul-float/2addr v12, v11
01a7: add-float/2addr v12, v1
01a8: mul-float/2addr v12, v11
01a9: const v0, #float 5 // #40a00000
01ac: cmpl-float v14, v12, v0
01ae: if-lez v14, 01b5 // +0007
01b0: neg-float v14, v12
01b1: cmpl-float v14, v14, v0
01b3: if-lez v14, 01b9 // +0006
01b5: const v12, #float 5 // #40a00000
01b8: goto 01bc // +0004
01b9: const v12, #float -5 // #c0a00000
01bc: sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAvoidZE:F // REF
01be: sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobZE:F // REF
01c0: sput v12, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobXE:F // REF
01c2: const/4 v0, #int 1 // #1
01c3: sput-boolean v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobHit:Z // REF
01c5: const/4 v13, #int 1 // #1
01c6: add-int/lit8 v10, v10, #int 1 // #01
01c8: goto/16 0113 // -00b5
01ca: if-eqz v13, 01d3 // +0009
01cc: sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAvoidZE:F // REF
01ce: const/16 v14, #int 10 // #a
01d0: sput v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sHoldCnt:I // REF
01d2: goto 01e6 // +0014
01d3: sget v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sHoldCnt:I // REF
01d5: if-lez v14, 01e6 // +0011
01d7: add-int/lit8 v14, v14, #int -1 // #ff
01d9: sput v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sHoldCnt:I // REF
01db: sget v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sLastZE:F // REF
01dd: sget v12, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sLastXE:F // REF
01df: const/4 v0, #int 0 // #0
01e0: int-to-float v0, v0
01e1: cmpl-float v0, v11, v0
01e3: if-lez v0, 01e6 // +0003
01e5: const/4 v13, #int 1 // #1
01e6: new-instance v0, Ljava/lang/StringBuilder; // REF
01e8: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
01eb: const-string v4, "[SR][STOP] hit=" // REF
01ed: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01f0: invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
01f3: const-string v4, " sobHit=" // REF
01f5: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
01f8: sget-boolean v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobHit:Z // REF
01fa: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
01fd: const-string v4, " stopD=" // REF
01ff: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0202: invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0205: const-string v4, " lat=" // REF
0207: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
020a: invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
020d: const-string v4, " C1=" // REF
020f: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0212: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0215: const-string v4, " C2=" // REF
0217: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
021a: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
021d: const-string v4, " C3=" // REF
021f: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0222: invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0225: const-string v4, " sobRoot=" // REF
0227: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
022a: sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobZE:F // REF
022c: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
022f: const-string v4, " sobLat=" // REF
0231: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0234: sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobXE:F // REF
0236: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0239: const-string v4, " sLen=" // REF
023b: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
023e: iget-object v4, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_x:[F // REF
0240: if-eqz v4, 0260 // +0020
0242: array-length v5, v4
0243: invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0246: const/4 v5, #int 0 // #0
0247: aget v6, v4, v5
0249: const-string v4, " sx0=" // REF
024b: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
024e: invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0251: iget-object v4, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_type:[B // REF
0253: if-eqz v4, 0260 // +000d
0255: const/4 v5, #int 0 // #0
0256: aget-byte v6, v4, v5
0258: const-string v4, " st0=" // REF
025a: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
025d: invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0260: const-string v4, " gear=" // REF
0262: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0265: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0268: move-result-object v4
0269: const-string v5, "SR" // REF
026b: invoke-static {v5, v4}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
026e: const/4 v14, #int 0 // #0
026f: if-eqz v13, 0277 // +0008
0271: const v5, #float 63 // #427c0000
0274: div-float v5, v11, v5
0276: goto 027a // +0004
0277: const v5, #float 2 // #40000000
027a: const/4 v10, #int 0 // #0
027b: const/16 v9, #int 64 // #40
027d: if-ge v10, v9, 02b6 // +0039
027f: int-to-float v0, v10
0280: mul-float v6, v0, v5
0282: add-float/2addr v6, v14
0283: mul-float v0, v6, v3
0285: add-float/2addr v0, v2
0286: mul-float/2addr v0, v6
0287: add-float/2addr v0, v1
0288: mul-float/2addr v0, v6
0289: const/16 v9, #int 63 // #3f
028b: if-ne v10, v9, 0290 // +0005
028d: if-eqz v13, 0290 // +0003
028f: move v0, v12
0290: iget-object v8, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
0292: aput v6, v8, v10
0294: iget-object v8, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_y:[F // REF
0296: goto 02ac // +0016
0297: const v1, #float 0.15 // #3e19999a
029a: mul-float v4, v6, v1
029c: const v1, #float 0.8 // #3f4ccccd
029f: add-float/2addr v4, v1
02a0: neg-float v1, v4
02a1: cmpl-float v9, v0, v4
02a3: if-lez v9, 02a7 // +0004
02a5: move v0, v4
02a6: goto 02ac // +0006
02a7: cmpl-float v9, v0, v1
02a9: if-gez v9, 02ac // +0003
02ab: move v0, v1
02ac: aput v0, v8, v10
02ae: iget-object v8, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_z:[F // REF
02b0: const/4 v9, #int 0 // #0
02b1: aput v9, v8, v10
02b3: add-int/lit8 v10, v10, #int 1 // #01
02b5: goto 027b // -003a
02b6: invoke-static {v15}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.v19GridClip:(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V // REF
02b9: invoke-direct {v15}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.debugSRD:()V // REF
02bc: return-void
```

## printDynamicObjs(ZZ)V

```text
0000: iget-object v0, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.id:[I // REF
0002: const-string v1, "EnvironmentData" // REF
0004: if-eqz v0, 0103 // +00ff
0006: array-length v0, v0
0007: if-nez v0, 000b // +0004
0009: goto/16 0103 // +00fa
000b: new-instance v0, Ljava/lang/StringBuffer; // REF
000d: const-string v2, "timestamp:" // REF
000f: invoke-direct {v0, v2}, Ljava/lang/StringBuffer;.<init>:(Ljava/lang/String;)V // REF
0012: iget-wide v2, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.timestamp:J // REF
0014: invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuffer;.append:(J)Ljava/lang/StringBuffer; // REF
0017: const-string v2, ",dobjs:[" // REF
0019: invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
001c: const/4 v2, #int 0 // #0
001d: move v3, v2
001e: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.id:[I // REF
0020: array-length v5, v4
0021: if-ge v2, v5, 00df // +00be
0023: aget v4, v4, v2
0025: if-nez v4, 002d // +0008
0027: if-eqz v8, 002d // +0006
0029: add-int/lit8 v3, v3, #int 1 // #01
002b: goto/16 00db // +00b0
002d: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.id:[I // REF
002f: aget v4, v4, v2
0031: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
0034: const-string v4, "," // REF
0036: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0039: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.type:[B // REF
003b: aget-byte v5, v5, v2
003d: invoke-static {v5}, Ljava/lang/Byte;.toUnsignedInt:(B)I // REF
0040: move-result v5
0041: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
0044: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0047: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.brakeLightStatus:[B // REF
0049: aget-byte v5, v5, v2
004b: invoke-static {v5}, Ljava/lang/Byte;.toUnsignedInt:(B)I // REF
004e: move-result v5
004f: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
0052: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0055: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.carLightStatus:[B // REF
0057: aget-byte v5, v5, v2
0059: invoke-static {v5}, Ljava/lang/Byte;.toUnsignedInt:(B)I // REF
005c: move-result v5
005d: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
0060: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0063: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.x:[F // REF
0065: aget v5, v5, v2
0067: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
006a: move-result-object v5
006b: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
006e: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0071: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.y:[F // REF
0073: aget v5, v5, v2
0075: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
0078: move-result-object v5
0079: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
007c: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
007f: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.z:[F // REF
0081: aget v5, v5, v2
0083: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
0086: move-result-object v5
0087: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
008a: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
008d: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.length:[F // REF
008f: aget v5, v5, v2
0091: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
0094: move-result-object v5
0095: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0098: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
009b: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.width:[F // REF
009d: aget v5, v5, v2
009f: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
00a2: move-result-object v5
00a3: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00a6: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00a9: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.height:[F // REF
00ab: aget v5, v5, v2
00ad: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
00b0: move-result-object v5
00b1: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00b4: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00b7: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.heading:[F // REF
00b9: aget v5, v5, v2
00bb: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
00be: move-result-object v5
00bf: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00c2: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00c5: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.isHighlight:[I // REF
00c7: aget v5, v5, v2
00c9: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
00cc: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00cf: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.id:[I // REF
00d1: array-length v4, v4
00d2: add-int/lit8 v4, v4, #int -1 // #ff
00d4: if-ge v2, v4, 00db // +0007
00d6: const-string v4, "|" // REF
00d8: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00db: add-int/lit8 v2, v2, #int 1 // #01
00dd: goto/16 001e // -00bf
00df: const-string v7, "]" // REF
00e1: invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00e4: new-instance v7, Ljava/lang/StringBuilder; // REF
00e6: invoke-direct {v7}, Ljava/lang/StringBuilder;.<init>:()V // REF
00e9: invoke-virtual {v0}, Ljava/lang/StringBuffer;.toString:()Ljava/lang/String; // REF
00ec: move-result-object v8
00ed: invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00f0: const-string v8, ",invalid data count is " // REF
00f2: invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
00f5: invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
00f8: invoke-virtual {v7}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
00fb: move-result-object v7
00fc: invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAppendSR:(Ljava/lang/String;)V // REF
00ff: invoke-static {v1, v7}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
0102: goto 010b // +0009
0103: const-string v7, "DynamicObjs : null" // REF
0105: invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAppendSR:(Ljava/lang/String;)V // REF
0108: invoke-static {v1, v7}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
010b: return-void
```

## printLanes(ZZ)V

```text
0000: iget-object v0, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndY:[F // REF
0002: const-string v1, "EnvironmentData" // REF
0004: if-eqz v0, 011c // +0118
0006: array-length v0, v0
0007: if-nez v0, 000b // +0004
0009: goto/16 011c // +0113
000b: new-instance v0, Ljava/lang/StringBuffer; // REF
000d: const-string v2, "lanes:[" // REF
000f: invoke-direct {v0, v2}, Ljava/lang/StringBuffer;.<init>:(Ljava/lang/String;)V // REF
0012: const/4 v2, #int 0 // #0
0013: move v3, v2
0014: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndY:[F // REF
0016: array-length v4, v4
0017: if-ge v2, v4, 00f8 // +00e1
0019: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneState:[B // REF
001b: aget-byte v4, v4, v2
001d: if-nez v4, 0025 // +0008
001f: if-eqz v8, 0025 // +0006
0021: add-int/lit8 v3, v3, #int 1 // #01
0023: goto/16 00f4 // +00d1
0025: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneState:[B // REF
0027: aget-byte v4, v4, v2
0029: invoke-static {v4}, Ljava/lang/Byte;.toUnsignedInt:(B)I // REF
002c: move-result v4
002d: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
0030: const-string v4, "," // REF
0032: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0035: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneColor:[B // REF
0037: aget-byte v5, v5, v2
0039: invoke-static {v5}, Ljava/lang/Byte;.toUnsignedInt:(B)I // REF
003c: move-result v5
003d: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
0040: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0043: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneType:[B // REF
0045: aget-byte v5, v5, v2
0047: invoke-static {v5}, Ljava/lang/Byte;.toUnsignedInt:(B)I // REF
004a: move-result v5
004b: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
004e: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0051: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneID:[B // REF
0053: aget-byte v5, v5, v2
0055: invoke-static {v5}, Ljava/lang/Byte;.toUnsignedInt:(B)I // REF
0058: move-result v5
0059: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
005c: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
005f: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC0:[F // REF
0061: aget v5, v5, v2
0063: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
0066: move-result-object v5
0067: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
006a: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
006d: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC1:[F // REF
006f: aget v5, v5, v2
0071: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
0074: move-result-object v5
0075: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0078: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
007b: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC2:[F // REF
007d: aget v5, v5, v2
007f: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
0082: move-result-object v5
0083: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0086: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0089: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC3:[F // REF
008b: aget v5, v5, v2
008d: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
0090: move-result-object v5
0091: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0094: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0097: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneWidth:[F // REF
0099: aget v5, v5, v2
009b: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
009e: move-result-object v5
009f: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00a2: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00a5: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneLineWidth:[F // REF
00a7: aget v5, v5, v2
00a9: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
00ac: move-result-object v5
00ad: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00b0: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00b3: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneStartX:[F // REF
00b5: aget v5, v5, v2
00b7: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
00ba: move-result-object v5
00bb: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00be: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00c1: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneStartY:[F // REF
00c3: aget v5, v5, v2
00c5: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
00c8: move-result-object v5
00c9: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00cc: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00cf: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndX:[F // REF
00d1: aget v5, v5, v2
00d3: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
00d6: move-result-object v5
00d7: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00da: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00dd: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndY:[F // REF
00df: aget v4, v4, v2
00e1: invoke-direct {v6, v7, v4}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
00e4: move-result-object v4
00e5: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00e8: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndY:[F // REF
00ea: array-length v4, v4
00eb: add-int/lit8 v4, v4, #int -1 // #ff
00ed: if-ge v2, v4, 00f4 // +0007
00ef: const-string v4, "|" // REF
00f1: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00f4: add-int/lit8 v2, v2, #int 1 // #01
00f6: goto/16 0014 // -00e2
00f8: const-string v7, "]" // REF
00fa: invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
00fd: new-instance v7, Ljava/lang/StringBuilder; // REF
00ff: invoke-direct {v7}, Ljava/lang/StringBuilder;.<init>:()V // REF
0102: invoke-virtual {v0}, Ljava/lang/StringBuffer;.toString:()Ljava/lang/String; // REF
0105: move-result-object v8
0106: invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0109: const-string v8, ",invalid data count is " // REF
010b: invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
010e: invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0111: invoke-virtual {v7}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0114: move-result-object v7
0115: invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAppendSR:(Ljava/lang/String;)V // REF
0118: invoke-static {v1, v7}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
011b: goto 0124 // +0009
011c: const-string v7, "printLanes : null" // REF
011e: invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAppendSR:(Ljava/lang/String;)V // REF
0121: invoke-static {v1, v7}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
0124: return-void
```

## printSRLineObjs(ZZ)V

```text
0000: iget-object v0, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
0002: const-string v1, "EnvironmentData" // REF
0004: if-eqz v0, 0084 // +0080
0006: array-length v0, v0
0007: if-nez v0, 000b // +0004
0009: goto/16 0084 // +007b
000b: new-instance v0, Ljava/lang/StringBuffer; // REF
000d: const-string v2, "SRLineObj:[" // REF
000f: invoke-direct {v0, v2}, Ljava/lang/StringBuffer;.<init>:(Ljava/lang/String;)V // REF
0012: const/4 v2, #int 0 // #0
0013: move v3, v2
0014: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
0016: array-length v5, v4
0017: if-ge v2, v5, 0060 // +0049
0019: aget v4, v4, v2
001b: const/4 v5, #int 0 // #0
001c: cmpl-float v4, v4, v5
001e: if-nez v4, 0025 // +0007
0020: if-eqz v8, 0025 // +0005
0022: add-int/lit8 v3, v3, #int 1 // #01
0024: goto 005d // +0039
0025: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
0027: aget v4, v4, v2
0029: invoke-direct {v6, v7, v4}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
002c: move-result-object v4
002d: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0030: const-string v4, "," // REF
0032: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0035: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_y:[F // REF
0037: aget v5, v5, v2
0039: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
003c: move-result-object v5
003d: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0040: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0043: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_z:[F // REF
0045: aget v5, v5, v2
0047: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
004a: move-result-object v5
004b: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
004e: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0051: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
0053: array-length v4, v4
0054: add-int/lit8 v4, v4, #int -1 // #ff
0056: if-ge v2, v4, 005d // +0007
0058: const-string v4, "|" // REF
005a: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
005d: add-int/lit8 v2, v2, #int 1 // #01
005f: goto 0014 // -004b
0060: const-string v7, "]" // REF
0062: invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0065: new-instance v7, Ljava/lang/StringBuilder; // REF
0067: invoke-direct {v7}, Ljava/lang/StringBuilder;.<init>:()V // REF
006a: invoke-virtual {v0}, Ljava/lang/StringBuffer;.toString:()Ljava/lang/String; // REF
006d: move-result-object v8
006e: invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0071: const-string v8, ",invalid data count is " // REF
0073: invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0076: invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0079: invoke-virtual {v7}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
007c: move-result-object v7
007d: invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAppendSR:(Ljava/lang/String;)V // REF
0080: invoke-static {v1, v7}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
0083: goto 008c // +0009
0084: const-string v7, "SRLineObj : null" // REF
0086: invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAppendSR:(Ljava/lang/String;)V // REF
0089: invoke-static {v1, v7}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
008c: return-void
```

## printStaticObjs(ZZ)V

```text
0000: iget-object v0, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.id:[I // REF
0002: const-string v1, "EnvironmentData" // REF
0004: if-eqz v0, 0099 // +0095
0006: array-length v0, v0
0007: if-nez v0, 000b // +0004
0009: goto/16 0099 // +0090
000b: new-instance v0, Ljava/lang/StringBuffer; // REF
000d: const-string v2, "sobjs:[" // REF
000f: invoke-direct {v0, v2}, Ljava/lang/StringBuffer;.<init>:(Ljava/lang/String;)V // REF
0012: const/4 v2, #int 0 // #0
0013: move v3, v2
0014: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_id:[I // REF
0016: array-length v5, v4
0017: if-ge v2, v5, 0075 // +005e
0019: aget v4, v4, v2
001b: if-nez v4, 0022 // +0007
001d: if-eqz v8, 0022 // +0005
001f: add-int/lit8 v3, v3, #int 1 // #01
0021: goto 0072 // +0051
0022: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_id:[I // REF
0024: aget v4, v4, v2
0026: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
0029: const-string v4, "," // REF
002b: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
002e: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_type:[B // REF
0030: aget-byte v5, v5, v2
0032: invoke-static {v5}, Ljava/lang/Byte;.toUnsignedInt:(B)I // REF
0035: move-result v5
0036: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(I)Ljava/lang/StringBuffer; // REF
0039: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
003c: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_x:[F // REF
003e: aget v5, v5, v2
0040: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
0043: move-result-object v5
0044: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0047: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
004a: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_y:[F // REF
004c: aget v5, v5, v2
004e: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
0051: move-result-object v5
0052: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0055: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0058: iget-object v5, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_z:[F // REF
005a: aget v5, v5, v2
005c: invoke-direct {v6, v7, v5}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.getStringByLogType:(ZF)Ljava/lang/String; // REF
005f: move-result-object v5
0060: invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0063: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0066: iget-object v4, v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_id:[I // REF
0068: array-length v4, v4
0069: add-int/lit8 v4, v4, #int -1 // #ff
006b: if-ge v2, v4, 0072 // +0007
006d: const-string v4, "|" // REF
006f: invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
0072: add-int/lit8 v2, v2, #int 1 // #01
0074: goto 0014 // -0060
0075: const-string v7, "]" // REF
0077: invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;.append:(Ljava/lang/String;)Ljava/lang/StringBuffer; // REF
007a: new-instance v7, Ljava/lang/StringBuilder; // REF
007c: invoke-direct {v7}, Ljava/lang/StringBuilder;.<init>:()V // REF
007f: invoke-virtual {v0}, Ljava/lang/StringBuffer;.toString:()Ljava/lang/String; // REF
0082: move-result-object v8
0083: invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0086: const-string v8, ",invalid data count is " // REF
0088: invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
008b: invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
008e: invoke-virtual {v7}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0091: move-result-object v7
0092: invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAppendSR:(Ljava/lang/String;)V // REF
0095: invoke-static {v1, v7}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
0098: goto 00a1 // +0009
0099: const-string v7, "StaticObjs : null" // REF
009b: invoke-static {v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sAppendSR:(Ljava/lang/String;)V // REF
009e: invoke-static {v1, v7}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
00a1: return-void
```

## sAppendSR(Ljava/lang/String;)V

```text
0000: sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sSrFileLogOn:Z // REF
0002: if-eqz v0, 0038 // +0036
0004: if-eqz v6, 0038 // +0034
0006: sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sCleanCnt:I // REF
0008: add-int/lit8 v0, v0, #int 1 // #01
000a: sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sCleanCnt:I // REF
000c: rem-int/lit16 v0, v0, #int 600 // #0258
000e: if-nez v0, 0011 // +0003
0010: goto 0014 // +0004
0011: invoke-static {}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sCleanupSR:()V // REF
0014: invoke-static {}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sResolveLogPath:()Ljava/lang/String; // REF
0017: move-result-object v0
0018: new-instance v1, Ljava/io/File; // REF
001a: invoke-direct {v1, v0}, Ljava/io/File;.<init>:(Ljava/lang/String;)V // REF
001d: new-instance v2, Ljava/io/FileOutputStream; // REF
001f: const/4 v3, #int 1 // #1
0020: invoke-direct {v2, v1, v3}, Ljava/io/FileOutputStream;.<init>:(Ljava/io/File;Z)V // REF
0023: new-instance v4, Ljava/io/PrintWriter; // REF
0025: invoke-direct {v4, v2}, Ljava/io/PrintWriter;.<init>:(Ljava/io/OutputStream;)V // REF
0028: invoke-virtual {v4, v6}, Ljava/io/PrintWriter;.println:(Ljava/lang/String;)V // REF
002b: invoke-virtual {v4}, Ljava/io/PrintWriter;.flush:()V // REF
002e: invoke-virtual {v4}, Ljava/io/PrintWriter;.close:()V // REF
0031: invoke-virtual {v1}, Ljava/io/File;.length:()J // REF
0034: move-result-wide v2
0035: invoke-static {v0, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLogSR:(Ljava/lang/String;J)V // REF
0038: return-void
```

## sCleanupSR()V

```text
0000: new-instance v0, Ljava/io/File; // REF
0002: const-string v1, "/sdcard/Download/sr/log" // REF
0004: invoke-direct {v0, v1}, Ljava/io/File;.<init>:(Ljava/lang/String;)V // REF
0007: invoke-virtual {v0}, Ljava/io/File;.exists:()Z // REF
000a: move-result v1
000b: if-eqz v1, 0036 // +002b
000d: invoke-virtual {v0}, Ljava/io/File;.listFiles:()[Ljava/io/File; // REF
0010: move-result-object v0
0011: if-eqz v0, 0036 // +0025
0013: array-length v7, v0
0014: if-nez v7, 0036 // +0022
0016: invoke-static {}, Ljava/lang/System;.currentTimeMillis:()J // REF
0019: move-result-wide v2
001a: const-wide v4, #double 2.98811e-315 // #00000000240c8400
001f: sub-long v2, v2, v4
0021: const/4 v1, #int 0 // #0
0022: if-ge v1, v7, 0036 // +0014
0024: aget-object v6, v0, v1
0026: invoke-virtual {v6}, Ljava/io/File;.lastModified:()J // REF
0029: move-result-wide v4
002a: cmp-long v8, v4, v2
002c: if-ltz v8, 002f // +0003
002e: goto 0033 // +0005
002f: invoke-virtual {v6}, Ljava/io/File;.delete:()Z // REF
0032: move-result v8
0033: add-int/lit8 v1, v1, #int 1 // #01
0035: goto 0022 // -0013
0036: return-void
```

## sResolveLogPath()Ljava/lang/String;

```text
0000: new-instance v0, Ljava/util/Date; // REF
0002: invoke-direct {v0}, Ljava/util/Date;.<init>:()V // REF
0005: new-instance v1, Ljava/text/SimpleDateFormat; // REF
0007: const-string v2, "yyyy-MM-dd-HHmm" // REF
0009: invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;.<init>:(Ljava/lang/String;)V // REF
000c: invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;.format:(Ljava/util/Date;)Ljava/lang/String; // REF
000f: move-result-object v0
0010: new-instance v1, Ljava/lang/StringBuilder; // REF
0012: invoke-direct {v1}, Ljava/lang/StringBuilder;.<init>:()V // REF
0015: const-string v2, "/sdcard/Download/sr/log/sr_full_log_" // REF
0017: invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
001a: invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
001d: const-string v2, ".txt" // REF
001f: invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0022: invoke-virtual {v1}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0025: move-result-object v0
0026: new-instance v1, Ljava/io/File; // REF
0028: invoke-direct {v1, v0}, Ljava/io/File;.<init>:(Ljava/lang/String;)V // REF
002b: invoke-virtual {v1}, Ljava/io/File;.length:()J // REF
002e: move-result-wide v2
002f: const-wide v4, #double 2.47033e-317 // #00000000004c4b40
0034: cmp-long v6, v2, v4
0036: if-lez v6, 005e // +0028
0038: new-instance v1, Ljava/util/Date; // REF
003a: invoke-direct {v1}, Ljava/util/Date;.<init>:()V // REF
003d: new-instance v2, Ljava/text/SimpleDateFormat; // REF
003f: const-string v3, "yyyy-MM-dd-HHmmss" // REF
0041: invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;.<init>:(Ljava/lang/String;)V // REF
0044: invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;.format:(Ljava/util/Date;)Ljava/lang/String; // REF
0047: move-result-object v1
0048: new-instance v2, Ljava/lang/StringBuilder; // REF
004a: invoke-direct {v2}, Ljava/lang/StringBuilder;.<init>:()V // REF
004d: const-string v3, "/sdcard/Download/sr/log/sr_full_log_" // REF
004f: invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0052: invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0055: const-string v1, ".txt" // REF
0057: invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
005a: invoke-virtual {v2}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
005d: move-result-object v0
005e: new-instance v1, Ljava/io/File; // REF
0060: invoke-direct {v1, v0}, Ljava/io/File;.<init>:(Ljava/lang/String;)V // REF
0063: invoke-virtual {v1}, Ljava/io/File;.getParentFile:()Ljava/io/File; // REF
0066: move-result-object v1
0067: invoke-virtual {v1}, Ljava/io/File;.mkdirs:()Z // REF
006a: move-result v2
006b: return-object v0
```

## sSrFrameTick()V

```text
0000: const/4 v1, #int 0 // #0
0001: const/16 v2, #int 0 // #0
0003: const/4 v3, #int 0 // #0
0004: sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sSrFileLogOn:Z // REF
0006: if-eqz v0, 0017 // +0011
0008: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSrFrameCnt:I // REF
000a: add-int/lit8 v1, v1, #int 1 // #01
000c: sput v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSrFrameCnt:I // REF
000e: const/16 v2, #int 20 // #14
0010: rem-int v3, v1, v2
0012: if-nez v3, 0017 // +0005
0014: invoke-direct {v4}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.logSRFull:()V // REF
0017: return-void
```

## setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

```text
0000: iget-object v0, v9, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;.timestamp:Ljava/lang/Long; // REF
0002: invoke-virtual {v0}, Ljava/lang/Long;.longValue:()J // REF
0005: move-result-wide v0
0006: iput-wide v0, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.timestamp:J // REF
0008: iget-object v0, v9, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;.laneData:Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array; // REF
000a: const/4 v1, #int 0 // #0
000b: if-eqz v0, 00e3 // +00d8
000d: iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_LaneDataProperties_Array;.data:[Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct; // REF
000f: if-eqz v0, 00e3 // +00d4
0011: array-length v2, v0
0012: new-array v3, v2, [B // REF
0014: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneState:[B // REF
0016: new-array v3, v2, [B // REF
0018: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneColor:[B // REF
001a: new-array v3, v2, [B // REF
001c: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneType:[B // REF
001e: new-array v3, v2, [B // REF
0020: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneID:[B // REF
0022: new-array v3, v2, [F // REF
0024: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC0:[F // REF
0026: new-array v3, v2, [F // REF
0028: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC1:[F // REF
002a: new-array v3, v2, [F // REF
002c: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC2:[F // REF
002e: new-array v3, v2, [F // REF
0030: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC3:[F // REF
0032: new-array v3, v2, [F // REF
0034: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneWidth:[F // REF
0036: new-array v3, v2, [F // REF
0038: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneLineWidth:[F // REF
003a: new-array v3, v2, [F // REF
003c: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneStartX:[F // REF
003e: new-array v3, v2, [F // REF
0040: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneStartY:[F // REF
0042: new-array v3, v2, [F // REF
0044: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndX:[F // REF
0046: new-array v3, v2, [F // REF
0048: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndY:[F // REF
004a: move v3, v1
004b: if-ge v3, v2, 00e3 // +0098
004d: aget-object v4, v0, v3
004f: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneState:[B // REF
0051: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_state:Ljava/lang/Byte; // REF
0053: invoke-virtual {v6}, Ljava/lang/Byte;.byteValue:()B // REF
0056: move-result v6
0057: aput-byte v6, v5, v3
0059: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneColor:[B // REF
005b: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_color:Ljava/lang/Byte; // REF
005d: invoke-virtual {v6}, Ljava/lang/Byte;.byteValue:()B // REF
0060: move-result v6
0061: aput-byte v6, v5, v3
0063: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneType:[B // REF
0065: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_type:Ljava/lang/Byte; // REF
0067: invoke-virtual {v6}, Ljava/lang/Byte;.byteValue:()B // REF
006a: move-result v6
006b: aput-byte v6, v5, v3
006d: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneID:[B // REF
006f: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_ID:Ljava/lang/Byte; // REF
0071: invoke-virtual {v6}, Ljava/lang/Byte;.byteValue:()B // REF
0074: move-result v6
0075: aput-byte v6, v5, v3
0077: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC0:[F // REF
0079: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_equation_C0:Ljava/lang/Float; // REF
007b: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
007e: move-result v6
007f: aput v6, v5, v3
0081: if-nez v3, 0085 // +0004
0083: sput v6, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sLaneC0:F // REF
0085: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC1:[F // REF
0087: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_equation_C1:Ljava/lang/Float; // REF
0089: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
008c: move-result v6
008d: aput v6, v5, v3
008f: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC2:[F // REF
0091: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_equation_C2:Ljava/lang/Float; // REF
0093: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
0096: move-result v6
0097: aput v6, v5, v3
0099: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEquationC3:[F // REF
009b: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_equation_C3:Ljava/lang/Float; // REF
009d: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
00a0: move-result v6
00a1: aput v6, v5, v3
00a3: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneWidth:[F // REF
00a5: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.laneWidth:Ljava/lang/Float; // REF
00a7: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
00aa: move-result v6
00ab: aput v6, v5, v3
00ad: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneLineWidth:[F // REF
00af: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.laneLineWidth:Ljava/lang/Float; // REF
00b1: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
00b4: move-result v6
00b5: aput v6, v5, v3
00b7: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneStartX:[F // REF
00b9: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_start_X:Ljava/lang/Float; // REF
00bb: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
00be: move-result v6
00bf: aput v6, v5, v3
00c1: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneStartY:[F // REF
00c3: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_start_Y:Ljava/lang/Float; // REF
00c5: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
00c8: move-result v6
00c9: aput v6, v5, v3
00cb: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndX:[F // REF
00cd: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_end_X:Ljava/lang/Float; // REF
00cf: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
00d2: move-result v6
00d3: aput v6, v5, v3
00d5: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.laneEndY:[F // REF
00d7: iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_LaneData_Struct;.lane_end_Y:Ljava/lang/Float; // REF
00d9: invoke-virtual {v4}, Ljava/lang/Float;.floatValue:()F // REF
00dc: move-result v4
00dd: aput v4, v5, v3
00df: add-int/lit8 v3, v3, #int 1 // #01
00e1: goto/16 004b // -0096
00e3: iget-object v0, v9, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;.dynamicSRData:Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array; // REF
00e5: if-eqz v0, 01a1 // +00bc
00e7: iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Array;.data:[Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct; // REF
00e9: if-eqz v0, 01a1 // +00b8
00eb: array-length v2, v0
00ec: new-array v3, v2, [I // REF
00ee: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.id:[I // REF
00f0: new-array v3, v2, [B // REF
00f2: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.type:[B // REF
00f4: new-array v3, v2, [B // REF
00f6: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.brakeLightStatus:[B // REF
00f8: new-array v3, v2, [B // REF
00fa: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.carLightStatus:[B // REF
00fc: new-array v3, v2, [F // REF
00fe: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.x:[F // REF
0100: new-array v3, v2, [F // REF
0102: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.y:[F // REF
0104: new-array v3, v2, [F // REF
0106: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.z:[F // REF
0108: new-array v3, v2, [F // REF
010a: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.length:[F // REF
010c: new-array v3, v2, [F // REF
010e: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.width:[F // REF
0110: new-array v3, v2, [F // REF
0112: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.height:[F // REF
0114: new-array v3, v2, [F // REF
0116: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.heading:[F // REF
0118: new-array v3, v2, [I // REF
011a: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.isHighlight:[I // REF
011c: move v3, v1
011d: if-ge v3, v2, 01a1 // +0084
011f: aget-object v4, v0, v3
0121: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.id:[I // REF
0123: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;.id:Ljava/lang/Integer; // REF
0125: invoke-virtual {v6}, Ljava/lang/Integer;.intValue:()I // REF
0128: move-result v6
0129: aput v6, v5, v3
012b: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.type:[B // REF
012d: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;.type:Ljava/lang/Byte; // REF
012f: invoke-virtual {v6}, Ljava/lang/Byte;.byteValue:()B // REF
0132: move-result v6
0133: aput-byte v6, v5, v3
0135: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.brakeLightStatus:[B // REF
0137: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;.brakeLightStatus:Ljava/lang/Byte; // REF
0139: invoke-virtual {v6}, Ljava/lang/Byte;.byteValue:()B // REF
013c: move-result v6
013d: aput-byte v6, v5, v3
013f: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.carLightStatus:[B // REF
0141: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;.carLightStatus:Ljava/lang/Byte; // REF
0143: invoke-virtual {v6}, Ljava/lang/Byte;.byteValue:()B // REF
0146: move-result v6
0147: aput-byte v6, v5, v3
0149: iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;.localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct; // REF
014b: iget-object v6, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.x:[F // REF
014d: iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_X:Ljava/lang/Float; // REF
014f: invoke-virtual {v7}, Ljava/lang/Float;.floatValue:()F // REF
0152: move-result v7
0153: aput v7, v6, v3
0155: iget-object v6, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.y:[F // REF
0157: iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_Y:Ljava/lang/Float; // REF
0159: invoke-virtual {v7}, Ljava/lang/Float;.floatValue:()F // REF
015c: move-result v7
015d: aput v7, v6, v3
015f: iget-object v6, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.z:[F // REF
0161: iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_Z:Ljava/lang/Float; // REF
0163: invoke-virtual {v5}, Ljava/lang/Float;.floatValue:()F // REF
0166: move-result v5
0167: aput v5, v6, v3
0169: iget-object v5, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;.obSize:Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct; // REF
016b: iget-object v6, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.length:[F // REF
016d: iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;.obSize_length:Ljava/lang/Float; // REF
016f: invoke-virtual {v7}, Ljava/lang/Float;.floatValue:()F // REF
0172: move-result v7
0173: aput v7, v6, v3
0175: iget-object v6, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.width:[F // REF
0177: iget-object v7, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;.obSize_width:Ljava/lang/Float; // REF
0179: invoke-virtual {v7}, Ljava/lang/Float;.floatValue:()F // REF
017c: move-result v7
017d: aput v7, v6, v3
017f: iget-object v6, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.height:[F // REF
0181: iget-object v5, v5, Lap_datatype_package/datatypes/ics/IDT_ObSize_Struct;.obSize_height:Ljava/lang/Float; // REF
0183: invoke-virtual {v5}, Ljava/lang/Float;.floatValue:()F // REF
0186: move-result v5
0187: aput v5, v6, v3
0189: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.heading:[F // REF
018b: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;.heading:Ljava/lang/Float; // REF
018d: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
0190: move-result v6
0191: aput v6, v5, v3
0193: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.isHighlight:[I // REF
0195: iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_DynamicSRObject_Struct;.isHighlight:Ljava/lang/Integer; // REF
0197: invoke-virtual {v4}, Ljava/lang/Integer;.intValue:()I // REF
019a: move-result v4
019b: aput v4, v5, v3
019d: add-int/lit8 v3, v3, #int 1 // #01
019f: goto/16 011d // -0082
01a1: iget-object v0, v9, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;.staticSRData:Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array; // REF
01a3: if-eqz v0, 01fe // +005b
01a5: iget-object v0, v0, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Array;.data:[Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct; // REF
01a7: if-eqz v0, 01fe // +0057
01a9: array-length v2, v0
01aa: new-array v3, v2, [I // REF
01ac: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_id:[I // REF
01ae: new-array v3, v2, [B // REF
01b0: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_type:[B // REF
01b2: new-array v3, v2, [F // REF
01b4: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_x:[F // REF
01b6: new-array v3, v2, [F // REF
01b8: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_y:[F // REF
01ba: new-array v3, v2, [F // REF
01bc: iput-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_z:[F // REF
01be: move v3, v1
01bf: if-ge v3, v2, 01fe // +003f
01c1: aget-object v4, v0, v3
01c3: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_id:[I // REF
01c5: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;.id:Ljava/lang/Integer; // REF
01c7: invoke-virtual {v6}, Ljava/lang/Integer;.intValue:()I // REF
01ca: move-result v6
01cb: aput v6, v5, v3
01cd: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_type:[B // REF
01cf: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;.type:Ljava/lang/Byte; // REF
01d1: invoke-virtual {v6}, Ljava/lang/Byte;.byteValue:()B // REF
01d4: move-result v6
01d5: aput-byte v6, v5, v3
01d7: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_x:[F // REF
01d9: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;.localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct; // REF
01db: iget-object v6, v6, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_X:Ljava/lang/Float; // REF
01dd: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
01e0: move-result v6
01e1: aput v6, v5, v3
01e3: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_y:[F // REF
01e5: iget-object v6, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;.localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct; // REF
01e7: iget-object v6, v6, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_Y:Ljava/lang/Float; // REF
01e9: invoke-virtual {v6}, Ljava/lang/Float;.floatValue:()F // REF
01ec: move-result v6
01ed: aput v6, v5, v3
01ef: iget-object v5, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_z:[F // REF
01f1: iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_StaticSRObject_Struct;.localPose:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct; // REF
01f3: iget-object v4, v4, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_Z:Ljava/lang/Float; // REF
01f5: invoke-virtual {v4}, Ljava/lang/Float;.floatValue:()F // REF
01f8: move-result v4
01f9: aput v4, v5, v3
01fb: add-int/lit8 v3, v3, #int 1 // #01
01fd: goto 01bf // -003e
01fe: iget-object v9, v9, Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;.decisionInfo:Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_Array; // REF
0200: if-eqz v9, 026c // +006c
0202: iget-object v9, v9, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_Array;.data:[Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct; // REF
0204: if-eqz v9, 026c // +0068
0206: array-length v0, v9
0207: new-array v2, v0, [F // REF
0209: iput-object v2, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
020b: new-array v2, v0, [F // REF
020d: iput-object v2, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_y:[F // REF
020f: new-array v2, v0, [F // REF
0211: iput-object v2, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_z:[F // REF
0213: new-array v2, v0, [F // REF
0215: sput-object v2, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiX:[F // REF
0217: new-array v2, v0, [F // REF
0219: sput-object v2, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiY:[F // REF
021b: sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiN:I // REF
021d: const/4 v3, #int 0 // #0
021e: sput-boolean v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sUseDecisionInfo:Z // REF
0220: if-ge v1, v0, 0272 // +0052
0222: aget-object v2, v9, v1
0224: if-lez v1, 0243 // +001f
0226: iget-object v3, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_X:Ljava/lang/Float; // REF
0228: invoke-virtual {v3}, Ljava/lang/Float;.floatValue:()F // REF
022b: move-result v3
022c: float-to-double v3, v3
022d: const-wide/16 v5, #int 0 // #0
022f: invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;.compare:(DD)I // REF
0232: move-result v3
0233: if-nez v3, 0243 // +0010
0235: iget-object v3, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_Y:Ljava/lang/Float; // REF
0237: invoke-virtual {v3}, Ljava/lang/Float;.floatValue:()F // REF
023a: move-result v3
023b: float-to-double v3, v3
023c: invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;.compare:(DD)I // REF
023f: move-result v3
0240: if-nez v3, 0243 // +0003
0242: goto 0269 // +0027
0243: iget-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
0245: iget-object v4, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_X:Ljava/lang/Float; // REF
0247: invoke-virtual {v4}, Ljava/lang/Float;.floatValue:()F // REF
024a: move-result v4
024b: aput v4, v3, v1
024d: sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiX:[F // REF
024f: aput v4, v3, v1
0251: iget-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_y:[F // REF
0253: iget-object v4, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_Y:Ljava/lang/Float; // REF
0255: invoke-virtual {v4}, Ljava/lang/Float;.floatValue:()F // REF
0258: move-result v4
0259: aput v4, v3, v1
025b: sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiY:[F // REF
025d: aput v4, v3, v1
025f: iget-object v3, v8, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_z:[F // REF
0261: iget-object v2, v2, Lap_datatype_package/datatypes/ics/IDT_PosCoordLocal_struct;.posCoordLoca_Z:Ljava/lang/Float; // REF
0263: invoke-virtual {v2}, Ljava/lang/Float;.floatValue:()F // REF
0266: move-result v2
0267: aput v2, v3, v1
0269: add-int/lit8 v1, v1, #int 1 // #01
026b: goto 0220 // -004b
026c: const/4 v0, #int 0 // #0
026d: sput-boolean v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sUseDecisionInfo:Z // REF
026f: sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiN:I // REF
0271: goto 0272 // +0001
0272: invoke-direct {v8}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.makeDecisionPts:()V // REF
0275: invoke-static {}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.ssLogGeom:()V // REF
0278: return-void
```

## ssLogGeom()V

```text
0000: sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSrFrameCnt:I // REF
0002: rem-int/lit8 v0, v0, #int 20 // #14
0004: if-nez v0, 007a // +0076
0006: new-instance v0, Ljava/lang/StringBuilder; // REF
0008: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
000b: const-string v1, "bandC0=" // REF
000d: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0010: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC0:F // REF
0012: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0015: const-string v1, " bandC1=" // REF
0017: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
001a: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC1:F // REF
001c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
001f: const-string v1, " bandC2=" // REF
0021: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0024: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC2:F // REF
0026: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0029: const-string v1, " bandC3=" // REF
002b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
002e: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sBandC3:F // REF
0030: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
0033: const-string v1, " laneC0=" // REF
0035: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0038: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sLaneC0:F // REF
003a: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(F)Ljava/lang/StringBuilder; // REF
003d: const-string v1, " gridLo=" // REF
003f: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0042: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridLo:I // REF
0044: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0047: const-string v1, " gridHi=" // REF
0049: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
004c: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridHi:I // REF
004e: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0051: const-string v1, " diN=" // REF
0053: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0056: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sDiN:I // REF
0058: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
005b: const-string v1, " holdCnt=" // REF
005d: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0060: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sHoldCnt:I // REF
0062: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0065: const-string v1, " sobHit=" // REF
0067: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
006a: sget-boolean v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSobHit:Z // REF
006c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
006f: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0072: move-result-object v0
0073: const-string v1, "geom" // REF
0075: invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLog:(Ljava/lang/String;Ljava/lang/String;)V // REF
0078: goto 007a // +0002
0079: move-exception v0
007a: return-void
```

## v19GridClip(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V

```text
0000: const/4 v0, #int 0 // #0
0001: sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridLo:I // REF
0003: sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridHi:I // REF
0005: iget-object v1, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_x:[F // REF
0007: if-eqz v1, 00ec // +00e5
0009: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_y:[F // REF
000b: if-eqz v2, 00ec // +00e1
000d: iget-object v3, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_type:[B // REF
000f: if-eqz v3, 00ec // +00dd
0011: iget-object v4, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.s_z:[F // REF
0013: if-eqz v4, 00ec // +00d9
0015: array-length v5, v1
0016: array-length v6, v2
0017: if-ne v5, v6, 00ec // +00d5
0019: array-length v6, v3
001a: if-le v5, v6, 00ec // +00d2
001c: array-length v6, v4
001d: if-le v5, v6, 00ec // +00cf
001f: const/4 v6, #int 0 // #0
0020: if-ge v6, v5, 00a8 // +0088
0022: aget v7, v1, v6
0024: const v0, #float 2 // #40000000
0027: cmpl-float v0, v7, v0
0029: if-lez v0, 00a4 // +007b
002b: const v0, #float 120 // #42f00000
002e: cmpg-float v0, v7, v0
0030: if-gez v0, 00a4 // +0074
0032: aget-byte v8, v3, v6
0034: aget v9, v2, v6
0036: const v10, #float 5 // #40a00000
0039: cmpl-float v0, v9, v10
003b: if-lez v0, 0042 // +0007
003d: cmpg-float v0, v9, v10
003f: if-gez v0, 00a4 // +0065
0041: goto 0047 // +0006
0042: neg-float v9, v9
0043: cmpl-float v0, v9, v10
0045: if-lez v0, 00a4 // +005f
0047: aget v9, v4, v6
0049: const v0, #float 0.5 // #3f000000
004c: cmpl-float v0, v9, v0
004e: if-lez v0, 00a4 // +0056
0050: const/16 v0, #int 15 // #f
0052: if-ne v8, v0, 0058 // +0006
0054: const v9, #float 8 // #41000000
0057: goto 005b // +0004
0058: const v9, #float 2 // #40000000
005b: const v14, #float 0.25 // #3e800000
005e: const/4 v4, #int 0 // #0
005f: int-to-float v10, v4
0060: cmpl-float v0, v10, v9
0062: if-gez v0, 00a4 // +0042
0064: const v0, #float 0.5 // #3f000000
0067: mul-float/2addr v9, v0
0068: sub-float v11, v7, v9
006a: add-float/2addr v11, v10
006b: const v0, #float 4.8 // #4099999a
006e: cmpl-float v0, v11, v0
0070: if-lez v0, 00a2 // +0032
0072: const v0, #float 120 // #42f00000
0075: cmpg-float v0, v11, v0
0077: if-gez v0, 00a2 // +002b
0079: const v8, #float 2 // #40000000
007c: const v0, #float 4.8 // #4099999a
007f: sub-float v12, v11, v0
0081: div-float/2addr v12, v8
0082: float-to-int v12, v12
0083: const/16 v13, #int 0 // #0
0085: if-ltz v12, 00a2 // +001d
0087: const/16 v13, #int 32 // #20
0089: const/16 v14, #int 31 // #1f
008b: if-ge v12, v13, 0097 // +000c
008d: and-int/lit8 v13, v12, #int 31 // #1f
008f: sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridLo:I // REF
0091: shl-int v13, v13, v13
0093: or-int/2addr v0, v13
0094: sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridLo:I // REF
0096: goto 00a2 // +000c
0097: add-int/lit8 v12, v12, #int -32 // #e0
0099: and-int/lit8 v13, v12, #int 31 // #1f
009b: sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridHi:I // REF
009d: shl-int v13, v13, v13
009f: or-int/2addr v0, v13
00a0: sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridHi:I // REF
00a2: add-float/2addr v10, v14
00a3: goto 0060 // -0043
00a4: add-int/lit8 v6, v6, #int 1 // #01
00a6: goto/16 0020 // -0086
00a8: sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridLo:I // REF
00aa: sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridHi:I // REF
00ac: or-int/2addr v0, v1
00ad: if-nez v0, 00b0 // +0003
00af: goto 00d6 // +0027
00b0: iget-object v1, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
00b2: iget-object v2, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_y:[F // REF
00b4: const/4 v3, #int 0 // #0
00b5: const/16 v4, #int 64 // #40
00b7: if-ge v3, v4, 00d6 // +001f
00b9: const/16 v4, #int 32 // #20
00bb: if-ge v3, v4, 00c4 // +0009
00bd: sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridLo:I // REF
00bf: and-int/lit8 v5, v3, #int 31 // #1f
00c1: shl-int v5, v5, v5
00c3: goto 00cc // +0009
00c4: add-int/lit8 v5, v3, #int -32 // #e0
00c6: and-int/lit8 v5, v5, #int 31 // #1f
00c8: sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sGridHi:I // REF
00ca: shl-int v5, v5, v5
00cc: and-int/2addr v4, v5
00cd: if-eqz v4, 00d3 // +0006
00cf: aget v6, v1, v3
00d1: aput v6, v1, v3
00d3: add-int/lit8 v3, v3, #int 1 // #01
00d5: goto 00b5 // -0020
00d6: iget-object v0, v15, Lcom/hozonauto/sr/unity/data/EnvironmentData;.n_x:[F // REF
00d8: const/16 v1, #int 63 // #3f
00da: aget v2, v0, v1
00dc: const v3, #float 0 // #00000000
00df: sub-float v4, v2, v3
00e1: const v5, #float 130 // #43020000
00e4: cmpl-float v6, v4, v5
00e6: if-lez v6, 00ec // +0006
00e8: add-float v2, v3, v5
00ea: aput v2, v0, v1
00ec: return-void
```
