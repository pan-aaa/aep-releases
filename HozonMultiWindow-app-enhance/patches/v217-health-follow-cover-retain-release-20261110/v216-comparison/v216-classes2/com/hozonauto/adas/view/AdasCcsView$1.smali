.class Lcom/hozonauto/adas/view/AdasCcsView$1;
.super Landroid/os/Handler;
.source "AdasCcsView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasCcsView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasCcsView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasCcsView;Landroid/os/Looper;)V
    .registers 3

    .line 231
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView$1;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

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

    .line 235
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 236
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x120

    if-ne p1, v0, :cond_1f

    .line 237
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView$1;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasCcsView;->access$500(Lcom/hozonauto/adas/view/AdasCcsView;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 238
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView$1;->this$0:Lcom/hozonauto/adas/view/AdasCcsView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasCcsView;->access$600(Lcom/hozonauto/adas/view/AdasCcsView;)Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->speedStatus:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1f
    return-void
.end method
