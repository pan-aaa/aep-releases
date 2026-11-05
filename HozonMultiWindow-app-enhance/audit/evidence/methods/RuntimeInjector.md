# Lcom/netamade/aep/RuntimeInjector;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## <init>()V

```text
0000: invoke-direct {v0}, Ljava/lang/Object;.<init>:()V // REF
0003: return-void
```

## initialize(Landroid/content/Context;)V

```text
0000: invoke-static {}, Landroid/os/Process;.is64Bit:()Z // REF
0003: move-result v0
0004: if-eqz v0, 0009 // +0005
0006: sget-object v0, Landroid/os/Build;.SUPPORTED_64_BIT_ABIS:[Ljava/lang/String; // REF
0008: goto 000b // +0003
0009: sget-object v0, Landroid/os/Build;.SUPPORTED_32_BIT_ABIS:[Ljava/lang/String; // REF
000b: array-length v1, v0
000c: if-eqz v1, 003b // +002f
000e: new-instance v1, Ljava/lang/StringBuilder; // REF
0010: invoke-direct {v1}, Ljava/lang/StringBuilder;.<init>:()V // REF
0013: invoke-virtual {v3}, Landroid/content/Context;.getApplicationInfo:()Landroid/content/pm/ApplicationInfo; // REF
0016: move-result-object v2
0017: iget-object v2, v2, Landroid/content/pm/ApplicationInfo;.sourceDir:Ljava/lang/String; // REF
0019: invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
001c: move-result-object v1
001d: const-string v2, "!/lib/" // REF
001f: invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0022: move-result-object v1
0023: const/4 v2, #int 0 // #0
0024: aget-object v0, v0, v2
0026: invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
0029: move-result-object v0
002a: const-string v1, "/libaep.so" // REF
002c: invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;.append:(Ljava/lang/String;)Ljava/lang/StringBuilder; // REF
002f: move-result-object v0
0030: invoke-virtual {v0}, Ljava/lang/StringBuilder;.toString:()Ljava/lang/String; // REF
0033: move-result-object v0
0034: invoke-static {v0}, Ljava/lang/System;.load:(Ljava/lang/String;)V // REF
0037: invoke-static {v3}, Lcom/netamade/aep/RuntimeInjector;.nativeInitialize:(Landroid/content/Context;)V // REF
003a: return-void
003b: new-instance v3, Ljava/lang/IllegalStateException; // REF
003d: const-string v0, "运行环境不可用" // REF
003f: invoke-direct {v3, v0}, Ljava/lang/IllegalStateException;.<init>:(Ljava/lang/String;)V // REF
0042: throw v3
0043: move-exception v3
0044: const/16 v3, #int 173 // #ad
0046: invoke-static {}, Landroid/os/Process;.myPid:()I // REF
0049: move-result v0
004a: invoke-static {v0}, Landroid/os/Process;.killProcess:(I)V // REF
004d: invoke-static {}, Ljava/lang/Runtime;.getRuntime:()Ljava/lang/Runtime; // REF
0050: move-result-object v0
0051: invoke-virtual {v0, v3}, Ljava/lang/Runtime;.halt:(I)V // REF
0054: nop // spacer
0055: return-void
0056: move-exception v0
0057: invoke-static {}, Ljava/lang/Runtime;.getRuntime:()Ljava/lang/Runtime; // REF
005a: move-result-object v1
005b: invoke-virtual {v1, v3}, Ljava/lang/Runtime;.halt:(I)V // REF
005e: throw v0
```
