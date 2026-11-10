.class Lcom/hozonauto/adas/view/AdasSysFaultView$1;
.super Lcom/hozonauto/commonbase/utils/WeakHandler;
.source "AdasSysFaultView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasSysFaultView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasSysFaultView;)V
    .registers 2

    .line 60
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$1;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-direct {p0}, Lcom/hozonauto/commonbase/utils/WeakHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StringFormatMatches"
        }
    .end annotation

    .line 64
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$1;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$000(Lcom/hozonauto/adas/view/AdasSysFaultView;)I

    move-result p1

    if-gtz p1, :cond_13

    .line 65
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$1;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-virtual {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->showNotification()V

    .line 66
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$1;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-virtual {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->dismissDialog()V

    goto :goto_45

    .line 68
    :cond_13
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$1;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$100(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$string;->adas_fault_lately_remind:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$1;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {v4}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$010(Lcom/hozonauto/adas/view/AdasSysFaultView;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$1;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$200(Lcom/hozonauto/adas/view/AdasSysFaultView;)Lcom/hozonauto/commonbase/utils/WeakHandler;

    move-result-object p1

    const-wide/16 v2, 0x3e8

    invoke-virtual {p1, v1, v2, v3}, Lcom/hozonauto/commonbase/utils/WeakHandler;->sendEmptyMessageDelayed(IJ)Z

    :goto_45
    return-void
.end method
