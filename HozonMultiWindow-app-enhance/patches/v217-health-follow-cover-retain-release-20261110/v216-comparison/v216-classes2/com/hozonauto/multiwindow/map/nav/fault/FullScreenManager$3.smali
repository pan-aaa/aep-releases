.class Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$3;
.super Landroid/database/ContentObserver;
.source "FullScreenManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getContentObserver()Landroid/database/ContentObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Landroid/os/Handler;)V
    .registers 3

    .line 181
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 4
    .param p2    # Landroid/net/Uri;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 184
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 185
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onChange--uri:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SeatBeltFullScreenManager"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$1100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    .line 187
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$1200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$1300(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->setFullScreenSeatBeltState(ZLjava/lang/String;)V

    .line 189
    :cond_34
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->updateSrShow()Z

    return-void
.end method
