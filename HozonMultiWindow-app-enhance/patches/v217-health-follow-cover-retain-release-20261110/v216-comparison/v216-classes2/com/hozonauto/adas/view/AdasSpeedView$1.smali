.class Lcom/hozonauto/adas/view/AdasSpeedView$1;
.super Lcom/hozonauto/commonbase/utils/WeakHandler;
.source "AdasSpeedView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasSpeedView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasSpeedView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasSpeedView;)V
    .registers 2

    .line 39
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSpeedView$1;->this$0:Lcom/hozonauto/adas/view/AdasSpeedView;

    invoke-direct {p0}, Lcom/hozonauto/commonbase/utils/WeakHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StringFormatMatches"
        }
    .end annotation

    .line 43
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x122

    if-ne p1, v0, :cond_16

    .line 44
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSpeedView$1;->this$0:Lcom/hozonauto/adas/view/AdasSpeedView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSpeedView;->access$000(Lcom/hozonauto/adas/view/AdasSpeedView;)Lcom/hozonauto/commonbase/utils/WeakHandler;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeMessages(I)V

    .line 45
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSpeedView$1;->this$0:Lcom/hozonauto/adas/view/AdasSpeedView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_16
    return-void
.end method
