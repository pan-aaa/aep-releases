# Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## setRoadLimitSpeed(Ljava/lang/String;)V

```text
0000: iget-object v0, v4, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;.mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding; // REF
0002: if-eqz v0, 0051 // +004f
0004: invoke-static {v5}, Lcom/hozonauto/commonbase/res/utils/StringUtils;.isEmpty:(Ljava/lang/String;)Z // REF
0007: move-result v0
0008: if-eqz v0, 000b // +0003
000a: goto 0051 // +0047
000b: invoke-static {v5}, Ljava/lang/Integer;.parseInt:(Ljava/lang/String;)I // REF
000e: move-result v0
000f: const-string v1, "type_speedlimit" // REF
0011: const/4 v2, #int 0 // #0
0012: if-nez v0, 0022 // +0010
0014: iget-object v5, v4, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;.mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding; // REF
0016: iget-object v5, v5, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;.speedLimitRl:Landroid/widget/RelativeLayout; // REF
0018: const/16 v0, #int 8 // #8
001a: invoke-virtual {v5, v0}, Landroid/widget/RelativeLayout;.setVisibility:(I)V // REF
001d: const/4 v2, #int 0 // #0
001e: invoke-static {v1, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconVisible:(Ljava/lang/String;Z)V // REF
0021: goto 004e // +002d
0022: iget-object v0, v4, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;.mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding; // REF
0024: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;.speedLimitRl:Landroid/widget/RelativeLayout; // REF
0026: invoke-virtual {v0}, Landroid/widget/RelativeLayout;.getVisibility:()I // REF
0029: move-result v0
002a: const/4 v3, #int 1 // #1
002b: if-nez v0, 002f // +0004
002d: move v0, v3
002e: goto 0030 // +0002
002f: move v0, v2
0030: if-nez v0, 003c // +000c
0032: iget-object v0, v4, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;.mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding; // REF
0034: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;.speedLimitRl:Landroid/widget/RelativeLayout; // REF
0036: invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;.setVisibility:(I)V // REF
0039: invoke-static {v1, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconVisible:(Ljava/lang/String;Z)V // REF
003c: iget-object v0, v4, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;.mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding; // REF
003e: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;.navRoadSpeedLimit:Landroid/widget/TextView; // REF
0040: invoke-virtual {v0, v5}, Landroid/widget/TextView;.setText:(Ljava/lang/CharSequence;)V // REF
0043: invoke-static {v5}, Ljava/lang/Integer;.valueOf:(Ljava/lang/String;)Ljava/lang/Integer; // REF
0046: move-result-object v5
0047: invoke-virtual {v5}, Ljava/lang/Integer;.intValue:()I // REF
004a: move-result v5
004b: invoke-static {v5}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setSpeed:(I)V // REF
004e: invoke-direct {v4}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;.showHideRoadCamera:()V // REF
0051: return-void
```
