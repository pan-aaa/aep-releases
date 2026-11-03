# Lcom/hozonauto/adas/AdasToSysUIDispatcher;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## isDisable()Z

```text
0000: sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0002: if-eqz v0, 0006 // +0004
0004: const/4 v0, #int 0 // #0
0005: return v0
0006: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isMapFullScreenEnable:()Z // REF
0009: move-result v0
000a: if-eqz v0, 0013 // +0009
000c: sget-boolean v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.mIsConnected:Z // REF
000e: if-nez v0, 0011 // +0003
0010: goto 0013 // +0003
0011: const/4 v0, #int 0 // #0
0012: goto 0014 // +0002
0013: const/4 v0, #int 1 // #1
0014: return v0
```

## setIconSpeed(Ljava/lang/String;I)V

```text
0000: invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.isDisable:()Z // REF
0003: move-result v0
0004: const-string v1, "AdasOuterDispatcher" // REF
0006: if-eqz v0, 000e // +0008
0008: const-string v3, "setIconSpeed isDisable()" // REF
000a: invoke-static {v1, v3}, Lcom/hozonauto/commonbase/log/LogUtils;.w:(Ljava/lang/String;Ljava/lang/String;)V // REF
000d: return-void
000e: invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;.isSrCarCardStatus:()Z // REF
0011: move-result v0
0012: sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0014: if-nez v2, 0018 // +0004
0016: if-nez v0, 003c // +0026
0018: invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.getInstance:()Lcom/hozonauto/systemuilib/manager/SystemUILibManager; // REF
001b: move-result-object v0
001c: invoke-virtual {v0, v3, v4}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setSpeed:(Ljava/lang/String;I)V // REF
001f: new-instance v0, Ljava/lang/StringBuilder; // REF
0021: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0024: const-string v2, "setIconSpeed type:" // REF
0026: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0029: invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
002c: const-string v3, " ,speed:" // REF
002e: invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0031: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0034: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0037: move-result-object v3
0038: invoke-static {v1, v3}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
003b: goto 0041 // +0006
003c: const-string v3, "setIconSpeed !SplitUtil.isMapFullScreen()" // REF
003e: invoke-static {v1, v3}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0041: return-void
```

## setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

```text
0000: invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.isDisable:()Z // REF
0003: move-result v0
0004: const-string v1, "AdasOuterDispatcher" // REF
0006: if-eqz v0, 000e // +0008
0008: const-string v3, "setIconStatusAndVisible isDisable" // REF
000a: invoke-static {v1, v3}, Lcom/hozonauto/commonbase/log/LogUtils;.w:(Ljava/lang/String;Ljava/lang/String;)V // REF
000d: return-void
000e: sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0010: if-eqz v0, 001b // +000b
0012: const-string v0, "type_acc" // REF
0014: invoke-virtual {v3, v0}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0017: move-result v0
0018: if-eqz v0, 001b // +0003
001a: const/4 v5, #int 1 // #1
001b: invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;.isSrCarCardStatus:()Z // REF
001e: move-result v0
001f: sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0021: if-nez v2, 0025 // +0004
0023: if-nez v0, 0058 // +0035
0025: new-instance v0, Ljava/lang/StringBuilder; // REF
0027: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
002a: const-string v2, "setIconStatusAndVisible type:" // REF
002c: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
002f: invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0032: const-string v2, " ,status:" // REF
0034: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0037: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
003a: const-string v2, " ,visible:" // REF
003c: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
003f: invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0042: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0045: move-result-object v0
0046: invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0049: invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.getInstance:()Lcom/hozonauto/systemuilib/manager/SystemUILibManager; // REF
004c: move-result-object v0
004d: invoke-virtual {v0, v3, v4}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setStatus:(Ljava/lang/String;Ljava/lang/String;)V // REF
0050: invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.getInstance:()Lcom/hozonauto/systemuilib/manager/SystemUILibManager; // REF
0053: move-result-object v4
0054: invoke-virtual {v4, v3, v5}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setVisible:(Ljava/lang/String;Z)V // REF
0057: goto 005d // +0006
0058: const-string v3, "setIconStatusAndVisible !SplitUtil.isMapFullScreen()" // REF
005a: invoke-static {v1, v3}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
005d: return-void
```

## setIconVisible(Ljava/lang/String;Z)V

```text
0000: invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.isDisable:()Z // REF
0003: move-result v0
0004: const-string v1, "AdasOuterDispatcher" // REF
0006: if-eqz v0, 000e // +0008
0008: const-string v3, "setIconVisible isDisable()" // REF
000a: invoke-static {v1, v3}, Lcom/hozonauto/commonbase/log/LogUtils;.w:(Ljava/lang/String;Ljava/lang/String;)V // REF
000d: return-void
000e: sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0010: if-eqz v0, 001b // +000b
0012: const-string v0, "type_acc" // REF
0014: invoke-virtual {v3, v0}, Ljava/lang/String;.equals:(Ljava/lang/Object;)Z // REF
0017: move-result v0
0018: if-eqz v0, 001b // +0003
001a: const/4 v4, #int 1 // #1
001b: new-instance v0, Ljava/lang/StringBuilder; // REF
001d: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0020: const-string v2, "setIconVisible type:" // REF
0022: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0025: invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0028: const-string v2, " ,visible:" // REF
002a: invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
002d: invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0030: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0033: move-result-object v0
0034: invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0037: invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.getInstance:()Lcom/hozonauto/systemuilib/manager/SystemUILibManager; // REF
003a: move-result-object v0
003b: invoke-virtual {v0, v3, v4}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;.setVisible:(Ljava/lang/String;Z)V // REF
003e: return-void
```
