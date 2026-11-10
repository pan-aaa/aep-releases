.class public Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter$EmptyHolder;
.super Lcom/hozonauto/commonbase/base/BaseHolder;
.source "DockCardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EmptyHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/commonbase/base/BaseHolder<",
        "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
        "Landroid/appwidget/AppWidgetHostView;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 244
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/base/BaseHolder;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public setData(Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;I)V
    .registers 3
    .param p1    # Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public bridge synthetic setData(Ljava/lang/Object;I)V
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 241
    check-cast p1, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter$EmptyHolder;->setData(Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;I)V

    return-void
.end method

.method public setWidget(Landroid/appwidget/AppWidgetHostView;I)V
    .registers 3
    .param p1    # Landroid/appwidget/AppWidgetHostView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public bridge synthetic setWidget(Ljava/lang/Object;I)V
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 241
    check-cast p1, Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter$EmptyHolder;->setWidget(Landroid/appwidget/AppWidgetHostView;I)V

    return-void
.end method
