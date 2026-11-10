.class Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1$1;
.super Ljava/lang/Object;
.source "HozonWidgetFrameLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;->setActions(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;

.field final synthetic val$actions:Ljava/util/List;


# direct methods
.method constructor <init>(Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;Ljava/util/List;)V
    .registers 3

    .line 90
    iput-object p1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1$1;->this$2:Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;

    iput-object p2, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1$1;->val$actions:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const/4 v0, 0x0

    .line 93
    :goto_1
    iget-object v1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1$1;->val$actions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1d

    .line 94
    iget-object v1, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1$1;->val$actions:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lremote/Action;

    .line 95
    iget-object v2, p0, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1$1;->this$2:Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;

    iget-object v2, v2, Lskin/support/widgetMy/HozonWidgetFrameLayout$1$1;->this$1:Lskin/support/widgetMy/HozonWidgetFrameLayout$1;

    iget-object v2, v2, Lskin/support/widgetMy/HozonWidgetFrameLayout$1;->content:Landroid/view/View;

    invoke-virtual {v1, v2}, Lremote/Action;->apply(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1d
    return-void
.end method
