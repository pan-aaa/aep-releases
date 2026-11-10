.class Lcom/hozonauto/adas/view/AccDistanceWindowView$1;
.super Landroid/os/Handler;
.source "AccDistanceWindowView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AccDistanceWindowView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AccDistanceWindowView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AccDistanceWindowView;Landroid/os/Looper;)V
    .registers 3

    .line 84
    iput-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView$1;->this$0:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StringFormatInvalid",
            "StringFormatMatches"
        }
    .end annotation

    .line 88
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 89
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x109

    if-ne p1, v0, :cond_1e

    .line 90
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView$1;->this$0:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->access$100(Lcom/hozonauto/adas/view/AccDistanceWindowView;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 91
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView$1;->this$0:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->access$200(Lcom/hozonauto/adas/view/AccDistanceWindowView;Z)V

    .line 92
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView$1;->this$0:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->access$302(Lcom/hozonauto/adas/view/AccDistanceWindowView;Lcom/hozonauto/adas/AlarmBean;)Lcom/hozonauto/adas/AlarmBean;

    :cond_1e
    return-void
.end method
