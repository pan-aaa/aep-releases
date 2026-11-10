.class Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;
.super Landroid/content/BroadcastReceiver;
.source "DockCardHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/DockCardHelper;->addWidget(Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)V
    .registers 2

    .line 159
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12

    .line 162
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "widgetAddOrRemove"

    .line 163
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_97

    const/4 p1, 0x0

    const-string v0, "widgetIsRemoved"

    .line 164
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "widgetPackage"

    .line 165
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "widgetClass"

    .line 166
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez v0, :cond_8a

    .line 168
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v0

    .line 169
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    :goto_2d
    if-ge p1, v2, :cond_97

    .line 171
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v3, v3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 172
    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_87

    .line 173
    invoke-virtual {v3}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_87

    .line 174
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {p2}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v3

    .line 175
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/appwidget/AppWidgetProviderInfo;

    invoke-static {p2, p1}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->access$002(Lcom/hozonauto/netahome/dockcard/DockCardHelper;Landroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetProviderInfo;

    .line 176
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    iget-object p2, p1, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->access$000(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p2, v3, p1}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    .line 177
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->access$200(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;

    move-result-object v1

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->access$000(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v4

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    iget-object v5, p1, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->access$100(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)Landroid/content/Context;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->addAppWidgetImpl(Landroid/appwidget/AppWidgetManager;ILandroid/appwidget/AppWidgetProviderInfo;Landroid/appwidget/AppWidgetHost;Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    goto :goto_97

    :cond_87
    add-int/lit8 p1, p1, 0x1

    goto :goto_2d

    .line 182
    :cond_8a
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->access$200(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;->this$0:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {p1, v0, v1, p2}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->removeWidgetImpl(Landroid/appwidget/AppWidgetHost;Ljava/lang/String;Ljava/lang/String;)V

    :cond_97
    :goto_97
    return-void
.end method
