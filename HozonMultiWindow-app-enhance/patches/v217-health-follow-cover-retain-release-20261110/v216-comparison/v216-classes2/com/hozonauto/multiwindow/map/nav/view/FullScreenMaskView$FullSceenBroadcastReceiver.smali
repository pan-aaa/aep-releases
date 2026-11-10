.class Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "FullScreenMaskView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FullSceenBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;


# direct methods
.method private constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;)V
    .registers 2

    .line 60
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$1;)V
    .registers 3

    .line 60
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 63
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.hozonauto.launcher.fullscreen.change"

    .line 64
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    const/4 p1, 0x0

    const-string v0, "goToFullScreen"

    .line 65
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BroadcastReceiver:fullscreen.change,goToFullScreen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_31

    .line 68
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_38

    .line 70
    :cond_31
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_38
    :goto_38
    return-void
.end method
