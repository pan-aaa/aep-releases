.class Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;
.super Landroid/os/AsyncTask;
.source "DockCardCarInfoController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->requestRefresh(Ljava/lang/Runnable;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$r:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->val$h:Landroid/os/Handler;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->val$r:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 138
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 3

    .line 141
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "requestRefresh doInBackground , mCarPropertyManager: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;)Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DockCardCarInfoControl"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;)Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManagerReady()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 143
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;)Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "DockCardCarInfoControl"

    const-string v2, "carServiceConnection.getCarPropertyManager().wait()"

    .line 144
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;)Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManagerReady()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 149
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 150
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 151
    monitor-exit p1

    return-object v1

    .line 154
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->requestRefresh()V

    .line 155
    monitor-exit p1

    return-object v1

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 138
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1

    .line 161
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->val$h:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;->val$r:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
