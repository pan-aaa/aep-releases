.class Lcom/hozonauto/adas/view/AdasAccView$1;
.super Landroid/os/Handler;
.source "AdasAccView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasAccView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasAccView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasAccView;Landroid/os/Looper;)V
    .registers 3

    .line 269
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView$1;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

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

    .line 273
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 274
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x119

    if-ne p1, v0, :cond_25

    .line 275
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView$1;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasAccView;->access$600(Lcom/hozonauto/adas/view/AdasAccView;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 276
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView$1;->this$0:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasAccView;->access$700(Lcom/hozonauto/adas/view/AdasAccView;)Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedStatus:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 p1, 0x0

    const-string v0, "type_accarrow"

    .line 277
    invoke-static {v0, p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    :cond_25
    return-void
.end method
