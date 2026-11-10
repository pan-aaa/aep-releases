.class Lcom/hozonauto/multiwindow/MainActivity$3;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/MainActivity;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/MainActivity;)V
    .registers 2

    .line 496
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$3;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    const-string p1, "needHide"

    const/4 v0, 0x0

    .line 499
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    .line 500
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "hideMultiWindowReceiver,hide="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "zzy"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_31

    .line 503
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$3;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_38

    .line 504
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/UnityViewHelper;->hideSurfaceView()V

    goto :goto_38

    .line 507
    :cond_31
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/UnityViewHelper;->showSurfaceView()V

    :cond_38
    :goto_38
    return-void
.end method
