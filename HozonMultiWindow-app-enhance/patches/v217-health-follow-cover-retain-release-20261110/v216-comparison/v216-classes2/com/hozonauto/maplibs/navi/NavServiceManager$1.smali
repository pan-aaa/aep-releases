.class Lcom/hozonauto/maplibs/navi/NavServiceManager$1;
.super Ljava/lang/Object;
.source "NavServiceManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navi/NavServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/maplibs/navi/NavServiceManager;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 3

    const-string p1, "NavServiceManager"

    const-string p2, "onServiceConnected "

    .line 73
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {p1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$300(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {p2}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$200(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 75
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    iget-object p1, p1, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mListenerList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;

    .line 76
    invoke-interface {p2}, Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;->onServiceConnected()V

    goto :goto_1e

    :cond_2e
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 5

    const-string p1, "NavServiceManager"

    const-string v0, "onServiceDisconnected "

    .line 82
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    iget-object v0, v0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mListenerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;

    .line 84
    invoke-interface {v1}, Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;->onServiceDisconnected()V

    goto :goto_f

    .line 86
    :cond_1f
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$400(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Lcom/hozonauto/maplibs/navi/Navi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/Navi;->isConnected()Z

    move-result v0

    if-nez v0, :cond_56

    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$400(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Lcom/hozonauto/maplibs/navi/Navi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/Navi;->isConnecting()Z

    move-result v0

    if-nez v0, :cond_56

    const-string v0, "onServiceDisconnected connect----- "

    .line 87
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {p1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$400(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Lcom/hozonauto/maplibs/navi/Navi;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/maplibs/navi/Navi;->connect()V

    .line 89
    iget-object p1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {p1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$300(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$200(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x3a98

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_56
    return-void
.end method
