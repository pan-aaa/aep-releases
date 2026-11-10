.class Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$3;
.super Landroid/os/Handler;
.source "WidgetButtonManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->initHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;Landroid/os/Looper;)V
    .registers 3

    .line 393
    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$3;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 396
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 397
    iget p1, p1, Landroid/os/Message;->what:I

    sparse-switch p1, :sswitch_data_10

    goto :goto_e

    .line 402
    :sswitch_9
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$3;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshBtnStatus(I)V

    :goto_e
    return-void

    nop

    :sswitch_data_10
    .sparse-switch
        0x21400550 -> :sswitch_9
        0x21400558 -> :sswitch_9
        0x21400648 -> :sswitch_9
        0x25400f60 -> :sswitch_9
    .end sparse-switch
.end method
