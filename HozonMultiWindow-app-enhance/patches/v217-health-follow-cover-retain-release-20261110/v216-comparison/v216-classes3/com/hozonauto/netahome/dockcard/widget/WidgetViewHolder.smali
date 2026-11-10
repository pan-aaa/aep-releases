.class public Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;
.super Lcom/hozonauto/commonbase/base/BaseHolder;
.source "WidgetViewHolder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/commonbase/base/BaseHolder<",
        "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
        "Landroid/appwidget/AppWidgetHostView;",
        ">;"
    }
.end annotation


# instance fields
.field hostView:Landroid/appwidget/AppWidgetHostView;

.field private hotlistBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemWidgetBinding;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/base/BaseHolder;-><init>(Landroid/view/View;)V

    .line 21
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemWidgetBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemWidgetBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hotlistBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemWidgetBinding;

    return-void
.end method


# virtual methods
.method public setData(Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;I)V
    .registers 3

    return-void
.end method

.method public bridge synthetic setData(Ljava/lang/Object;I)V
    .registers 3

    .line 14
    check-cast p1, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->setData(Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;I)V

    return-void
.end method

.method public setWidget(Landroid/appwidget/AppWidgetHostView;I)V
    .registers 3
    .param p1    # Landroid/appwidget/AppWidgetHostView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    .line 32
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setWidget,this.hostView="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "zzy"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    if-eqz p1, :cond_61

    const/4 p2, 0x0

    .line 34
    invoke-virtual {p1, p2, p2, p2, p2}, Landroid/appwidget/AppWidgetHostView;->setPadding(IIII)V

    .line 35
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hotlistBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemWidgetBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemWidgetBinding;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 36
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetHostView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_48

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetHostView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_48

    .line 37
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetHostView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 39
    :cond_48
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hotlistBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemWidgetBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemWidgetBinding;->root:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 40
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetHostView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 p2, -0x1

    .line 41
    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 42
    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 43
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->hostView:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetHostView;->requestLayout()V

    :cond_61
    return-void
.end method

.method public bridge synthetic setWidget(Ljava/lang/Object;I)V
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 14
    check-cast p1, Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/widget/WidgetViewHolder;->setWidget(Landroid/appwidget/AppWidgetHostView;I)V

    return-void
.end method
