# Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## <init>(Landroid/widget/ImageView;)V

```text
0000: invoke-direct {v0}, Ljava/lang/Object;.<init>:()V // REF
0003: iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;.mBtn:Landroid/widget/ImageView; // REF
0005: return-void
```

## iconOf(Z)I

```text
0000: if-eqz v0, 0006 // +0006
0002: const v0, #float 1.79474e+38 // #7f07056c
0005: return v0
0006: const v0, #float 1.79474e+38 // #7f07056d
0009: return v0
```

## onClick(Landroid/view/View;)V

```text
0000: sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
0002: if-nez v0, 0006 // +0004
0004: const/4 v0, #int 1 // #1
0005: goto 0007 // +0002
0006: const/4 v0, #int 0 // #0
0007: sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sLccBandOn:Z // REF
0009: invoke-virtual {v5}, Landroid/view/View;.getContext:()Landroid/content/Context; // REF
000c: move-result-object v1
000d: invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssSaveLccBand:(Landroid/content/Context;Z)V // REF
0010: iget-object v1, v4, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;.mBtn:Landroid/widget/ImageView; // REF
0012: if-eqz v1, 001b // +0009
0014: invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;.iconOf:(Z)I // REF
0017: move-result v2
0018: invoke-virtual {v1, v2}, Landroid/widget/ImageView;.setImageResource:(I)V // REF
001b: const-string v1, "RoadTest" // REF
001d: new-instance v2, Ljava/lang/StringBuilder; // REF
001f: invoke-direct {v2}, Ljava/lang/StringBuilder;.<init>:()V // REF
0022: const-string v3, "lcc band -> " // REF
0024: invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0027: invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
002a: invoke-virtual {v2}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
002d: move-result-object v0
002e: invoke-static {v1, v0}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
0031: return-void
```
