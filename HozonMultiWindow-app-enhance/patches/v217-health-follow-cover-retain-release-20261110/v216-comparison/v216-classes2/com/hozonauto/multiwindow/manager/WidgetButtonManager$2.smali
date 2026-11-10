.class Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$2;
.super Landroid/database/ContentObserver;
.source "WidgetButtonManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;Landroid/os/Handler;)V
    .registers 3

    .line 372
    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$2;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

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

    .line 376
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 377
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-uri-: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WidgetButtonManager"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "android.car.HOZON_AVAS_MODE"

    .line 379
    invoke-static {p1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2f

    .line 380
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$2;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$800(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    .line 381
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$2;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$100(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    :cond_2f
    return-void
.end method
