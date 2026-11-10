.class Lskin/support/widgetMy/HozonWidgetFrameLayout$1;
.super Ljava/lang/Object;
.source "HozonWidgetFrameLayout.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lskin/support/widgetMy/HozonWidgetFrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field content:Landroid/view/View;

.field final synthetic this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;


# direct methods
.method constructor <init>(Lskin/support/widgetMy/HozonWidgetFrameLayout;)V
    .registers 2

    .line 62
    iput-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 7

    const-string v0, "zzy"

    const-string v1, "HozonWidgetFrameLayout onServiceConnected"

    .line 67
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    iget-object v1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;

    invoke-static {p2}, Lcom/hozon/remote/IRemoteServiceCallBack$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozon/remote/IRemoteServiceCallBack;

    move-result-object p2

    iput-object p2, v1, Lskin/support/widgetMy/HozonWidgetFrameLayout;->remoteServiceCallBack:Lcom/hozon/remote/IRemoteServiceCallBack;

    .line 70
    :try_start_f
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 71
    iget-object v1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;

    iget-object v1, v1, Lskin/support/widgetMy/HozonWidgetFrameLayout;->remoteServiceCallBack:Lcom/hozon/remote/IRemoteServiceCallBack;

    invoke-interface {v1, p2}, Lcom/hozon/remote/IRemoteServiceCallBack;->init(Ljava/util/List;)I

    move-result v1

    .line 72
    iget-object v2, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 73
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x3

    .line 72
    invoke-virtual {v2, p1, v3}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p1

    const-string v2, "layout_inflater"

    .line 75
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/LayoutInflater;

    .line 76
    invoke-virtual {v2, p1}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    .line 77
    iget-object v2, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 78
    iget-object v2, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->content:Landroid/view/View;

    .line 79
    iget-object v1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;

    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 80
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "actions.sizqqe1="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    :goto_62
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v3, p1, :cond_76

    .line 82
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lremote/Action;

    .line 83
    iget-object v0, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->content:Landroid/view/View;

    invoke-virtual {p1, v0}, Lremote/Action;->apply(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_62

    .line 86
    :cond_76
    iget-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;

    iget-object p1, p1, Lskin/support/widgetMy/HozonWidgetFrameLayout;->remoteServiceCallBack:Lcom/hozon/remote/IRemoteServiceCallBack;

    new-instance p2, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;

    invoke-direct {p2, p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;-><init>(Lskin/support/widgetMy/HozonWidgetFrameLayout$1;)V

    invoke-interface {p1, p2}, Lcom/hozon/remote/IRemoteServiceCallBack;->registerLocalCallback(Lcom/hozon/local/ILocalServiceCallBack;)V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_82} :catch_83

    goto :goto_87

    :catch_83
    move-exception p1

    .line 102
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_87
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    const-string p1, "zzy"

    const-string v0, "HozonWidgetFrameLayout onServiceDisconnected"

    .line 108
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    iget-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->this$0:Lskin/support/widgetMy/HozonWidgetFrameLayout;

    const/4 v0, 0x0

    iput-object v0, p1, Lskin/support/widgetMy/HozonWidgetFrameLayout;->remoteServiceCallBack:Lcom/hozon/remote/IRemoteServiceCallBack;

    .line 110
    invoke-static {p1}, Lskin/support/widgetMy/HozonWidgetFrameLayout;->access$000(Lskin/support/widgetMy/HozonWidgetFrameLayout;)V

    return-void
.end method
