.class Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;
.super Ljava/lang/Object;
.source "SourcePicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

.field final synthetic val$request:I


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->val$request:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 76
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;->scan(Landroid/content/Context;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;

    move-result-object v0
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_e} :catch_f

    .line 77
    goto :goto_1c

    :catch_f
    move-exception v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "\u5f53\u524d\u7528\u6237\u7684\u97f3\u6e90\u4fe1\u606f\u6682\u4e0d\u53ef\u8bbf\u95ee\uff0c\u8bf7\u7a0d\u540e\u91cd\u65b0\u6253\u5f00"

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;-><init>(Ljava/util/List;Ljava/lang/String;)V

    .line 78
    :goto_1c
    nop

    .line 79
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;

    invoke-direct {v2, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 83
    return-void
.end method
