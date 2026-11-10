.class Lcom/hozonauto/multiwindow/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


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

    .line 820
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$7;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 3

    .line 823
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$7;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    move-result-object p2

    iput-object p2, p1, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    .line 824
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onServiceConnected,splitScreen="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/hozonauto/multiwindow/MainActivity$7;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object p2, p2, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "zzy"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 5

    .line 829
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$7;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    const-string p1, "zzy"

    const-string v0, "onServiceDisconnected,splitScreen=null"

    .line 830
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 831
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/hozonauto/multiwindow/MainActivity$7$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/MainActivity$7$1;-><init>(Lcom/hozonauto/multiwindow/MainActivity$7;)V

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
