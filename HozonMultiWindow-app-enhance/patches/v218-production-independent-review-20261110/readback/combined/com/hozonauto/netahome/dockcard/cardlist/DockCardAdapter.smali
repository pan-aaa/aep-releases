.class public Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;
.super Lcom/hozonauto/commonbase/base/DefaultAdapter;
.source "DockCardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter$EmptyHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/commonbase/base/DefaultAdapter<",
        "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
        "Landroid/appwidget/AppWidgetHostView;",
        ">;"
    }
.end annotation


# instance fields
.field private dockCardMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

.field protected hostViewPCNameList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected hostViewTypeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected hostViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/appwidget/AppWidgetHostView;",
            ">;"
        }
    .end annotation
.end field

.field widgetPositionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
            ">;)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/base/DefaultAdapter;-><init>(Ljava/util/List;)V

    .line 164
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    .line 165
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewTypeList:Ljava/util/List;

    .line 166
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewPCNameList:Ljava/util/List;

    .line 238
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->widgetPositionMap:Ljava/util/Map;

    const/16 v0, 0x3e8

    .line 41
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "com.hozon.profile/com.hozon.profile.widget.RaceWidgetProvider"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->widgetPositionMap:Ljava/util/Map;

    const/16 v0, 0x3e9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "com.hozonauto.launcher/com.hozonauto.launcher.widget.CompassWidgetProvider"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public addAppWidgetImpl(Landroid/appwidget/AppWidgetManager;ILandroid/appwidget/AppWidgetProviderInfo;Landroid/appwidget/AppWidgetHost;Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 14

    const/4 v0, 0x0

    move v1, v0

    .line 80
    :goto_2
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_40

    .line 81
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/appwidget/AppWidgetHostView;

    .line 82
    invoke-virtual {v2}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    .line 83
    iget-object v4, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3d

    iget-object v2, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 84
    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3d

    move v1, v3

    goto :goto_41

    :cond_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_40
    move v1, v0

    :goto_41
    if-nez v1, :cond_108

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 91
    iget-object v2, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    iget-object v2, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "%s/%s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 92
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->widgetPositionMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_66
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 93
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_66

    goto :goto_80

    :cond_7f
    move v3, v0

    :goto_80
    if-eqz v3, :cond_108

    .line 100
    iget-object v1, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.hozon.profile.widget.RaceWidgetProvider"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c4

    .line 101
    invoke-virtual {p4, p5, p2, p3}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object p2

    .line 102
    invoke-virtual {p2, v0, v0, v0, v0}, Landroid/appwidget/AppWidgetHostView;->setPadding(IIII)V

    .line 103
    iget-object p6, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {p6, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewTypeList:Ljava/util/List;

    const/16 p6, 0xa

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    invoke-interface {p2, p6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewPCNameList:Ljava/util/List;

    const-string p6, "com.hozon.profile/com.hozon.profile.widget.RaceWidgetProvider"

    invoke-interface {p2, p6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p7, :cond_105

    .line 107
    invoke-virtual {p4}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result p2

    .line 108
    iget-object p6, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1, p2, p6}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    .line 109
    invoke-virtual {p4, p5, p2, p3}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object p1

    .line 110
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/appwidget/AppWidgetHostView;->setPadding(IIII)V

    .line 111
    invoke-virtual {p7, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_105

    .line 113
    :cond_c4
    iget-object p7, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p7}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p7

    const-string v1, "com.hozonauto.launcher.widget.CompassWidgetProvider"

    invoke-static {p7, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p7

    if-eqz p7, :cond_105

    .line 114
    invoke-virtual {p4, p5, p2, p3}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object p2

    .line 115
    invoke-virtual {p2, v0, v0, v0, v0}, Landroid/appwidget/AppWidgetHostView;->setPadding(IIII)V

    .line 116
    iget-object p7, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {p7, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewTypeList:Ljava/util/List;

    const/16 p7, 0x11

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    invoke-interface {p2, p7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewPCNameList:Ljava/util/List;

    const-string p7, "com.hozonauto.launcher/com.hozonauto.launcher.widget.CompassWidgetProvider"

    invoke-interface {p2, p7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p6, :cond_105

    .line 120
    invoke-virtual {p4}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result p2

    .line 121
    iget-object p7, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1, p2, p7}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    .line 122
    invoke-virtual {p4, p5, p2, p3}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object p1

    .line 123
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/appwidget/AppWidgetHostView;->setPadding(IIII)V

    .line 124
    invoke-virtual {p6, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 127
    :cond_105
    :goto_105
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_108
    return-void
.end method

.method public afterWidgetAdded()V
    .registers 5

    .line 63
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 64
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewTypeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4f

    .line 65
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewTypeList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v2, 0x11

    if-ne v0, v2, :cond_4f

    .line 66
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/appwidget/AppWidgetHostView;

    .line 67
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewTypeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 68
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewPCNameList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 70
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewTypeList:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewPCNameList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4f
    return-void
.end method

.method public getHolder(Landroid/view/View;I)Lcom/hozonauto/commonbase/base/BaseHolder;
    .registers 5
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "I)",
            "Lcom/hozonauto/commonbase/base/BaseHolder<",
            "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
            "Landroid/appwidget/AppWidgetHostView;",
            ">;"
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getHolder--> viewType :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DockCardAdapter"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_26

    .line 50
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->dockCardMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    if-nez p2, :cond_23

    .line 51
    new-instance p2, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-direct {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->dockCardMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    .line 53
    :cond_23
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->dockCardMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    return-object p1

    :cond_26
    const/16 v0, 0xa

    if-ne p2, v0, :cond_30

    .line 55
    new-instance p2, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;

    invoke-direct {p2, p1}, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;-><init>(Landroid/view/View;)V

    return-object p2

    :cond_30
    const/16 v0, 0x11

    if-ne p2, v0, :cond_3a

    .line 57
    new-instance p2, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;

    invoke-direct {p2, p1}, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;-><init>(Landroid/view/View;)V

    return-object p2

    .line 59
    :cond_3a
    new-instance p2, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter$EmptyHolder;

    invoke-direct {p2, p1}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter$EmptyHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public getItemCount()I
    .registers 3

    .line 161
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getItemViewType(I)I
    .registers 4

    .line 170
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_1b

    .line 171
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 172
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->getType()I

    move-result p1

    return p1

    :cond_1a
    return v1

    .line 178
    :cond_1b
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_37

    .line 179
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewTypeList:Ljava/util/List;

    iget-object v1, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    .line 187
    :cond_37
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_48

    .line 188
    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;->getType()I

    move-result p1

    return p1

    :cond_48
    return v1
.end method

.method public getLayoutId(I)I
    .registers 3

    if-nez p1, :cond_5

    .line 149
    sget p1, Lcom/hozonauto/netahome/dockcard/R$layout;->dock_card_item_media:I

    return p1

    :cond_5
    const/16 v0, 0xa

    if-ne p1, v0, :cond_c

    .line 151
    sget p1, Lcom/hozonauto/netahome/dockcard/R$layout;->dock_card_item_widget:I

    return p1

    :cond_c
    const/16 v0, 0x11

    if-ne p1, v0, :cond_13

    .line 153
    sget p1, Lcom/hozonauto/netahome/dockcard/R$layout;->dock_card_item_widget:I

    return p1

    .line 155
    :cond_13
    sget p1, Lcom/hozonauto/netahome/dockcard/R$layout;->dock_card_item_empty_layout:I

    return p1
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 34
    check-cast p1, Lcom/hozonauto/commonbase/base/BaseHolder;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->onBindViewHolder(Lcom/hozonauto/commonbase/base/BaseHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/hozonauto/commonbase/base/BaseHolder;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hozonauto/commonbase/base/BaseHolder<",
            "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
            "Landroid/appwidget/AppWidgetHostView;",
            ">;I)V"
        }
    .end annotation

    .line 210
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_c

    .line 211
    invoke-super {p0, p1, p2}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->onBindViewHolder(Lcom/hozonauto/commonbase/base/BaseHolder;I)V

    goto :goto_70

    .line 213
    :cond_c
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p2, v0, :cond_67

    .line 214
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViewPCNameList:Ljava/util/List;

    iget-object v1, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int v1, p2, v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "/"

    .line 215
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 216
    aget-object v2, v0, v1

    const/4 v3, 0x1

    .line 217
    aget-object v0, v0, v3

    .line 218
    :goto_30
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_70

    .line 219
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/appwidget/AppWidgetHostView;

    .line 220
    invoke-virtual {v3}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_64

    .line 221
    invoke-virtual {v3}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_64

    .line 222
    invoke-virtual {p1, v3, p2}, Lcom/hozonauto/commonbase/base/BaseHolder;->setWidget(Ljava/lang/Object;I)V

    goto :goto_70

    :cond_64
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    .line 233
    :cond_67
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/DefaultAdapter;->mInfos:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/hozonauto/commonbase/base/BaseHolder;->setData(Ljava/lang/Object;I)V

    :cond_70
    :goto_70
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 34
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/hozonauto/commonbase/base/BaseHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/hozonauto/commonbase/base/BaseHolder;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)",
            "Lcom/hozonauto/commonbase/base/BaseHolder<",
            "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
            "Landroid/appwidget/AppWidgetHostView;",
            ">;"
        }
    .end annotation

    .line 199
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_d

    .line 200
    invoke-super {p0, p1, p2}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/hozonauto/commonbase/base/BaseHolder;

    move-result-object p1

    return-object p1

    .line 202
    :cond_d
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0, p2}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->getLayoutId(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 203
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->getHolder(Landroid/view/View;I)Lcom/hozonauto/commonbase/base/BaseHolder;

    move-result-object p1

    return-object p1
.end method

.method public removeWidgetImpl(Landroid/appwidget/AppWidgetHost;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const/4 v0, 0x0

    .line 133
    :goto_1
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_40

    .line 134
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/appwidget/AppWidgetHostView;

    .line 135
    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    .line 136
    iget-object v3, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3d

    iget-object v2, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 137
    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 138
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->hostViews:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 139
    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 140
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    goto :goto_40

    :cond_3d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_40
    :goto_40
    return-void
.end method
