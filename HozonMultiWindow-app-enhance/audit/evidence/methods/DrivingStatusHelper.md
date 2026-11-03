# Lcom/hozonauto/adas/DrivingStatusHelper;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## updateNnpState(I)V

```text
0000: sput v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpState:I // REF
0002: new-instance v0, Ljava/lang/StringBuilder; // REF
0004: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0007: const-string v1, "updateNnpState state = " // REF
0009: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000c: invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
000f: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0012: move-result-object v0
0013: const-string v1, "Intelli_Helper" // REF
0015: invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0018: packed-switch v3, 0000003a // +00000022
001b: goto 002f // +0014
001c: const/4 v3, #int 4 // #4
001d: iput v3, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurNNPStatus:I // REF
001f: goto 002f // +0010
0020: const/4 v3, #int 3 // #3
0021: iput v3, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurNNPStatus:I // REF
0023: goto 002f // +000c
0024: const/4 v3, #int 2 // #2
0025: iput v3, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurNNPStatus:I // REF
0027: goto 002f // +0008
0028: const/4 v3, #int 1 // #1
0029: iput v3, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurNNPStatus:I // REF
002b: goto 002f // +0004
002c: const/4 v3, #int 0 // #0
002d: iput v3, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurNNPStatus:I // REF
002f: const/16 v3, #int 3000 // #bb8
0031: iget v0, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurNNPStatus:I // REF
0033: invoke-virtual {v2, v3, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;.callBackState:(II)V // REF
0036: invoke-virtual {v2}, Lcom/hozonauto/adas/DrivingStatusHelper;.notifyCarLogoStatus:()V // REF
0039: return-void
003a: packed-switch-data (18 units)
```

## updatePilotState(I)V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0005: const-string v1, "updatePilotState state = " // REF
0007: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000a: invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
000d: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0010: move-result-object v0
0011: const-string v1, "Intelli_Helper" // REF
0013: invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0016: if-eqz v3, 0034 // +001e
0018: const/4 v0, #int 1 // #1
0019: if-eq v3, v0, 0031 // +0018
001b: const/4 v0, #int 2 // #2
001c: if-eq v3, v0, 002e // +0012
001e: const/4 v0, #int 3 // #3
001f: if-eq v3, v0, 002b // +000c
0021: const/4 v0, #int 4 // #4
0022: if-eq v3, v0, 0034 // +0012
0024: const/4 v1, #int 5 // #5
0025: if-eq v3, v1, 0028 // +0003
0027: goto 0037 // +0010
0028: iput v0, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurPilotStatus:I // REF
002a: goto 0037 // +000d
002b: iput v0, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurPilotStatus:I // REF
002d: goto 0037 // +000a
002e: iput v0, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurPilotStatus:I // REF
0030: goto 0037 // +0007
0031: iput v0, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurPilotStatus:I // REF
0033: goto 0037 // +0004
0034: const/4 v3, #int 0 // #0
0035: iput v3, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurPilotStatus:I // REF
0037: const/16 v3, #int 2000 // #7d0
0039: iget v0, v2, Lcom/hozonauto/adas/DrivingStatusHelper;.mCurPilotStatus:I // REF
003b: sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sPilotState:I // REF
003d: invoke-virtual {v2, v3, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;.callBackState:(II)V // REF
0040: invoke-virtual {v2}, Lcom/hozonauto/adas/DrivingStatusHelper;.notifyCarLogoStatus:()V // REF
0043: return-void
```
