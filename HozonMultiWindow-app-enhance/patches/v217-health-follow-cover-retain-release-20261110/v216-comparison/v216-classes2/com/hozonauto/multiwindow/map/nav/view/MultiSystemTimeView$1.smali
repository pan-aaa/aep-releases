.class Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;
.super Ljava/lang/Object;
.source "MultiSystemTimeView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->onTimeAction(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)V
    .registers 2

    .line 67
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 71
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)Z

    move-result v0

    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result v1

    if-eq v0, v1, :cond_22

    .line 72
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->access$002(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;Z)Z

    .line 73
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)V

    .line 75
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)Ljava/text/SimpleDateFormat;

    move-result-object v3

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "\u65f6\u95f4:%s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
