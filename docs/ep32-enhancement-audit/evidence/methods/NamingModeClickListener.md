# Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## <init>(Landroid/widget/ImageView;)V

```text
0000: invoke-direct {v0}, Ljava/lang/Object;.<init>:()V // REF
0003: iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;.mBtn:Landroid/widget/ImageView; // REF
0005: return-void
```

## iconOfMode(I)I

```text
0000: const/4 v0, #int 4 // #4
0001: rem-int v0, v2, v0
0003: if-eqz v0, 0012 // +000f
0005: const/4 v1, #int 1 // #1
0006: if-eq v0, v1, 0016 // +0010
0008: const/4 v1, #int 2 // #2
0009: if-eq v0, v1, 001a // +0011
000b: const/4 v1, #int 3 // #3
000c: if-eq v0, v1, 001e // +0012
000e: const v0, #float 1.7945e+38 // #7f0700b9
0011: return v0
0012: const v0, #float 1.7945e+38 // #7f0700b9
0015: return v0
0016: const v0, #float 1.79474e+38 // #7f070566
0019: return v0
001a: const v0, #float 1.79474e+38 // #7f070569
001d: return v0
001e: const v0, #float 1.79474e+38 // #7f07056e
0021: return v0
```

## onClick(Landroid/view/View;)V

```text
0000: invoke-virtual {v6}, Landroid/view/View;.getContext:()Landroid/content/Context; // REF
0003: move-result-object v0
0004: invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssNextNamingMode:(Landroid/content/Context;)V // REF
0007: iget-object v1, v5, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;.mBtn:Landroid/widget/ImageView; // REF
0009: if-eqz v1, 0014 // +000b
000b: sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
000d: invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;.iconOfMode:(I)I // REF
0010: move-result v3
0011: invoke-virtual {v1, v3}, Landroid/widget/ImageView;.setImageResource:(I)V // REF
0014: const-string v1, "RoadTest" // REF
0016: new-instance v2, Ljava/lang/StringBuilder; // REF
0018: invoke-direct {v2}, Ljava/lang/StringBuilder;.<init>:()V // REF
001b: const-string v3, "naming btn clicked -> mode " // REF
001d: invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0020: sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
0022: invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;.append:(I)Ljava/lang/StringBuilder; // REF
0025: invoke-virtual {v2}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0028: move-result-object v2
0029: invoke-static {v1, v2}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
002c: iget-object v1, v5, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;.mBtn:Landroid/widget/ImageView; // REF
002e: if-eqz v1, 0042 // +0014
0030: invoke-virtual {v1}, Landroid/widget/ImageView;.getContext:()Landroid/content/Context; // REF
0033: move-result-object v1
0034: sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNamingMode:I // REF
0036: invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssModeName:(I)Ljava/lang/String; // REF
0039: move-result-object v2
003a: const/4 v3, #int 0 // #0
003b: invoke-static {v1, v2, v3}, Landroid/widget/Toast;.makeText:(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast; // REF
003e: move-result-object v1
003f: invoke-virtual {v1}, Landroid/widget/Toast;.show:()V // REF
0042: return-void
```
