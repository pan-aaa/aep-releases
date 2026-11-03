# Lcom/hozonauto/adas/view/AdasAccView;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## updateStatus()V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0005: const-string v1, "updateStatus  mAccCurStatus = " // REF
0007: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000a: iget v1, v6, Lcom/hozonauto/adas/view/AdasAccView;.mCurStatus:I // REF
000c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
000f: const-string v1, " mCurPilotStatus = " // REF
0011: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0014: iget v1, v6, Lcom/hozonauto/adas/view/AdasAccView;.mCurPilotStatus:I // REF
0016: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0019: const-string v1, " mCurNnpStatus = " // REF
001b: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
001e: iget v1, v6, Lcom/hozonauto/adas/view/AdasAccView;.mCurNnpStatus:I // REF
0020: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0023: const-string v1, " ,isPilotNnpActive:" // REF
0025: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0028: invoke-direct {v6}, Lcom/hozonauto/adas/view/AdasAccView;.isPilotNnpActive:()Z // REF
002b: move-result v1
002c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
002f: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0032: move-result-object v0
0033: const-string v1, "Intelli_AccView" // REF
0035: invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0038: iget v0, v6, Lcom/hozonauto/adas/view/AdasAccView;.mCurStatus:I // REF
003a: const-string v1, "type_acc" // REF
003c: const/4 v2, #int 0 // #0
003d: if-nez v0, 0059 // +001c
003f: iget-object v0, v6, Lcom/hozonauto/adas/view/AdasAccView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding; // REF
0041: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;.speedStatus:Landroid/widget/ImageView; // REF
0043: const/16 v3, #int 8 // #8
0045: invoke-virtual {v0, v3}, Landroid/widget/ImageView;.setVisibility:(I)V // REF
0048: const/4 v0, #int 4 // #4
0049: invoke-virtual {v6, v0}, Landroid/widget/RelativeLayout;.setVisibility:(I)V // REF
004c: const-string v2, "acc_off" // REF
004e: const/4 v3, #int 0 // #0
004f: invoke-static {v1, v2, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
0052: const-string v0, "type_accarrow" // REF
0054: const/4 v2, #int 0 // #0
0055: invoke-static {v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconVisible:(Ljava/lang/String;Z)V // REF
0058: goto 00bd // +0065
0059: invoke-direct {v6}, Lcom/hozonauto/adas/view/AdasAccView;.isPilotNnpActive:()Z // REF
005c: move-result v0
005d: const/4 v3, #int 1 // #1
005e: if-eqz v0, 007d // +001f
0060: invoke-virtual {v6, v2}, Landroid/widget/RelativeLayout;.setVisibility:(I)V // REF
0063: iget-object v0, v6, Lcom/hozonauto/adas/view/AdasAccView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding; // REF
0065: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;.speed:Landroid/widget/TextView; // REF
0067: invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;.getResources:()Landroid/content/res/Resources; // REF
006a: move-result-object v4
006b: sget v5, Lcom/hozonauto/adas/R$color;.function_color_link_default:I // REF
006d: invoke-virtual {v4, v5}, Landroid/content/res/Resources;.getColor:(I)I // REF
0070: move-result v4
0071: invoke-virtual {v0, v4}, Landroid/widget/TextView;.setTextColor:(I)V // REF
0074: invoke-direct {v6, v2, v2}, Lcom/hozonauto/adas/view/AdasAccView;.updateBg:(ZZ)V // REF
0077: const-string v0, "acc_max" // REF
0079: invoke-static {v1, v0, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
007c: goto 00bd // +0041
007d: iget v0, v6, Lcom/hozonauto/adas/view/AdasAccView;.mCurStatus:I // REF
007f: if-ne v0, v3, 009e // +001f
0081: invoke-virtual {v6, v2}, Landroid/widget/RelativeLayout;.setVisibility:(I)V // REF
0084: iget-object v0, v6, Lcom/hozonauto/adas/view/AdasAccView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding; // REF
0086: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;.speed:Landroid/widget/TextView; // REF
0088: invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;.getResources:()Landroid/content/res/Resources; // REF
008b: move-result-object v4
008c: sget v5, Lcom/hozonauto/adas/R$color;.acc_normal:I // REF
008e: invoke-virtual {v4, v5}, Landroid/content/res/Resources;.getColor:(I)I // REF
0091: move-result v4
0092: invoke-virtual {v0, v4}, Landroid/widget/TextView;.setTextColor:(I)V // REF
0095: invoke-direct {v6, v3, v2}, Lcom/hozonauto/adas/view/AdasAccView;.updateBg:(ZZ)V // REF
0098: const-string v0, "acc_off" // REF
009a: invoke-static {v1, v0, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
009d: goto 00bd // +0020
009e: const/4 v4, #int 2 // #2
009f: if-ne v0, v4, 00bd // +001e
00a1: invoke-virtual {v6, v2}, Landroid/widget/RelativeLayout;.setVisibility:(I)V // REF
00a4: iget-object v0, v6, Lcom/hozonauto/adas/view/AdasAccView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding; // REF
00a6: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;.speed:Landroid/widget/TextView; // REF
00a8: invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;.getResources:()Landroid/content/res/Resources; // REF
00ab: move-result-object v2
00ac: sget v4, Lcom/hozonauto/adas/R$color;.function_color_link_default:I // REF
00ae: invoke-virtual {v2, v4}, Landroid/content/res/Resources;.getColor:(I)I // REF
00b1: move-result v2
00b2: invoke-virtual {v0, v2}, Landroid/widget/TextView;.setTextColor:(I)V // REF
00b5: invoke-direct {v6, v3, v3}, Lcom/hozonauto/adas/view/AdasAccView;.updateBg:(ZZ)V // REF
00b8: const-string v0, "acc_on" // REF
00ba: invoke-static {v1, v0, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
00bd: return-void
```
