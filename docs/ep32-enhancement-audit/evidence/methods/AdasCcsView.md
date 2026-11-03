# Lcom/hozonauto/adas/view/AdasCcsView;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## updateStatus()V

```text
0000: new-instance v0, Ljava/lang/StringBuilder; // REF
0002: invoke-direct {v0}, Ljava/lang/StringBuilder;.<init>:()V // REF
0005: const-string v1, "updateStatus mCurStatus = " // REF
0007: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
000a: iget v1, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mCurStatus:I // REF
000c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
000f: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0012: move-result-object v0
0013: const-string v1, "Intelli_CCSView" // REF
0015: invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;.d:(Ljava/lang/String;Ljava/lang/String;)V // REF
0018: iget-object v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding; // REF
001a: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;.tvCcsSpeed:Landroid/widget/TextView; // REF
001c: invoke-virtual {v7}, Landroid/widget/LinearLayout;.getContext:()Landroid/content/Context; // REF
001f: move-result-object v1
0020: invoke-virtual {v1}, Landroid/content/Context;.getResources:()Landroid/content/res/Resources; // REF
0023: move-result-object v1
0024: sget v2, Lcom/hozonauto/adas/R$dimen;.adas_road_CC_text_size:I // REF
0026: invoke-virtual {v1, v2}, Landroid/content/res/Resources;.getDimension:(I)F // REF
0029: move-result v1
002a: const/4 v2, #int 2 // #2
002b: invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;.setTextSize:(IF)V // REF
002e: iget v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mCurStatus:I // REF
0030: const-string v1, "type_cc" // REF
0032: const/16 v3, #int 8 // #8
0034: const/4 v4, #int 0 // #0
0035: if-nez v0, 0046 // +0011
0037: invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;.setVisibility:(I)V // REF
003a: iget-object v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding; // REF
003c: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;.tvCcsSpeed:Landroid/widget/TextView; // REF
003e: invoke-virtual {v0, v3}, Landroid/widget/TextView;.setVisibility:(I)V // REF
0041: const/4 v4, #int 0 // #0
0042: invoke-static {v1, v4}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconVisible:(Ljava/lang/String;Z)V // REF
0045: goto 00b0 // +006b
0046: const/4 v5, #int 1 // #1
0047: if-ne v0, v5, 006a // +0023
0049: invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;.setVisibility:(I)V // REF
004c: iget-object v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding; // REF
004e: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;.contentDiv:Landroid/widget/LinearLayout; // REF
0050: invoke-virtual {v7}, Landroid/widget/LinearLayout;.getResources:()Landroid/content/res/Resources; // REF
0053: move-result-object v4
0054: sget v6, Lcom/hozonauto/adas/R$drawable;.map_icon_ccs_stand_by_xlarge:I // REF
0056: invoke-virtual {v4, v6}, Landroid/content/res/Resources;.getDrawable:(I)Landroid/graphics/drawable/Drawable; // REF
0059: move-result-object v4
005a: invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;.setBackground:(Landroid/graphics/drawable/Drawable;)V // REF
005d: iget-object v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding; // REF
005f: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;.tvCcsSpeed:Landroid/widget/TextView; // REF
0061: invoke-virtual {v0, v3}, Landroid/widget/TextView;.setVisibility:(I)V // REF
0064: const-string v0, "cc_off" // REF
0066: invoke-static {v1, v0, v5}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
0069: goto 00b0 // +0047
006a: if-ne v0, v2, 008d // +0023
006c: invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;.setVisibility:(I)V // REF
006f: iget-object v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding; // REF
0071: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;.contentDiv:Landroid/widget/LinearLayout; // REF
0073: invoke-virtual {v7}, Landroid/widget/LinearLayout;.getResources:()Landroid/content/res/Resources; // REF
0076: move-result-object v3
0077: sget v6, Lcom/hozonauto/adas/R$drawable;.map_icon_ccs_active_xlarge:I // REF
0079: invoke-virtual {v3, v6}, Landroid/content/res/Resources;.getDrawable:(I)Landroid/graphics/drawable/Drawable; // REF
007c: move-result-object v3
007d: invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;.setBackground:(Landroid/graphics/drawable/Drawable;)V // REF
0080: iget-object v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding; // REF
0082: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;.tvCcsSpeed:Landroid/widget/TextView; // REF
0084: invoke-virtual {v0, v4}, Landroid/widget/TextView;.setVisibility:(I)V // REF
0087: const-string v0, "cc_on" // REF
0089: invoke-static {v1, v0, v5}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
008c: goto 00b0 // +0024
008d: const/4 v6, #int 3 // #3
008e: if-ne v0, v6, 00b0 // +0022
0090: invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;.setVisibility:(I)V // REF
0093: iget-object v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding; // REF
0095: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;.contentDiv:Landroid/widget/LinearLayout; // REF
0097: invoke-virtual {v7}, Landroid/widget/LinearLayout;.getResources:()Landroid/content/res/Resources; // REF
009a: move-result-object v4
009b: sget v6, Lcom/hozonauto/adas/R$drawable;.map_icon_ccs_error_xlarge:I // REF
009d: invoke-virtual {v4, v6}, Landroid/content/res/Resources;.getDrawable:(I)Landroid/graphics/drawable/Drawable; // REF
00a0: move-result-object v4
00a1: invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;.setBackground:(Landroid/graphics/drawable/Drawable;)V // REF
00a4: iget-object v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding; // REF
00a6: iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;.tvCcsSpeed:Landroid/widget/TextView; // REF
00a8: invoke-virtual {v0, v3}, Landroid/widget/TextView;.setVisibility:(I)V // REF
00ab: const-string v0, "cc_fault" // REF
00ad: invoke-static {v1, v0, v5}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
00b0: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isEp32:()Z // REF
00b3: move-result v0
00b4: if-nez v0, 00c1 // +000d
00b6: iget v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mCurStatus:I // REF
00b8: if-eq v0, v2, 00c1 // +0009
00ba: iget-object v0, v7, Lcom/hozonauto/adas/view/AdasCcsView;.mSpdBgSwitchRunnable:Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable; // REF
00bc: if-eqz v0, 00c1 // +0005
00be: invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;.cancel:(Ljava/lang/Runnable;)V // REF
00c1: return-void
```
