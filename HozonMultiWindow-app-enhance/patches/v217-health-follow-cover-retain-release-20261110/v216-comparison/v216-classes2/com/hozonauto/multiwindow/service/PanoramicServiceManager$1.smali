.class Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;
.super Ljava/lang/Object;
.source "PanoramicServiceManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;->this$0:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6

    :try_start_0
    const-string v0, "PanoramicServiceManager"

    .line 53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceConnected()>>>>>className="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " service="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    iget-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;->this$0:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    invoke-static {p2}, Lcom/hozonauto/panoramic/IAidlInterface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/panoramic/IAidlInterface;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->access$002(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;Lcom/hozonauto/panoramic/IAidlInterface;)Lcom/hozonauto/panoramic/IAidlInterface;

    .line 55
    iget-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;->this$0:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->access$100(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;)Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;

    move-result-object p1

    if-eqz p1, :cond_3d

    .line 56
    iget-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;->this$0:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->access$100(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;)Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;->onServiceConnected()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_38} :catch_39

    goto :goto_3d

    :catch_39
    move-exception p1

    .line 59
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3d
    :goto_3d
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServiceDisconnected()>>>>>className="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PanoramicServiceManager"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;->this$0:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->access$000(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;)Lcom/hozonauto/panoramic/IAidlInterface;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_24

    .line 66
    iget-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;->this$0:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->access$002(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;Lcom/hozonauto/panoramic/IAidlInterface;)Lcom/hozonauto/panoramic/IAidlInterface;

    .line 68
    :cond_24
    iget-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;->this$0:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->access$100(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;)Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;

    move-result-object p1

    if-eqz p1, :cond_31

    .line 69
    iget-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;->this$0:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->access$102(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;)Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;

    :cond_31
    return-void
.end method
