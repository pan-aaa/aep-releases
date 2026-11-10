.class public Lskin/support/widgetMy/HozonWidgetFrameLayout;
.super Landroid/widget/FrameLayout;
.source "HozonWidgetFrameLayout.java"


# instance fields
.field connection:Landroid/content/ServiceConnection;

.field remoteServiceCallBack:Lcom/hozon/remote/IRemoteServiceCallBack;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 62
    new-instance p1, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;

    invoke-direct {p1, p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;-><init>(Lskin/support/widgetMy/HozonWidgetFrameLayout;)V

    iput-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout;->connection:Landroid/content/ServiceConnection;

    .line 31
    invoke-direct {p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout;->bindRemote()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 35
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 62
    new-instance p1, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;

    invoke-direct {p1, p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;-><init>(Lskin/support/widgetMy/HozonWidgetFrameLayout;)V

    iput-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout;->connection:Landroid/content/ServiceConnection;

    .line 36
    invoke-direct {p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout;->bindRemote()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 40
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 62
    new-instance p1, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;

    invoke-direct {p1, p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;-><init>(Lskin/support/widgetMy/HozonWidgetFrameLayout;)V

    iput-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout;->connection:Landroid/content/ServiceConnection;

    .line 41
    invoke-direct {p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout;->bindRemote()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 45
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 62
    new-instance p1, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;

    invoke-direct {p1, p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;-><init>(Lskin/support/widgetMy/HozonWidgetFrameLayout;)V

    iput-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout;->connection:Landroid/content/ServiceConnection;

    .line 46
    invoke-direct {p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout;->bindRemote()V

    return-void
.end method

.method static synthetic access$000(Lskin/support/widgetMy/HozonWidgetFrameLayout;)V
    .registers 1

    .line 28
    invoke-direct {p0}, Lskin/support/widgetMy/HozonWidgetFrameLayout;->bindRemote()V

    return-void
.end method

.method private bindRemote()V
    .registers 5

    .line 50
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 51
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.netease.lifecycle"

    const-string v3, "remote.RemoteService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 56
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout;->connection:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HozonWidgetFrameLayout init,ret="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 28
    invoke-super {p0}, Landroid/widget/FrameLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 28
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 28
    invoke-super {p0}, Landroid/widget/FrameLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method
