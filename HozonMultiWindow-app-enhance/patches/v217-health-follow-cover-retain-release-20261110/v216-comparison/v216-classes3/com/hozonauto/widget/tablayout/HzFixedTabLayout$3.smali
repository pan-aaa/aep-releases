.class Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$3;
.super Landroid/os/Handler;
.source "HzFixedTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;Landroid/os/Looper;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "looper"
        }
    .end annotation

    .line 509
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$3;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1    # Landroid/os/Message;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    .line 512
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x100

    if-ne v0, v1, :cond_21

    .line 513
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p1, :cond_21

    .line 514
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;

    .line 515
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$3;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$700(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 516
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$3;->this$0:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;->access$700(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;)Lcom/hozonauto/widget/tablayout/HzPageChangeListener;

    move-result-object v0

    iget v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->mPosition:I

    iget-boolean p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->isUserClick:Z

    invoke-interface {v0, v1, p1}, Lcom/hozonauto/widget/tablayout/HzPageChangeListener;->onPageSelected(IZ)V

    :cond_21
    return-void
.end method
