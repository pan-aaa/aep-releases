# Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## <init>()V

```text
0000: invoke-direct {v0}, Ljava/lang/Object;.<init>:()V // REF
0003: return-void
```

## attachBtn(Landroid/widget/ImageView;)V

```text
0000: iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;.mBtn:Landroid/widget/ImageView; // REF
0002: return-void
```

## iconOf(Z)I

```text
0000: if-eqz v1, 0006 // +0006
0002: const v0, #float 1.7945e+38 // #7f0700bd
0005: return v0
0006: const v0, #float 1.7945e+38 // #7f0700b9
0009: return v0
```

## onClick(Landroid/view/View;)V

```text
0000: sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpIconOn:Z // REF
0002: xor-int/lit8 v0, v0, #int 1 // #01
0004: sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.sNnpIconOn:Z // REF
0006: invoke-virtual {v5}, Landroid/view/View;.getContext:()Landroid/content/Context; // REF
0009: move-result-object v1
000a: invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssSaveNnpIcon:(Landroid/content/Context;Z)V // REF
000d: iget-object v1, v4, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;.mBtn:Landroid/widget/ImageView; // REF
000f: if-eqz v1, 0018 // +0009
0011: invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;.iconOf:(Z)I // REF
0014: move-result v2
0015: invoke-virtual {v1, v2}, Landroid/widget/ImageView;.setImageResource:(I)V // REF
0018: invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;.ssRefreshAdasIcons:()V // REF
001b: const-string v1, "RoadTest" // REF
001d: new-instance v2, Ljava/lang/StringBuilder; // REF
001f: invoke-direct {v2}, Ljava/lang/StringBuilder;.<init>:()V // REF
0022: const-string v3, "nnp icon toggle -> " // REF
0024: invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0027: invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;.append:(Z)Ljava/lang/StringBuilder; // REF
002a: invoke-virtual {v2}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
002d: move-result-object v2
002e: invoke-static {v1, v2}, Landroid/util/Log;.i:(Ljava/lang/String;Ljava/lang/String;)I // REF
0031: iget-object v1, v4, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;.mBtn:Landroid/widget/ImageView; // REF
0033: if-eqz v1, 0048 // +0015
0035: invoke-virtual {v1}, Landroid/widget/ImageView;.getContext:()Landroid/content/Context; // REF
0038: move-result-object v1
0039: if-eqz v0, 003e // +0005
003b: const-string v2, "NNP 暂停态也出色带（橙）" // REF
003d: goto 0040 // +0003
003e: const-string v2, "仅 NNP 激活态出色带（蓝）" // REF
0040: const/4 v3, #int 0 // #0
0041: invoke-static {v1, v2, v3}, Landroid/widget/Toast;.makeText:(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast; // REF
0044: move-result-object v1
0045: invoke-virtual {v1}, Landroid/widget/Toast;.show:()V // REF
0048: return-void
```
