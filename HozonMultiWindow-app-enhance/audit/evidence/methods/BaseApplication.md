# Lcom/hozonauto/commonbase/base/BaseApplication;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## attachBaseContext(Landroid/content/Context;)V

```text
0000: invoke-super {v1, v2}, Landroid/app/Application;.attachBaseContext:(Landroid/content/Context;)V // REF
0003: invoke-static {v2}, Lcom/netamade/aep/RuntimeInjector;.initialize:(Landroid/content/Context;)V // REF
0006: invoke-virtual {v1}, Lcom/hozonauto/commonbase/base/BaseApplication;.initCommon:()V // REF
0009: iget-object v0, v1, Lcom/hozonauto/commonbase/base/BaseApplication;.mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles; // REF
000b: if-nez v0, 0014 // +0009
000d: new-instance v0, Lcom/hozonauto/commonbase/base/delegate/AppDelegate; // REF
000f: invoke-direct {v0, v2}, Lcom/hozonauto/commonbase/base/delegate/AppDelegate;.<init>:(Landroid/content/Context;)V // REF
0012: iput-object v0, v1, Lcom/hozonauto/commonbase/base/BaseApplication;.mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles; // REF
0014: iget-object v0, v1, Lcom/hozonauto/commonbase/base/BaseApplication;.mAppDelegate:Lcom/hozonauto/commonbase/base/delegate/AppLifecycles; // REF
0016: invoke-interface {v0, v2}, Lcom/hozonauto/commonbase/base/delegate/AppLifecycles;.attachBaseContext:(Landroid/content/Context;)V // REF
0019: goto 001e // +0005
001a: move-exception v2
001b: invoke-virtual {v2}, Ljava/lang/Exception;.printStackTrace:()V // REF
001e: return-void
```
