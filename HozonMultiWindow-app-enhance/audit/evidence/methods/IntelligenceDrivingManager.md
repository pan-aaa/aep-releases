# Lcom/hozonauto/adas/IntelligenceDrivingManager;

仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。

## onSRCarCardShow(Z)V

```text
0000: invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;.isMapFullScreenEnable:()Z // REF
0003: move-result v0
0004: if-nez v0, 0007 // +0003
0006: return-void
0007: const/4 v2, #int 1 // #1
0008: invoke-virtual {v1, v2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;.mapFullScreenOperation:(Z)V // REF
000b: return-void
```
