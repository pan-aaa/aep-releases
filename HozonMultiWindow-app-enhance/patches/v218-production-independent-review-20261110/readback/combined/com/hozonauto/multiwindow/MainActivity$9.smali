.class Lcom/hozonauto/multiwindow/MainActivity$9;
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

    .line 876
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$9;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 896
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.hozon.tboxservice.ACTION_NOTIFY_ACTIVE_STATUS_CHANGED"

    .line 897
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    const/4 p1, 0x0

    const-string v0, "active_state"

    .line 898
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    .line 899
    iget-object p2, p0, Lcom/hozonauto/multiwindow/MainActivity$9;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ACTION_ACTIVED_STATUS_CHANGED activeStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$700(Lcom/hozonauto/multiwindow/MainActivity;Ljava/lang/String;)V

    goto :goto_39

    :cond_2a
    const-string p2, "com.hozonauto.account.tbox_active_flag_changed"

    .line 901
    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_39

    .line 902
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$9;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    const-string p2, "ACTION_ACTIVED_STATUS_CHANGED_ACCOUNT"

    invoke-static {p1, p2}, Lcom/hozonauto/multiwindow/MainActivity;->access$700(Lcom/hozonauto/multiwindow/MainActivity;Ljava/lang/String;)V

    :cond_39
    :goto_39
    return-void
.end method
