# Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## <init>(Landroid/widget/ImageView;)V

```text
0000: invoke-direct {v0}, Ljava/lang/Object;.<init>:()V // REF
0003: iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;.mBtn:Landroid/widget/ImageView; // REF
0005: return-void
```

## onClick(Landroid/view/View;)V

```text
0000: sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0002: xor-int/lit8 v0, v0, #int 1 // #01
0004: sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sAdasAlwaysOn:Z // REF
0006: invoke-virtual {v5}, Landroid/view/View;.getContext:()Landroid/content/Context; // REF
0009: move-result-object v1
000a: invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssSaveState:(Landroid/content/Context;Z)V // REF
000d: iget-object v1, v4, Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;.mBtn:Landroid/widget/ImageView; // REF
000f: if-eqz v1, 001d // +000e
0011: if-eqz v0, 0017 // +0006
0013: const v2, #float 1.79474e+38 // #7f070564
0016: goto 001a // +0004
0017: const v2, #float 1.79474e+38 // #7f070565
001a: invoke-virtual {v1, v2}, Landroid/widget/ImageView;.setImageResource:(I)V // REF
001d: const-string v1, "type_acc" // REF
001f: const-string v2, "acc_off" // REF
0021: invoke-static {v1, v2, v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;.setIconStatusAndVisible:(Ljava/lang/String;Ljava/lang/String;Z)V // REF
0024: invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssRefreshAdasIcons:()V // REF
0027: const-string v1, "RoadTest" // REF
0029: new-instance v2, Ljava/lang/StringBuilder; // REF
002b: invoke-direct {v2}, Ljava/lang/StringBuilder;.<init>:()V // REF
002e: const-string v3, "adas toggle btn: " // REF
0030: invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0033: invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
0036: invoke-virtual {v2}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0039: move-result-object v0
003a: invoke-static {v1, v0}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
003d: return-void
```
