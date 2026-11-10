.class Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;
.super Lcom/hozon/local/ILocalServiceCallBack$Stub;
.source "HozonWidgetFrameLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lskin/support/widgetMy/HozonWidgetFrameLayout$1;


# direct methods
.method constructor <init>(Lskin/support/widgetMy/HozonWidgetFrameLayout$1;)V
    .registers 2

    .line 86
    iput-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;->this$1:Lskin/support/widgetMy/HozonWidgetFrameLayout$1;

    invoke-direct {p0}, Lcom/hozon/local/ILocalServiceCallBack$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public setActions(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lremote/Action;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "actions.sizqqe2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1$1;

    invoke-direct {v1, p0, p1}, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1$1;-><init>(Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
