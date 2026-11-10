.class Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AddWidgetBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/MainActivity;


# direct methods
.method private constructor <init>(Lcom/hozonauto/multiwindow/MainActivity;)V
    .registers 2

    .line 164
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/multiwindow/MainActivity$1;)V
    .registers 3

    .line 164
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 167
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.USER_UNLOCKED"

    .line 168
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 169
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/hozonauto/multiwindow/MainActivity;->access$002(Lcom/hozonauto/multiwindow/MainActivity;Z)Z

    .line 170
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-virtual {p1, p0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 171
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$100(Lcom/hozonauto/multiwindow/MainActivity;)V

    :cond_1c
    return-void
.end method
