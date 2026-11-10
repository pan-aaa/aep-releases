.class Lcom/hozonauto/adas/view/AccDistanceCardView$1;
.super Landroid/os/Handler;
.source "AccDistanceCardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AccDistanceCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AccDistanceCardView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AccDistanceCardView;Landroid/os/Looper;)V
    .registers 3

    .line 79
    iput-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceCardView$1;->this$0:Lcom/hozonauto/adas/view/AccDistanceCardView;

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

    .line 83
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 84
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x109

    if-ne p1, v0, :cond_1e

    .line 85
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceCardView$1;->this$0:Lcom/hozonauto/adas/view/AccDistanceCardView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AccDistanceCardView;->access$100(Lcom/hozonauto/adas/view/AccDistanceCardView;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 86
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceCardView$1;->this$0:Lcom/hozonauto/adas/view/AccDistanceCardView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozonauto/adas/view/AccDistanceCardView;->access$200(Lcom/hozonauto/adas/view/AccDistanceCardView;Z)V

    .line 87
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceCardView$1;->this$0:Lcom/hozonauto/adas/view/AccDistanceCardView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/adas/view/AccDistanceCardView;->access$302(Lcom/hozonauto/adas/view/AccDistanceCardView;Lcom/hozonauto/adas/AlarmBean;)Lcom/hozonauto/adas/AlarmBean;

    :cond_1e
    return-void
.end method
