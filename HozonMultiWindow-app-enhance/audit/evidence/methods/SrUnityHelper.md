# Lcom/hozonauto/sr/util/SrUnityHelper;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## sendCarPropertyValue(Landroid/car/hardware/CarPropertyValue;)V

```text
0000: invoke-virtual {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;.isInit:()Z // REF
0003: move-result v0
0004: if-nez v0, 0007 // +0003
0006: return-void
0007: invoke-virtual {v5}, Landroid/car/hardware/CarPropertyValue;.getPropertyId:()I // REF
000a: move-result v0
000b: const v1, #float 6.50631e-19 // #21400844
000e: if-eq v0, v1, 00ad // +009f
0010: iget-object v1, v4, Lcom/hozonauto/sr/util/SrUnityHelper;.carPortIdList:Ljava/util/ArrayList; // REF
0012: if-eqz v1, 0057 // +0045
0014: invoke-static {v0}, Ljava/lang/Integer;.valueOf:(I)Ljava/lang/Integer; // REF
0017: move-result-object v2
0018: invoke-virtual {v1, v2}, Ljava/util/ArrayList;.contains:(Ljava/lang/Object;)Z // REF
001b: move-result v1
001c: if-eqz v1, 0057 // +003b
001e: invoke-virtual {v5}, Landroid/car/hardware/CarPropertyValue;.getValue:()Ljava/lang/Object; // REF
0021: move-result-object v5
0022: check-cast v5, [F // REF
0024: iget-object v1, v4, Lcom/hozonauto/sr/util/SrUnityHelper;.carPortIdList:Ljava/util/ArrayList; // REF
0026: invoke-static {v0}, Ljava/lang/Integer;.valueOf:(I)Ljava/lang/Integer; // REF
0029: move-result-object v0
002a: invoke-virtual {v1, v0}, Ljava/util/ArrayList;.indexOf:(Ljava/lang/Object;)I // REF
002d: move-result v0
002e: add-int/lit8 v0, v0, #int 1 // #01
0030: int-to-byte v0, v0
0031: sget-object v1, Lcom/hozonauto/sr/util/SrUnityHelper;.TAG:Ljava/lang/String; // REF
0033: new-instance v2, Ljava/lang/StringBuilder; // REF
0035: invoke-direct {v2}, Ljava/lang/StringBuilder;.<init>:()V // REF
0038: const-string v3, "slotId: " // REF
003a: invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
003d: invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0040: const-string v3, " carPortInfo: " // REF
0042: invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0045: invoke-static {v5}, Ljava/util/Arrays;.toString:([F)Ljava/lang/String; // REF
0048: move-result-object v3
0049: invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
004c: invoke-virtual {v2}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
004f: move-result-object v2
0050: invoke-static {v1, v2}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
0053: invoke-virtual {v4, v0, v5}, Lcom/hozonauto/sr/util/SrUnityHelper;.sendCarPortToUnity:(B[F)V // REF
0056: goto 00ad // +0057
0057: new-instance v1, Lcom/hozonauto/sr/unity/data/CarAdasValue; // REF
0059: invoke-direct {v1}, Lcom/hozonauto/sr/unity/data/CarAdasValue;.<init>:()V // REF
005c: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isEp32:()Z // REF
005f: move-result v2
0060: if-eqz v2, 006d // +000d
0062: invoke-virtual {v5}, Landroid/car/hardware/CarPropertyValue;.getValue:()Ljava/lang/Object; // REF
0065: move-result-object v0
0066: invoke-virtual {v0}, Ljava/lang/Object;.toString:()Ljava/lang/String; // REF
0069: move-result-object v0
006a: iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mValue:Ljava/lang/String; // REF
006c: goto 0081 // +0015
006d: const v2, #float 6.50605e-19 // #2140064e
0070: if-ne v0, v2, 0077 // +0007
0072: const-string v0, "1" // REF
0074: iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mValue:Ljava/lang/String; // REF
0076: goto 0081 // +000b
0077: invoke-virtual {v5}, Landroid/car/hardware/CarPropertyValue;.getValue:()Ljava/lang/Object; // REF
007a: move-result-object v0
007b: invoke-virtual {v0}, Ljava/lang/Object;.toString:()Ljava/lang/String; // REF
007e: move-result-object v0
007f: iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mValue:Ljava/lang/String; // REF
0081: invoke-virtual {v5}, Landroid/car/hardware/CarPropertyValue;.getTimestamp:()J // REF
0084: move-result-wide v2
0085: iput-wide v2, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mTimestamp:J // REF
0087: invoke-virtual {v5}, Landroid/car/hardware/CarPropertyValue;.getPropertyId:()I // REF
008a: move-result v0
008b: iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mPropertyId:I // REF
008d: invoke-virtual {v5}, Landroid/car/hardware/CarPropertyValue;.getAreaId:()I // REF
0090: move-result v0
0091: iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mAreaId:I // REF
0093: invoke-virtual {v5}, Landroid/car/hardware/CarPropertyValue;.getStatus:()I // REF
0096: move-result v5
0097: iput v5, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mStatus:I // REF
0099: new-instance v5, Lcom/hozonauto/bridge/bean/CarMapData; // REF
009b: invoke-direct {v5}, Lcom/hozonauto/bridge/bean/CarMapData;.<init>:()V // REF
009e: const-string v0, "ADAS_SIGNAL" // REF
00a0: iput-object v0, v5, Lcom/hozonauto/bridge/bean/CarMapData;.action:Ljava/lang/String; // REF
00a2: iput-object v1, v5, Lcom/hozonauto/bridge/bean/CarMapData;.canData:Lcom/hozonauto/sr/unity/data/CarAdasValue; // REF
00a4: invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;.getInstance:()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager; // REF
00a7: move-result-object v0
00a8: const-string v1, "SR" // REF
00aa: invoke-virtual {v0, v1, v5}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;.sendData2Unity:(Ljava/lang/String;Ljava/lang/Object;)V // REF
00ad: return-void
```

## sendNnpStateOverride(Ljava/lang/String;)V

```text
0000: invoke-static {v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;.ssLogGate:(Ljava/lang/String;)V // REF
0003: invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;.getInstance:()Lcom/hozonauto/sr/util/SrUnityHelper; // REF
0006: move-result-object v0
0007: invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrUnityHelper;.isInit:()Z // REF
000a: move-result v0
000b: if-eqz v0, 003a // +002f
000d: if-eqz v4, 003a // +002d
000f: new-instance v0, Lcom/hozonauto/sr/unity/data/CarAdasValue; // REF
0011: invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/CarAdasValue;.<init>:()V // REF
0014: iput-object v4, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mValue:Ljava/lang/String; // REF
0016: invoke-static {}, Ljava/lang/System;.currentTimeMillis:()J // REF
0019: move-result-wide v1
001a: iput-wide v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mTimestamp:J // REF
001c: const v1, #float 6.50631e-19 // #21400844
001f: iput v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mPropertyId:I // REF
0021: const/4 v1, #int 0 // #0
0022: iput v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mAreaId:I // REF
0024: iput v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;.mStatus:I // REF
0026: new-instance v1, Lcom/hozonauto/bridge/bean/CarMapData; // REF
0028: invoke-direct {v1}, Lcom/hozonauto/bridge/bean/CarMapData;.<init>:()V // REF
002b: const-string v2, "ADAS_SIGNAL" // REF
002d: iput-object v2, v1, Lcom/hozonauto/bridge/bean/CarMapData;.action:Ljava/lang/String; // REF
002f: iput-object v0, v1, Lcom/hozonauto/bridge/bean/CarMapData;.canData:Lcom/hozonauto/sr/unity/data/CarAdasValue; // REF
0031: invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;.getInstance:()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager; // REF
0034: move-result-object v2
0035: const-string v3, "SR" // REF
0037: invoke-virtual {v2, v3, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;.sendData2Unity:(Ljava/lang/String;Ljava/lang/Object;)V // REF
003a: return-void
```

## sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

```text
0000: invoke-virtual {v5}, Lcom/hozonauto/sr/util/SrUnityHelper;.isInit:()Z // REF
0003: move-result v0
0004: if-nez v0, 0007 // +0003
0006: return-void
0007: if-nez v6, 000a // +0003
0009: return-void
000a: iget-object v0, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData; // REF
000c: if-nez v0, 001c // +0010
000e: new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData; // REF
0010: invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.<init>:()V // REF
0013: iput-object v0, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData; // REF
0015: sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;.TAG:Ljava/lang/String; // REF
0017: const-string v1, "new EnvironmentData one time" // REF
0019: invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
001c: iget-object v0, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData; // REF
001e: invoke-virtual {v0, v6}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.setEnvironmentData:(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V // REF
0021: iget-object v0, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData; // REF
0023: invoke-virtual {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.sSrFrameTick:()V // REF
0026: invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;.getInstance:()Lcom/hozonauto/sr/util/SrEnvDebugUtil; // REF
0029: move-result-object v6
002a: invoke-virtual {v6}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;.isEnvLogEnable:()Z // REF
002d: move-result v6
002e: if-eqz v6, 0045 // +0017
0030: iget-object v6, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData; // REF
0032: invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;.getInstance:()Lcom/hozonauto/sr/util/SrEnvDebugUtil; // REF
0035: move-result-object v0
0036: invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;.isEnvLogType:()Z // REF
0039: move-result v0
003a: invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;.getInstance:()Lcom/hozonauto/sr/util/SrEnvDebugUtil; // REF
003d: move-result-object v1
003e: invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;.isEnvLogFilter:()Z // REF
0041: move-result v1
0042: invoke-virtual {v6, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;.printLog:(ZZ)V // REF
0045: iget-object v6, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mSrData:Lcom/hozonauto/bridge/bean/CarMapData; // REF
0047: if-nez v6, 0057 // +0010
0049: new-instance v6, Lcom/hozonauto/bridge/bean/CarMapData; // REF
004b: invoke-direct {v6}, Lcom/hozonauto/bridge/bean/CarMapData;.<init>:()V // REF
004e: iput-object v6, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mSrData:Lcom/hozonauto/bridge/bean/CarMapData; // REF
0050: sget-object v6, Lcom/hozonauto/sr/util/SrUnityHelper;.TAG:Ljava/lang/String; // REF
0052: const-string v0, "new CarMapData one time" // REF
0054: invoke-static {v6, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.i:(Ljava/lang/String;Ljava/lang/String;)V // REF
0057: iget-object v6, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mSrData:Lcom/hozonauto/bridge/bean/CarMapData; // REF
0059: const-string v0, "ENVIRONMENT_DATA" // REF
005b: iput-object v0, v6, Lcom/hozonauto/bridge/bean/CarMapData;.action:Ljava/lang/String; // REF
005d: iget-object v0, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData; // REF
005f: iput-object v0, v6, Lcom/hozonauto/bridge/bean/CarMapData;.envData:Lcom/hozonauto/sr/unity/data/EnvironmentData; // REF
0061: invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;.getInstance:()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager; // REF
0064: move-result-object v6
0065: iget-object v0, v5, Lcom/hozonauto/sr/util/SrUnityHelper;.mSrData:Lcom/hozonauto/bridge/bean/CarMapData; // REF
0067: const-string v1, "SR" // REF
0069: invoke-virtual {v6, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;.sendData2Unity:(Ljava/lang/String;Ljava/lang/Object;)V // REF
006c: sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sPilotState:I // REF
006e: sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
0070: sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpState:I // REF
0072: sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpIconOn:Z // REF
0074: const/4 v4, #int 2 // #2
0075: if-ne v2, v4, 0078 // +0003
0077: goto 008c // +0015
0078: if-ne v0, v4, 007d // +0005
007a: if-eqz v1, 007d // +0003
007c: goto 008c // +0010
007d: const/4 v4, #int 4 // #4
007e: if-ne v2, v4, 0083 // +0005
0080: if-eqz v3, 0083 // +0003
0082: goto 008c // +000a
0083: const/4 v4, #int 3 // #3
0084: if-ne v0, v4, 008b // +0007
0086: if-eqz v1, 008b // +0005
0088: if-eqz v3, 008b // +0003
008a: goto 008c // +0002
008b: goto 0092 // +0007
008c: const-string v4, "2" // REF
008e: invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;.sendNnpStateOverride:(Ljava/lang/String;)V // REF
0091: goto 0097 // +0006
0092: const-string v4, "0" // REF
0094: invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;.sendNnpStateOverride:(Ljava/lang/String;)V // REF
0097: return-void
```
